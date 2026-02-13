FROM odoo:19

USER root

# Install system dependencies, Thai fonts, and UTF-8 support
RUN apt-get update && \
    apt-get install -y python3-pip python3-full \
    fonts-thai-tlwg \
    fonts-dejavu-core fonts-liberation2 \
    locales && \
    locale-gen en_US.UTF-8 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Copy requirements file
COPY requirements.txt /tmp/requirements.txt

# Install Python packages
# RUN pip3 install --break-system-packages -r /tmp/requirements.txt

USER odoo

#docker-compose --project-name=w_service up --build --force-recreate -d