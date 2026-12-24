.PHONY: db-reset db-test be-build be-test be-run fe-install fe-dev fe-build

MYSQL ?= mysql
DB_USER ?= root

db-reset:
	bash database/reset_db.sh

db-test:
	$(MYSQL) -u $(DB_USER) -p < database/tests/10_schema_test.sql
	$(MYSQL) -u $(DB_USER) -p < database/tests/20_trigger_test.sql
	$(MYSQL) -u $(DB_USER) -p < database/tests/30_procedure_view_test.sql
	$(MYSQL) -u $(DB_USER) -p < database/tests/40_checkout_tx_test.sql

be-build:
	cd backend && mvn clean package -DskipTests

be-test:
	cd backend && mvn test

be-run:
	cd backend && mvn spring-boot:run

fe-install:
	cd frontend && npm install

fe-dev:
	cd frontend && npm run dev

fe-build:
	cd frontend && npm run build
