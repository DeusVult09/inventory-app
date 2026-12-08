require 'net/http'
require 'json'
require 'uri'

class DropboxClient
  class ApiError < StandardError; end

  BASE_URL = URI("https://content.dropboxapi.com/2/files/upload")

  def initialize
    @dropbox_access_token = ENV.fetch('DROPBOX_ACCESS_TOKEN').strip
  end

  def post_ticket(ticket_data)
    headers = {"Authorization" => "Bearer #{@dropbox_access_token}", "Content-Type" => "application/octet-stream", 
    "Dropbox-API-Arg" => { path: "/ticket_#{Time.now.to_i}.json", mode: "add", 
    autorename: true }.to_json }
    @response = Net::HTTP.post(BASE_URL, ticket_data.to_json, headers)
    api_error_check
  end


  private 
  def api_error_check
    
    return @data if @response.is_a?(Net::HTTPSuccess)
    error_message = @data.is_a?(Array) ? @data.first["message"] : (@data["error_description"] || @data["error"])
    raise ApiError, (error_message || "Salesforce API request failed")
  end
end