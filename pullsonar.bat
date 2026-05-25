@echo off
:retry
echo Attempting to pull SonarQube...
docker pull sonarqube:community
if %125% neq 0 (
    echo Failed, retrying in 5 seconds...
    timeout /t 5
    goto retry
)
echo SonarQube pulled successfully!
