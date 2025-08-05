# frozen_string_literal: true

require "test_helper"

class Omniauth::Naver::TestOauth2 < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::Omniauth::Naver::Oauth2::VERSION
  end

  def test_strategy_is_registered
    assert_equal "NaverOauth2", OmniAuth::Utils.camelize("naver")
  end

  def test_provider_name
    strategy = OmniAuth::Strategies::NaverOauth2.new(nil, "test_id", "test_secret")
    assert_equal :naver, strategy.options.name
  end
end
