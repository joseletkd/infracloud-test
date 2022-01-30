# Infracloud-test

===========================================================

This is a Private Repository for Infracloud Assesment test

1.Pulled the container image and tried running the image.

```
docker pull infracloudio/csvserver:latest 

docker run -d --platform linux/amd64 --rm --name infracloudio infracloudio/csvserver:latest
```
2.Observed that the container is failing. The container was getting failed due to the absence of /csvserver/inputdata.

```
docker logs 31e4da2f9c8e 2022/01/29 
15:18:40 error while reading the file "/csvserver/inputdata": open /csvserver/inputdata: no such file or directory
```
3.Created a bash script "gencsv.sh" to generate the file "inputFile" for displaying random numbers with indices and mounted as "/csvserver/inputdata" in the conatiner which resolved the error.

```
./gencsv.sh
```

4.Ran the conatiner in the background with the generated file from running the script

```
docker run -it -d --platform linux/amd64 -v /Users/joseletkdevasia/infracloud/solution/inputFile:/csvserver/inputdata --name csvserver infracloudio/csvserver:latest
```

5.Got shell access to the container and found the port on which the application is listening.

```
docker exec -it csvserver bash

csvserver]# netstat -nltp Active Internet connections (only servers) Proto Recv-Q Send-Q Local Address Foreign Address State PID/Program name tcp6 0 0 :::9300 :::* LISTEN 1/qemu-x86_64
```

Stopped and deleted the container.

```
docker stop csvserver 
docker rm csvserver
```

6.Ran the container again with host port mapping to 9393 and environmental variable and checked the output.

```
docker run -it -d -p 9393:9300 --env CSVSERVER_BORDER=Orange --platform linux/amd64 -v /Users/joseletkdevasia/infracloud/solution/inputFile:/csvserver/inputdata --name csvserver infracloudio/csvserver:latest

curl http://localhost:9393
```

7.Created docker-compose.yaml file and ran the application with docker-compose up

8.Added Prometheus container (prom/prometheus:v2.22.0) to the docker-compose.yml file and configured to collect data from application csvserver:9300

