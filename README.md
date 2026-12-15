# hsa-cache

Syftet med HSA-cachen är att kunna automatisera inläsning av HSA-data i VP.
Projektet består av två delar.
1. En javakomponent för att läsa in och validera hsa-filer
2. Ett groovy-skript med konfigurationsfiler för att kunna automatisera uppdatering av hsa-fil i vp.
3. En Docker-image med groovy-script anpassat för att automatisera uppdatering i Kubernetes-kluster.

Dessa finns också färdigpaketerade i form av en jar-fil och en zip-fil [här](https://repo.ntjp.se/service/rest/repository/browse/SKLTP-Releases/se/skltp/hsa-cache/hsa-cache/)

Biblioteket byggs för och kräver Java 25. Spring Framework 7.1.0 är valt
för att matcha Spring Boot 4.2.0. Konsumerande applikationer bör samordna
sina Spring-beroenden med denna version. Camel 4.24 använder samma Spring-bas;
den senaste LTS-serien Camel 4.22 använder Spring Boot 4.1.

Följande skript kan användas för att köra applikationen:

source [path till environment filen]/environment

[path till groovy] -Dlogback.configurationFile=\[path till logback config]/logback.xml -Dhsa.skript.config=[path till skript config]/application.properties -Dgrape.root=[path till groovy dir]/.groovy/   [path till skriptet]/uppdateraHSACache.groovy

Se [här](https://skl-tp.atlassian.net/wiki/spaces/SKLTP/pages/426410008/SKLTP+-+UppdateraHSACache) för mer information.
