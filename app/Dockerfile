FROM python:3.15.2-slim-bookworm

WORKDIR /app

# doesn't really matter that root owns it cause the user just needs to read and execute
COPY logsum.py /app/

# creating a user named runner with no home directory and giving it access to /out
RUN useradd --system --no-create-home runner \
    && mkdir /out \
    && chown runner /out

# tell it that the user is the one just created
USER runner

# telling it to execute this
ENTRYPOINT ["python", "logsum.py"]
