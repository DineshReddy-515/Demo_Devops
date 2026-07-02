# Simple static site served via nginx — ready for Docker + Kubernetes deployment
FROM nginx:alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into nginx's web root
COPY index.html /usr/share/nginx/html/
COPY hr-policies.html /usr/share/nginx/html/
COPY holidays.html /usr/share/nginx/html/
COPY css/ /usr/share/nginx/html/css/
COPY js/ /usr/share/nginx/html/js/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
