require "test_helper"

class SiteReportsControllerTest < ActionDispatch::IntegrationTest
  test "should get weekly_summary" do
    get site_reports_weekly_summary_url
    assert_response :success
  end
end
