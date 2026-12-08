class InventoryTicketsController < ApplicationController
  before_action :require_login

  def new
  end

  def create
    DropboxClient.new.post_ticket(create_hash)
    redirect_to params[:source_url].presence || root_path, notice: "Your Support Ticket Submitted!"
  rescue DropboxClient::ApiError => error
    flash.now[:alert] = error.message
    render :new, status: :unprocessable_entity
  end

  private 

  def create_hash
    { "Summary" => params[:summary], "Reported by" => "#{current_user.name} (#{current_user.email})", 
    "Inventory" => params[:inventory_title].presence || "N/A", "Link" => params[:source_url],
    "Priority" => params[:priority], "Admins" => User.where(admin: true).pluck(:email).presence || [current_user.email]}
  end
end

