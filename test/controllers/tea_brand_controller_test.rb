require "test_helper"

class TeaBrandControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get tea_brand_home_url
    assert_response :success
  end
end
