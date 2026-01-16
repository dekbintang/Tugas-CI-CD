# 1. Menggunakan base image Nginx versi Alpine (versi ringan)
FROM nginx:alpine

# 2. Pindah ke direktori default tempat Nginx menyimpan file web
WORKDIR /usr/share/nginx/html

# 3. Menyalin file index.html dari komputer ke dalam folder tersebut
COPY index.html .

# 4. Membuka Port 80 (Port standar HTTP)
EXPOSE 80

# 5. Menjalankan perintah Nginx saat container dinyalakan
CMD ["nginx", "-g", "daemon off;"]