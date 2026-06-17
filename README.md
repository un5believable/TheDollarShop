TheDollarShop

-Overview-
TheDollarShop is a Dockerized .NET 8 multi-service application for Tropical Fox's Five Dollar Shop

Architecture
------------
RazorUI
  ASP.NET Core Razor Pages
  Port: 8080
  Front-end user interface

TropicalFoxApp
  ASP.NET Core MVC
  Port: 8081
  Back-end business logic and API services

Docker
------
docker compose build
docker compose up
docker compose down

Networking
----------
RazorUI: http://localhost:8080
TropicalFoxApp: http://localhost:8081
Current baseline uses HTTP only.
HTTPS and aspnet-dev-cert.pfx configuration was removed from Docker containers after causing startup failures due to missing certificate paths.

Status
------
Stable baseline achieved June 2026.
