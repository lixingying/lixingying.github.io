# Base image: Ruby with necessary dependencies for Jekyll
FROM ruby:3.4

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    nodejs \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory inside the container
WORKDIR /usr/src/app

# Copy the dependency manifest and lock file before installing gems.
COPY Gemfile Gemfile.lock ./

# Install the dependencies declared by the site.
RUN bundle install

EXPOSE 4000

# Command to serve the Jekyll site
CMD ["bundle", "exec", "jekyll", "serve", "-H", "0.0.0.0", "-w", "--config", "_config.yml,_config_docker.yml"]
