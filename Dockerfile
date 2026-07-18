# Use the official .NET SDK image to build the app
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ["CorporateWeb.csproj", "./"]
RUN dotnet restore "CorporateWeb.csproj"
COPY . .
RUN dotnet publish "CorporateWeb.csproj" -c Release -o /app/publish

# Use the official .NET runtime image to run the app
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "CorporateWeb.dll"]
