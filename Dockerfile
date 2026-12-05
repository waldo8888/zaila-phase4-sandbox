# Built by GitHub Actions (.github/workflows/build-image.yml), pushed to Amazon ECR and run by Coolify on the
# studio's server: the site's files served by nginx as they are. Set up by Zaila OS.
FROM nginx:1.27-alpine
COPY . /usr/share/nginx/html
# The commit this image was built from, so Zaila OS can tell when the live site runs a publish (TestA step C).
ARG ZAILA_BUILD=
RUN mkdir -p /usr/share/nginx/html/.well-known && printf '%s' "$ZAILA_BUILD" > /usr/share/nginx/html/.well-known/zaila-build
EXPOSE 80
