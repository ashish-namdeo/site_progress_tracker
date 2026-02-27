require "test_helper"

class DailyProgressesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get daily_progresses_index_url
    assert_response :success
  end

  test "should get show" do
    get daily_progresses_show_url
    assert_response :success
  end

  test "should get new" do
    get daily_progresses_new_url
    assert_response :success
  end

  test "should get edit" do
    get daily_progresses_edit_url
    assert_response :success
  end
end
