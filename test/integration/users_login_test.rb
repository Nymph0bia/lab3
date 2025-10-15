require "test_helper"

class UsersLoginTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:miroslav)
  end

  test "login with invalid information" do
    get login_path
    assert_response :success
    assert_select 'h1', 'Log in'

    post login_path, params: { session: { email: "", password: "" } }
    assert_response :unprocessable_entity
    assert_select 'div.alert', 'Invalid email/password combination'
    assert_not flash.empty?

    get root_path
    assert flash.empty?
  end

  test "login with remembering" do
    post login_path, params: {
      session: {
        email: @user.email,
        password: 'password',
        remember_me: '1'
      }
    }
    assert_not_nil cookies['remember_token']
  end

  test "login without remembering" do
    post login_path, params: {
      session: {
        email: @user.email,
        password: 'password',
        remember_me: '0'
      }
    }
    assert_nil cookies['remember_token']
  end
end