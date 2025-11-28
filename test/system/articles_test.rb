# require "application_system_test_case"

# class ArticlesTest < ApplicationSystemTestCase
#   setup do
#     @article = articles(:one)
#     @user = users(:one)
#   end

#   test "visiting the index" do
#     visit articles_url
#     assert_selector "h1", text: "Listing all articles"
#   end

#   test "should create article" do
#     system_login_as(@user)

#     visit new_article_path

#     # sanity check: we are really on the new article form
#     assert_current_path new_article_path

#     fill_in "article_title", with: "Test article from system test"
#     fill_in "article_description", with: "Some content"

#     click_button "Create Article"  # form_with will generate this text for new records

#     assert_text "Article was successfully created"
#   end

#   test "should update Article" do
#     system_login_as(@user)

#     visit article_url(@article)
#     click_button "Edit", match: :first

#     fill_in "article_description", with: "Updated article description"
#     fill_in "article_title", with: "Updated Article title"
#     click_button "Update Article"

#     assert_text "Article was successfully updated"
#   end

#   test "should destroy Article" do
#     system_login_as(@user)

#     visit articles_path

#     accept_confirm "Are you sure?" do
#       click_on "Delete", match: :first
#     end

#     # optionally:
#     assert_no_text @article.title
#   end
# end
