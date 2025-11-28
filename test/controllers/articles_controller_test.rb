require "test_helper"

class ArticlesControllerTest < ActionDispatch::IntegrationTest
  setup do
    # create a user for the article & login
    @user = User.create!(
      username: "testuser",
      email: "test@example.com",
      password: "password"
    )

    @article = Article.create!(
      title: "New Article",
      description: "New Article Description",
      user: @user
    )
  end

  test "should get index" do
    get articles_url
    assert_response :success
  end

  test "should get new when logged in" do
    sign_in_as(@user)

    get new_article_url
    assert_response :success
  end

  test "should create article when logged in" do
    sign_in_as(@user)

    assert_difference("Article.count", 1) do
      post articles_url, params: {
        article: {
          title: "Another Article",
          description: "Another Article Description"
        }
      }
    end

    assert_redirected_to article_url(Article.last)
  end

  test "should show article" do
    get article_url(@article)
    assert_response :success
  end

  test "should get edit when logged in as owner" do
    sign_in_as(@user)

    get edit_article_url(@article)
    assert_response :success
  end

  test "should update article when logged in as owner" do
    sign_in_as(@user)

    patch article_url(@article), params: {
      article: {
        title: "Updated Title",
        description: "Updated Description"
      }
    }

    assert_redirected_to article_url(@article)
    @article.reload
    assert_equal "Updated Title", @article.title
  end

  test "should destroy article when logged in as owner" do
    sign_in_as(@user)

    assert_difference("Article.count", -1) do
      delete article_url(@article)
    end

    assert_redirected_to articles_url
  end
end
