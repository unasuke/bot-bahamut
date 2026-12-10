FROM ruby:4.0.10

LABEL service="bot-bahamut"

WORKDIR /bot-bahamut
COPY Gemfile Gemfile.lock /bot-bahamut/
RUN bundle install
COPY . .

CMD ["bundle", "exec", "ruboty", "--load", "handlers.rb"]
