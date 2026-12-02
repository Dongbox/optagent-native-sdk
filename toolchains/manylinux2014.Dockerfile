# GCC 10.2.1 / glibc 2.17; tool upgrades are explicit source changes.
FROM quay.io/pypa/manylinux2014_x86_64@sha256:62eeff30ef134a85ec0f97109e008a319b0315ca5e8a6d754ee771556c02622a
ENV PATH=/opt/python/cp312-cp312/bin:$PATH
COPY requirements-producer.lock /tmp/requirements-producer.lock
RUN python -m pip install --require-hashes -r /tmp/requirements-producer.lock
WORKDIR /workspace
