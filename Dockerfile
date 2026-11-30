FROM ruby:3.3-alpine

RUN apk add --no-cache build-base

WORKDIR /app

COPY Gemfile .
RUN bundle install

COPY app.rb .

ENV APP_ENV=production

EXPOSE 8080

CMD ["ruby", "app.rb"]
