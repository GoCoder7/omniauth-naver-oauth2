## [Unreleased]

## [1.0.0] - 2025-08-05

### Added
- Initial release of omniauth-naver-oauth2
- Modern OmniAuth OAuth2 strategy for Naver authentication
- Customizable scope support (profile, email)
- Comprehensive user information extraction
- Gender normalization and image URL cleaning
- Bilingual documentation (Korean/English)
- Ruby 3.1+ support
- Full test coverage with CI/CD pipeline
- Rails integration examples

### Features
- Standard OmniAuth provider syntax: `provider :naver, client_id, client_secret, options`
- Scope customization: Choose specific user data to request
- Clean image URLs: Removes size parameters for higher quality images
- Gender normalization: Converts 'M'/'F' to 'male'/'female'
- Comprehensive user info: name, email, nickname, image, gender, age, birthday, birthyear
- Modern Ruby and Rails compatibility
