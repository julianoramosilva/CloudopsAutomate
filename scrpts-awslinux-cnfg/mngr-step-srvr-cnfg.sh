sudo cp node-app.conf /etc/nginx/conf.d/node-app.conf
sudo nginx -t
sudo systemctl enable --now nginx
sudo systemctl reload nginx