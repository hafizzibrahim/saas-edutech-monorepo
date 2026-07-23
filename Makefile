.PHONY: dev-backend dev-frontend dev

dev-backend:
	cd backend && npm run dev

dev-frontend:
	cd frontend && flutter run -d web-server --web-port 8080

dev:
	@echo "Starting Monorepo Development..."
	make -j 2 dev-backend dev-frontend
