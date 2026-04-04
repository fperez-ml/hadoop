# hadoop

The current project, it is based on the hadoop branch [](https://github.com/apache/hadoop/tree/docker-hadoop-3.3.6)

It simulates a hadoop cluster with the limitations below:
- nodes doesn't map a port
- uploading file using hadoop web browser is not currently working

Please use the included docker-compose.yaml to test it:

```bash
docker-compose build
docker-compose up -d
```

## Makfile macros
- make up: it will create an hadoop cluster
- make clean_all: it will wip out all (including images, volumes)
- make shell_namenod: it will run docker exec bash upon namenode
- make shell_resourcemanager: it will run docker exec bash upon resourcemanager

## Web UI
- http://localhost:9870, hadoop UI
- http://localhost:8088, MapReduce UI


## Uploading files
it's recommended to copy the file into namenode container, then use the hadoop dfs command to create any directories as well as moving files into HDFS filesystem. Please find below an example

```bash
# Copying the current README.md file into hadoop with name MY_README.md
docker cp README.md hadoop-namenode:/opt/hadoop/MY_README.md

# Jumping into namenode container using Makfile macro
make shell_namenode

# Creating a directory, called mydirectory 
hdfs dfs -mkdir -p /mydirectory

# Copying MY_README.md file into the directory
hdfs dfs -put MY_README.md /mydirectory/
```

## Running MapReduce Examples

### Running PI Example

Firstly, run a shell in Resource Manager container

```bash
docker exec -it hadoop-resourcemanager bash
```

Then, follow the steps below to run a MapReduce application to compute the number PI

```bash
make shell_resourcemanager # executing the docker exec command equivalent
### Please be aware of command below it may work for many versions
yarn jar $MR_EXAMPLES/hadoop-mapreduce-examples*.jar pi 20 1000
```

### Running wordcount

Assuming you have already done the step uploading files, and you have the file ```/mydirectory/MY_README.md``` in HDFS. So then execute the snippet below

```bash
 yarn jar $MR_EXAMPLES/hadoop-mapreduce-examples-3.3.6.jar wordcount /mydirectory/MY_README.md /mydirectory/output
```

Una vez finalizado comprobamos el resultado de la ejeución

```bash
hdfs dfs -ls /mydirectory/output
```

As result, you may see a list of files below:

```bash
Found 2 items
-rw-r--r--   1 hadoop supergroup          0 2026-04-08 10:21 /mydirectory/output/_SUCCESS
-rw-r--r--   1 hadoop supergroup       1125 2026-04-08 10:21 /mydirectory/output/part-r-00000
```

Finally, if we want to access to the content of file ```/mydirectory/output/part-r-00000```, we will execute ```hdfs dfs -cat  /mydirectory/output/part-r-00000```