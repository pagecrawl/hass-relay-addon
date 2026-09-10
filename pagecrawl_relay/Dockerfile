# Built from source rather than shipping a binary, so anyone can see that what runs
# on their Home Assistant box is the code published in the client repository.
#
# A Pi takes a couple of minutes to compile this. Once signed release binaries are
# published, switching to a download (or to a prebuilt image referenced by
# config.yaml) makes the install near-instant.
ARG BUILD_FROM

FROM golang:1.23-alpine AS build
ARG RELAY_VERSION=latest
# CGO off: a static binary runs on the Home Assistant base image unchanged.
ENV CGO_ENABLED=0
RUN go install -trimpath -ldflags "-s -w" github.com/pagecrawl/pagecrawl-relay@${RELAY_VERSION} \
 && mv /go/bin/pagecrawl-relay /pagecrawl-relay

FROM ${BUILD_FROM}

# ca-certificates for the TLS connection to the gateway. Everything else the add-on
# needs (bashio, for reading options) is already in the Home Assistant base image.
RUN apk add --no-cache ca-certificates

COPY --from=build /pagecrawl-relay /usr/local/bin/pagecrawl-relay
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
