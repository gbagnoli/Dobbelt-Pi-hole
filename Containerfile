FROM docker.io/nginxinc/nginx-unprivileged:stable-alpine@sha256:f5116ed4606f3eb015dd4a8e28cb9b351476dc0ad4bc6e9f93b19cec130cdf03

COPY index.html language.js version.js site.webmanifest icon.svg apple-touch-icon.png \
    android-chrome-192x192.png android-chrome-512x512.png favicon.ico \
    favicon-16x16.png favicon-32x32.png /usr/share/nginx/html/
ADD --chmod=0644 --checksum=sha256:d2af8974e95271638772e9e9524db5b9a6f58d6ec2d5d781400447b4a31c681e \
    https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js /usr/share/nginx/html/chart.umd.min.js
