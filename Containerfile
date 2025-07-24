FROM registry.access.redhat.com/ubi9/python-312:9.6 AS builder

USER 0

RUN dnf install -y \
        git \
        git-lfs \
        make \
        gcc \
        python3-devel \
        && dnf clean all

RUN pip install uv

WORKDIR /app

COPY . .

RUN make install
RUN make model
RUN make build-db

FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

COPY --from=builder /app/all-mpnet-base-v2/ /all-mpnet-base-v2/
COPY --from=builder /app/llama_stack_vector_db/ /llama_stack_vector_db/
