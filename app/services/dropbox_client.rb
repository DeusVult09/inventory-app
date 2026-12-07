require 'net/http'
require 'json'
require 'uri'

BASE_URL = URI("https://dropboxapi.com")

class DropboxClient
  class ApiError < StandardError; end

  def initialize
    @dropbox_access_token = ENV.fetch('DROPBOX_ACCESS_TOKEN').strip
  end

  def send_ticket(ticket_data)
    headers = {Authorization => "Bearer #{@dropbox_access_token}", "Content-Type" => "application/octet-stream", 
    "Dropbox-API-Arg" => { path: "/ticket_#{Time.now.to_i}.json", 
    mode: "add", 
    autorename: true }.to_json }
    response = Net::HTTP.post(uri, ticket_data.to_json, headers)
    
  end


end