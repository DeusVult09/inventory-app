require 'net/http'
require 'json'
require 'uri'

class DropboxClient
  class ApiError < StandardError; end

  def initialize
    @dropbox_access_token = ENV.fetch('DROPBOX_ACCESS_TOKEN').strip
  end

  
end