class SalesforceIntegrationsController < ApplicationController
  before_action :require_login

  def new
  end

  def create
    SalesforceClient.new.create_salesforce_account( user: current_user, company_name: params[:company_name],
      phone: params[:phone],
      job_title: params[:job_title])
    redirect_to user_path(current_user), notice: "Successfully connected to Salesforce CRM!"
  rescue SalesforceClient::ApiError => error
    flash.now[:alert] = error.message
    render :new, status: :unprocessable_entity
  end
end
