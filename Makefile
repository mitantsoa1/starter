push:
	@if [ -z "$(c)" ]; then \
		echo "Erreur : le message du commit est vide. Utilisez : make push c=\"votre message\""; \
		exit 1; \
	fi
	@echo " Demarrage du push pour les deux depots..."
	
	@echo " Laravel API :"
	-@cd laravel-starter-api && git add . && git commit -m "$(c)" && git push
	
	@echo " Next.js Frontend :"
	-@cd next-front-for-api && git add . && git commit -m "$(c)" && git push
	
	@echo " Termine !"
