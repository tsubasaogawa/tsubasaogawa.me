FROM ghcr.io/some-natalie/jekyll-in-a-can:latest-ruby3

USER root

RUN addgroup -g 1000 jekyll && \
    adduser -u 1000 -G jekyll -D -h /home/jekyll jekyll

RUN apk add --no-cache build-base

WORKDIR /srv/jekyll

COPY _plugins/ruby_compatibility.rb ./_plugins/ruby_compatibility.rb
COPY Gemfile Gemfile.lock ./

RUN chown -R jekyll:jekyll /srv/jekyll /home/jekyll /usr/local/vendor

USER jekyll

ENV RUBYOPT=-r/srv/jekyll/_plugins/ruby_compatibility

RUN bundle install
