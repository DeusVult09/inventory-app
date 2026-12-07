class SalesforceIntegrationsController < ApplicationController
  before_action :require_login

  def new
  end

  def create
    SalesforceClient.new.create_salesforce_account(user: current_user, **salesforce_params)

    redirect_to user_path(current_user), notice: "Successfully connected to Salesforce CRM!"
  rescue SalesforceClient::ApiError => error
    flash.now[:alert] = error.message
    render :new, status: :unprocessable_entity
  end

  private 

  def salesforce_params
    params.expect(create_salesforce_account: [:company_name, :phone, :job_title]).to_h.symbolize_keys
  end
end
