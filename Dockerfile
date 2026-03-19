
# 1. Obraz bazowy: Ubuntu w najnowszej wersji [cite: 546]
FROM ubuntu:latest

# 2. Autor: Twoje nazwisko i e-mail [cite: 547]
LABEL maintainer="Nowaczek <s101634@pollub.edu.pl>"

# Zapobieganie interaktywnym pytaniom podczas instalacji
ARG DEBIAN_FRONTEND=noninteractive

# 3. Aktualizacja systemu i instalacja serwera Apache [cite: 548, 549]
# Grupowanie poleceń w jedną instrukcję RUN (optymalizacja - 1 warstwa) 
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y apache2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 4. Kopiowanie strony WWW (plik index.html) [cite: 550]
COPY index.html /var/www/html/index.html

# 5. Port (informacyjnie) [cite: 292, 312]
EXPOSE 80

# 6. Uruchomienie serwera Apache przy starcie kontenera
CMD ["apachectl", "-D", "FOREGROUND"]
