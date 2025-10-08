#require "test_helper"

#class StaticPagesControllerTest < ActionDispatch::IntegrationTest
#  test "should get home" do
#    get static_pages_home_url
#    assert_response :success
#  end

#  test "should get help" do
#    get static_pages_help_url
#    assert_response :success
# end
#end

#error тесты
require 'test_helper'

class StaticPagesControllerTest < ActionController::TestCase

  test "should get home" do
    get :home
    assert_response :success
  end

  test "should get help" do
    get :help
    assert_response :success
  end

  test "should get about" do
    get :about
    assert_response :success
  end
end
 
