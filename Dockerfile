FROM golang:1.20-alpine AS build
WORKDIR /app
COPY . .
RUN go mod download
RUN go build -o /asset-api

FROM alpine:latest
COPY --from=build /asset-api /asset-api
EXPOSE 8080
ENTRYPOINT ["/asset-api"]

# NOTE: Replace base images and toolchain per your org policies.
