# ---- builder: install gems (cacheable) ----
FROM ruby:3.3-slim AS builder

RUN apt-get update -y && apt-get install -y --no-install-recommends \
    build-essential git pkg-config \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Build-time knobs (safe, non-secret)
ARG BUNDLE_WITHOUT="development test"
ENV BUNDLE_WITHOUT=$BUNDLE_WITHOUT

# Install only gem deps first for caching
COPY Gemfile ./
# If you have a Gemfile.lock, keep this line; otherwise delete it:
COPY Gemfile.lock ./
RUN bundle config set without "$BUNDLE_WITHOUT" \
 && bundle install --jobs 4 --retry 3

# ---- runtime: lean image ----
FROM ruby:3.3-slim

WORKDIR /app

# Build-time env selection (non-secret)
ARG RAILS_ENV=production
ENV RAILS_ENV=$RAILS_ENV \
    RACK_ENV=$RAILS_ENV

# Bring in gems from builder
COPY --from=builder /usr/local/bundle /usr/local/bundle

# App source
COPY . .

# Do NOT bake secrets at build time. Provide at run/deploy
ENV SECRET_KEY_BASE=""

EXPOSE 3000
CMD ["bin/rails", "server", "-b", "0.0.0.0", "-p", "3000"]
