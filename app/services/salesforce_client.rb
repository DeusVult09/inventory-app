class SalesforceClient
  require 'net/http'
  require 'json'
  require 'uri'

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
    data["access_token"] ? response.is_a?(Net::HTTPSuccess) : ErrorApi
  end
end
