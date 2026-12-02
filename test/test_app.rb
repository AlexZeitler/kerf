# frozen_string_literal: true

require "test_helper"
require "rack/mock"

class TestApp < Minitest::Test
  def test_root_returns_hello
    app = Kerf::App.new
    response = Rack::MockRequest.new(app).get("/")

    assert_equal 200, response.status
    assert_equal "Hello from Kerf", response.body
  end
end
