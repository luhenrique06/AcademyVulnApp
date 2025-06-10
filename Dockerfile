FROM mcr.microsoft.com/dotnet/sdk:8.0

WORKDIR /app

RUN apt-get update && \
    apt-get install -y git && \
    git clone https://github.com/Aif4thah/VulnerableLightApp.git

WORKDIR /app/VulnerableLightApp

EXPOSE 3000

CMD ["dotnet", "run", "--url=http://0.0.0.0:3000"]
