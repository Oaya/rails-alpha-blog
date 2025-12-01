require "test_helper"

class UpdateCategoryTest < ActionDispatch::IntegrationTest
  setup do
    @admin_user = User.create(username: "admin", email: "admin@test.com", password: "password", admin: true)
    @category = Category.create(name: "Sports")
  end

  test "get update category form and update category" do
    sign_in_as(@admin_user)
    # 1. load edit from
    get "/categories/#{@category.id}/edit"
    assert_response :success

    # 2. update the category
    patch category_path(@category), params: {
      category: { name: "Travel" }
    }
    assert_response :redirect
    assert_redirected_to category_path(@category)

    follow_redirect!
    assert_response :success
    assert_match "Travel", response.body
  end

  test "get update category form and reject invalid category submit" do
    sign_in_as(@admin_user)
    # 1. load edit from
    get "/categories/#{@category.id}/edit"
    assert_response :success

    # 2. update the category
    patch category_path(@category), params: {
      category: { name: " " }
    }

    assert_response :unprocessable_entity
    assert_match "Name is too short (minimum is 2 characters)", response.body
    assert_select "div.alert"
    assert_select "h4.alert-heading"
  end

  test "get update category form and reject if not logged in as admin user" do
    original_name = @category.name

    patch category_path(@category), params: {
      category: { name: "Sports" }
    }
    assert_response :redirect
    assert_redirected_to categories_path
    assert_not flash[:alert].blank?
    @category.reload
    assert_equal original_name, @category.name
  end
end
