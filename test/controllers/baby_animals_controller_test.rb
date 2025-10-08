require "test_helper"

class BabyAnimalsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get baby_animals_index_url
    assert_response :success
  end
end
