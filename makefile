COMPOSE_FILES = -f zookeeper/docker-compose.zookeeper.yml \
                -f kafka/docker-compose.kafka.yml \
                -f producer-topic-csv/docker-compose.producer.yml \
                -f schema-registry/docker-compose.schema.yml \
                -f kafka-ui/docker-compose.ui.yml \
                -f monitoring/docker-compose.monitoring.yml

up:
    docker-compose $(COMPOSE_FILES) up -d

down:
    docker-compose $(COMPOSE_FILES) down

build:
    docker-compose $(COMPOSE_FILES) build
