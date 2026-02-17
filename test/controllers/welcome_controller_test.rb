require "test_helper"

class WelcomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get welcome_index_url
    assert_response :success
  end

  test "should get step1" do
    get welcome_step1_url
    assert_response :success
  end

  test "should get step2" do
    get welcome_step2_url
    assert_response :success
  end

  test "should get step3" do
    get welcome_step3_url
    assert_response :success
  end
end
