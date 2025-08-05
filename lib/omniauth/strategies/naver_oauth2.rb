# frozen_string_literal: true

require "omniauth-oauth2"

module OmniAuth
  module Strategies
    # OmniAuth OAuth2 strategy for Naver authentication
    # This strategy supports customizable scopes and modern OAuth2 practices
    class NaverOauth2 < OmniAuth::Strategies::OAuth2
      option :name, :naver

      option :client_options,
             site: "https://nid.naver.com",
             authorize_url: "/oauth2.0/authorize",
             token_url: "/oauth2.0/token"

      option :scope, "profile"

      # User ID from Naver
      uid { raw_info["response"]["id"].to_s }

      # User information mapping
      info do
        response = raw_info["response"] || {}
        {
          name: response["name"],
          email: response["email"],
          nickname: response["nickname"],
          image: clean_image_url(response["profile_image"]),
          gender: normalize_gender(response["gender"]),
          age: response["age"],
          birthday: response["birthday"],
          birthyear: response["birthyear"]
        }
      end

      # Extra information
      extra do
        {
          raw_info: raw_info,
          response: raw_info["response"]
        }
      end

      private

      # Get user information from Naver API
      def raw_info
        @raw_info ||= access_token.get("https://openapi.naver.com/v1/nid/me").parsed
      end

      # Clean up image URL by removing size parameters for higher quality
      def clean_image_url(image_url)
        return nil if image_url.nil? || image_url.include?("nodata_33x33.gif")
        
        # Remove type parameter to get original size image
        image_url.sub(/\?type=\w+/, "")
      end

      # Normalize gender format from Naver API
      def normalize_gender(gender)
        case gender
        when "M"
          "male"
        when "F"
          "female"
        else
          gender
        end
      end

      # Callback URL for OAuth flow
      def callback_url
        options.redirect_url || (full_host + callback_path)
      end
    end
  end
end

# Register the strategy with OmniAuth
OmniAuth.config.add_camelization "naver", "NaverOauth2"
