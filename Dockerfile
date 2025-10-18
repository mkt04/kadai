FROM ruby:3.2.9

WORKDIR /app
COPY . .

RUN apt-get update -qq && apt-get install -y build-essential nodejs less vim

RUN bundle install

# ENTRYPOINT ["entrypoint.sh"]
# CMD ["rails", "server", "-b", "0.0.0.0"]
