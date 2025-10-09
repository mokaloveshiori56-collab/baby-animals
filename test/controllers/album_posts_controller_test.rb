require "test_helper"

class AlbumPostsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get album_posts_new_url
    assert_response :success
  end

  test "should get create" do
    get album_posts_create_url
    assert_response :success
  end
end
