# Stage 1: Builder

FROM python:3.12-slim AS Builder

WORKDIR /app

# create virtual environment

RUN python -m venv /opt/veny

#Activate virtual environment

PATH ENV PATH="/opt/venv/bin:$PATH"

# copy requirements.txt

COPY requirements.txt

# install Dependencies

RUN pip install --no-cache-dir -r requirements.txt

# stage 2: production stage

From python:3.12-slim AS production

WORKDIR /app

# COPY virtual environment from builder

COPY --from=builder /opt/venv /opt/venv

# set environment varoables
ENV PATH="/opt/venv/bin:$PATH"
ENV PYTHONNUMUFFERED=1

COPY app.py .

 # create not root user

RUN useradd --create-home appuser

USER appuser

EXPOSE 5000

CMD ["gunicorn", "--bind","0.0.0.0:5000","app:app"]
