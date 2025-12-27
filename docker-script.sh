#!/bin/bash

echo -e "\nStarting image pulling from the Docker Hub"
echo -e "\n-----------------------------------------------------------------------------"
sudo docker pull nginx:latest #pull the latest image of nginx from docker hub

IAMGE_ID=$(sudo docker images | awk '{print $2}' | awk NR==2) #Get the image ID for the nginx:latest image
echo -e "\nThe Image ID is $IAMGE_ID"
echo -e "\n"

echo -e "\n===============================Deploying container now==============================="
sudo docker run -d -p 80:80 --name nginx-container $IAMGE_ID

CONTAINER_ID=$(sudo docker ps | awk '{print $1}' | awk NR==2)
echo -e "\nThe container ID is $CONTAINER_ID"
echo -e "\n"

echo -e "\n===============================Showing the container logs==============================="
sudo docker logs $CONTAINER_ID
echo -e "\n"

echo -e "\nContainer is runnning now"
