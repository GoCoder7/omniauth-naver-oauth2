# Rails Integration Example for omniauth-naver-oauth2
# Rails에서 omniauth-naver-oauth2 사용 예제

# Gemfile에 추가 | Add to Gemfile
# gem 'omniauth-naver-oauth2'
# gem 'omniauth-rails_csrf_protection'

# config/initializers/omniauth.rb
Rails.application.config.middleware.use OmniAuth::Builder do
  # 기본 사용법 | Basic usage
  provider :naver, ENV['NAVER_CLIENT_ID'], ENV['NAVER_CLIENT_SECRET']
  
  # 스코프 설정 | With custom scopes
  provider :naver, ENV['NAVER_CLIENT_ID'], ENV['NAVER_CLIENT_SECRET'], {
    scope: 'profile,email'
  }
  
  # 옵션과 함께 사용 | With options
  provider :naver, ENV['NAVER_CLIENT_ID'], ENV['NAVER_CLIENT_SECRET'], {
    scope: 'profile,email',
    redirect_url: 'http://localhost:3000/auth/naver/callback'
  }
end

# config/routes.rb
Rails.application.routes.draw do
  get '/auth/naver/callback', to: 'sessions#omniauth'
  # 기타 라우트들...
end

# app/controllers/sessions_controller.rb
class SessionsController < ApplicationController
  def omniauth
    auth = request.env['omniauth.auth']
    
    # 사용자 찾기 또는 생성 | Find or create user
    user = User.find_or_create_by(uid: auth.uid, provider: auth.provider) do |u|
      u.name = auth.info.name
      u.email = auth.info.email
      u.nickname = auth.info.nickname
      u.image = auth.info.image
      u.gender = auth.info.gender
      u.age = auth.info.age
      u.birthday = auth.info.birthday
      u.birthyear = auth.info.birthyear
    end
    
    if user.persisted?
      session[:user_id] = user.id
      redirect_to root_path, notice: '네이버 로그인이 완료되었습니다!'
    else
      redirect_to login_path, alert: '로그인 중 오류가 발생했습니다.'
    end
  end
end

# app/models/user.rb
class User < ApplicationRecord
  validates :uid, presence: true
  validates :provider, presence: true
  validates :email, presence: true, uniqueness: true
  
  def self.from_naver_omniauth(auth)
    where(uid: auth.uid, provider: auth.provider).first_or_create! do |user|
      user.name = auth.info.name
      user.email = auth.info.email
      user.nickname = auth.info.nickname
      user.image = auth.info.image
      user.gender = auth.info.gender
      user.age = auth.info.age
      user.birthday = auth.info.birthday
      user.birthyear = auth.info.birthyear
    end
  end
end

# 마이그레이션 예제 | Migration example
# rails generate migration CreateUsers uid:string provider:string name:string email:string nickname:string image:string gender:string age:string birthday:string birthyear:string
# rails db:migrate

# 환경 변수 설정 예제 (.env 파일)
# NAVER_CLIENT_ID=your_naver_client_id
# NAVER_CLIENT_SECRET=your_naver_client_secret

# 뷰 예제 | View example
# <%= link_to "네이버로 로그인", "/auth/naver", method: :post, class: "btn btn-success" %>
