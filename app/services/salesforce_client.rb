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
    unless @response.is_a?(Net::HTTPSuccess)
      raise ApiError, ( @data["error_description"] || "Salesforce API request failed") 
    end
    
    @data
  end  
  
  def create_salesforce_account
    get_access_token
    create_account
    create_contact
  end

  private 

  def create_account(token, company_name:, phone:)
    data = post_json("/services/data/v60.0/sobjects/Account", 
    token, { Name: company_name, Phone: phone })
    data[:id]
  end

end

