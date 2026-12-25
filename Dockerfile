FROM nginx:alpine

# Liste explicite des fichiers publiés : tout ce qui n'est pas nommé ici (.git,
# documentation interne, configuration) reste hors du site. Ne pas revenir à « COPY . ».
COPY index.html en-ca.html styles.css script.js theme-init.js favicon.svg /usr/share/nginx/html/
COPY assets/lyonnel-portrait.jpg /usr/share/nginx/html/assets/
COPY assets/badges/*.png assets/badges/*.svg /usr/share/nginx/html/assets/badges/
COPY assets/fonts/ /usr/share/nginx/html/assets/fonts/

EXPOSE 80
