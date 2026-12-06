class SalesforceClient
  require 'net/http'
  require 'json'
  require 'uri'

  def inivialize
    @domain_url = ENV.fetch('SALESFORCE_DOMAIN_URL').strip
    @client_id = ENV.fetch('SALESFORCE_CLIENT_ID')
    @client_secret = ENV.fetch('SALESFORCE_CLIENT_SECRET')
  end

  
end