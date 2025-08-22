require "test_helper"

class AccessLogsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get access_logs_index_url
    assert_response :success
  end
end
