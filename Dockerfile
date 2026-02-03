FROM golang:1.25 AS build

WORKDIR /src/app/
COPY src/app/main.go src/app/go.* /src/app/
RUN CGO_ENABLED=0 go build -o /bin/runner

FROM scratch
COPY --from=build /bin/runner /bin/runner
ENTRYPOINT [ "runner" ]
