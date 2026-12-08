require 'net/http'
require 'json'
require 'uri'

class SalesforceClient
  class ApiError < StandardError; end

  def initialize
    @domain_url = ENV.fetch('SALESFORCE_DOMAIN_URL').strip
    @client_id = ENV.fetch('SALESFORCE_CLIENT_ID')
    @client_secret = ENV.fetch('SALESFORCE_CLIENT_SECRET')
  end

  def get_access_token
    @base_url = URI("#{@domain_url}/services/oauth2/token")
    manage_response
  end

  def manage_response
    response = Net::HTTP.post_form(@base_url, { grant_type: "client_credentials", client_id: @client_id, client_secret: @client_secret })
    data = JSON.parse(response.body)
    raise ApiError, ( data["error"] || "Salesforce auth failed") unless response.is_a?(Net::HTTPSuccess) 
    data["access_token"]
  end

  def post_json(api_path, token, dataload)
    uri = URI("#{@domain_url}#{api_path}")
    headers = {"Authorization" => "Bearer #{token}", "Content-Type" => "application/json"}
    @response = Net::HTTP.post(uri, dataload.to_json, headers)
    @data = JSON.parse(@response.body)
    api_error_check
  end

  def api_error_check
    return @data if @response.is_a?(Net::HTTPSuccess)

    error_message = @data.is_a?(Array) ? @data.first["message"] : (@data["error_description"] || @data["error"])
    raise ApiError, (error_message || "Salesforce API request failed")
  end  
  
  def create_salesforce_account(user:, company_name:, phone:, job_title:)
    token = get_access_token
    account_id = create_account(token, company_name: company_name, phone: phone)
    create_contact(token, user: user, phone: phone, job_title: job_title, account_id: account_id)
  end

  private 

  def create_account(token, company_name:, phone:)
    data = post_json("/services/data/v60.0/sobjects/Account", 
    token, { Name: company_name, Phone: phone })
    data["id"]
  end

  
  def create_contact(token, user:, phone:, job_title:, account_id:)
    first_name, last_name = split_name(user.name)
    post_json("/services/data/v60.0/sobjects/Contact", token, FirstName: first_name, LastName: last_name, 
    Email: user.email, Phone: phone, Title: job_title, AccountId: account_id)
  end

  def split_name(full_name)
    name = full_name.to_s.split
    return [nil, "User"] if name.empty?
    return [nil, name.first] if name.one?
    [name.first, name[1..].join(" ")]
  end
end

