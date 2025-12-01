require "test_helper"

class CreateArticles < ActionDispatch::IntegrationTest
  setup do
    @user = User.create(username: "test", password: "password", email: "test@test.com")
    @categories = Category.insert_all([
      { name: "Sports" },
      { name: "Food" }
    ], returning: [ :id ])
  end

  test "get new article form and create article" do
    sign_in_as(@user)
    get "/articles/new"

    assert_response :success

    post articles_path, params: { article: {
      title: "new Article",
      description: "New article description"
    } }
    assert_response :redirect
    follow_redirect!

    assert_response :success
    assert_match "new Article", response.body
  end

  test "get new article form and create article with category" do
    sign_in_as(@user)
    get "/articles/new"

    assert_response :success

    post articles_path, params: { article: {
      title: "new Article",
      description: "New article description",
      category_ids: @categories.rows.flatten

    } }
    assert_response :redirect
    follow_redirect!

    assert_response :success
    assert_match "new Article", response.body
    assert_dom "a", "Food"
    assert_dom "a", "Sports"
  end

  test "get new article form and reject with invalid title submittion " do
    sign_in_as(@user)
    get "/articles/new"

    assert_response :success

    post articles_path, params: { article: {
      title: " ",
      description: "New article description"

    } }
    assert_response :unprocessable_entity
    assert_dom "li", "Title can't be blank"
  end

  test "get new article form and reject with not logged in" do
    get "/articles/new"
    assert_response :redirect
    assert_redirected_to login_path
    assert_not flash[:alert].blank?
  end
end
