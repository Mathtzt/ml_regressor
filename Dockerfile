# Usar Python 3.10.11
FROM python:3.10.11-slim-bullseye

# Instalar dependências de sistema
RUN apt-get update && apt-get install -y curl build-essential git \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Instalar Poetry (colocando no PATH global)
RUN curl -sSL https://install.python-poetry.org | python3 - \
    && ln -s /root/.local/bin/poetry /usr/local/bin/poetry

# Configurar Poetry
ENV POETRY_VIRTUALENVS_CREATE=false \
    POETRY_NO_INTERACTION=1

WORKDIR /app

# Copiar arquivos de configuração
COPY pyproject.toml poetry.lock* ./

# Instalar dependências
RUN poetry install --no-root --no-interaction --no-ansi

# Copiar código
COPY src/ ./src/

# Comando padrão
CMD ["/bin/bash"]
