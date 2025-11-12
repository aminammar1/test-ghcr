FROM golang:1.25.4-alpine3.22 AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /bank-api .

FROM alpine:3.20
WORKDIR /app
RUN adduser -D -H appuser
COPY --from=builder /bank-api /usr/local/bin/bank-api
EXPOSE 3000
USER appuser
ENTRYPOINT ["bank-api"]