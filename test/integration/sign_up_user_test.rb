require "test_helper"

class SignUpUserTest < ActionDispatch::IntegrationTest
  test "get signup form and sign up a user" do
    get "/signup"

    assert_response :success
    post users_path, params: { user: { username: "User 1", email: "user1@test.com", password: "password" } }

    assert_response :redirect
    follow_redirect!
    assert_response :success

    assert_dom "h1", "Listing all articles"
  end

  test "get signup form and reject sign up a user with empty email" do
    get "/signup"

    assert_response :success
    post users_path, params: { user: { username: "User 1", email: "", password: "password" } }

    assert_response :success
    assert_dom "li", "Email can't be blank"
  end
end
