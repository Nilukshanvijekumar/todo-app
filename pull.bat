@echo off
:retry
echo Attempting to pull Jenkins...
docker pull jenkins/jenkins:lts
if %1% neq 0 (
    echo Failed, retrying in 5 seconds...
    timeout /t 5
    goto retry
)
echo Jenkins pulled successfully!
