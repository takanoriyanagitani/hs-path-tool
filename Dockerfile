FROM haskell:9.12.2-slim-bookworm AS builder
RUN echo cabal update date: 2026-01-05
RUN cabal update --verbose=2

WORKDIR /hs-path-tool
COPY --link ./hs-path-tool.cabal ./
RUN cabal update --verbose=2
RUN cabal build --only-dependencies
COPY --link ./app/ ./app/
COPY --link ./src/ ./src/
RUN cabal build
RUN cp $( cabal list-bin hs-path-tool | fgrep --max-count=1 hs-path-tool ) /usr/local/bin/
RUN which hs-path-tool
RUN find . -type f | hs-path-tool -e | sort | uniq -c

FROM debian:bookworm-slim
COPY --link --from=builder /usr/local/bin/hs-path-tool /usr/local/bin/

CMD ["/usr/local/bin/hs-path-tool"]
