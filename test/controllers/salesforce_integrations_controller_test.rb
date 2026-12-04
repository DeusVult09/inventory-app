require "test_helper"

class SalesforceIntegrationsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get salesforce_integrations_new_url
    assert_response :success
  end

  test "should get update" do
    get salesforce_integrations_update_url
    assert_response :success
  end
end
