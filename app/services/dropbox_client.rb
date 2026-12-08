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
    return if @response.is_a?(Net::HTTPSuccess)
    data = JSON.parse(@response.body)
    raise ApiError, (data["error_summary"] || "Dropbox upload failed")
  end
end