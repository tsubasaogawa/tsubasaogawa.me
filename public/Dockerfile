FROM jekyll/jekyll:pages

USER root

RUN apk add --no-cache build-base

WORKDIR /srv/jekyll

COPY Gemfile Gemfile.lock ./

RUN bundle install

USER jekyll
