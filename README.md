# OmniAuth Naver OAuth2

네이버 인증을 위한 현대적인 OmniAuth OAuth2 strategy를 제공하는 Ruby gem입니다. 기존 omniauth-naver와 달리 스코프 설정이 가능하고 최신 OAuth2 표준을 따릅니다.


## 설치
```shell
gem install omniauth-naver-oauth2
```

## 사용법

### Rails 설정

```ruby
# config/initializers/omniauth.rb
Rails.application.config.middleware.use OmniAuth::Builder do
  # 기본
  provider :naver, ENV['NAVER_CLIENT_ID'], ENV['NAVER_CLIENT_SECRET']
  
  # + Options
  provider :naver, ENV['NAVER_CLIENT_ID'], ENV['NAVER_CLIENT_SECRET'], {
    scope: 'profile,email',
    redirect_url: 'http://localhost:3000/auth/naver/callback'
  }

end
```


### 인증 해시

```ruby
# request.env['omniauth.auth']
{
  provider: 'naver',
  uid: '48436401',
  info: {
    name: '홍길동',
    email: 'example@naver.com',
    nickname: '길동',
    image: 'https://phinf.pstatic.net/contactthumb/52/2014/8/4/example.jpg',
    gender: 'male', # 'male', 'female', or nil
    age: '30-39',
    birthday: '01-08',
    birthyear: '1990'
  },
  credentials: {
    token: 'ACCESS_TOKEN',
    expires_at: 1234567890,
    expires: true
  },
  extra: {
    raw_info: { ... },
    response: { ... }
  }
}
```


## Contribute

버그 신고와 PR은 https://github.com/GoCoder7/omniauth-naver-oauth2 로 부탁드립니다.


## License

[MIT](https://opensource.org/licenses/MIT)