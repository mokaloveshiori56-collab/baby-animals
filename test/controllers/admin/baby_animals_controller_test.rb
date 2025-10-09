require "test_helper"

class Admin::BabyAnimalsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get admin_baby_animals_new_url
    assert_response :success
  end

  test "should get create" do
    get admin_baby_animals_create_url
    assert_response :success
  end

  test "should get preview" do
    get admin_baby_animals_preview_url
    assert_response :success
  end
end
