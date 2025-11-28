require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]

  def system_login_as(user, password: "password")
    visit login_path
    fill_in "Email", with: user.email
    fill_in "Password", with: password
    click_button "Log in"

    assert_text "Log out"
  end
end
