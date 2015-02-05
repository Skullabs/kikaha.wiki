The easiest way to create a new kikaha application is through maven. First of all, create a ```pom.xml``` file with the content bellow:

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
	xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/maven-v4_0_0.xsd">
	<modelVersion>4.0.0</modelVersion>

	<parent>
		<groupId>io.skullabs.kikaha</groupId>
		<version>1.2.0</version>
		<artifactId>kikaha-project</artifactId>
	</parent>

	<groupId>kikaha.sample</groupId>
	<artifactId>kikaha-sample</artifactId>
	<version>1.0.0-SNAPSHOT</version>
	<name>kikaha Sample</name>
	<packaging>jar</packaging>

</project>
```
Kikaha follow the default maven directory structure convention, but they are optional. You can configure your own structure if you want it. The default directories are:
- ```src/main/java``` - For your routes and another Java classes
- ```src/main/resources``` - For your resource files ( Server configuration, JPA configuration, template configuration, etc )
- ```src/main/webapp``` - For your static files or templates.
- ```src/test/java``` - For your unit tests
- ```src/test/resources``` - For your test resources

That's it! Could it be simpler?

## Running your application
Kikaha has its own maven plugin ( kikaha-maven-plugin ). You can use it to run your project without the need to deploy it in pre-built environment.

```console
$ mvn install kikaha:run
fev 04, 2015 10:50:08 PM kikaha.core.impl.HttpHandlerDeploymentHook onDeploy
INFORMAÃıES: Looking for HttpHandler routes...
fev 04, 2015 10:50:08 PM kikaha.core.websocket.WebSocketDeploymentHook onDeploy
INFORMAÃıES: Deploying WebSocket resources...
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer createResourceManager
INFORMAÃıES: Exposing resource files at src\main\webapp
fev 04, 2015 10:50:08 PM org.xnio.Xnio <clinit>
INFO: XNIO version 3.3.0.Final
fev 04, 2015 10:50:08 PM org.xnio.nio.NioXnio <clinit>
INFO: XNIO NIO Implementation Version 3.3.0.Final
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer start
INFORMAÃıES: Server started in 406ms.
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer start
INFORMAÃıES: Server is listening at 0.0.0.0:9000
```
## Packaging and Installing your application
With Kikaha's Maven Plugin you can also bundle your project into a zip file.
```console
# compiling and packaging your project
$ mvn install kikaha:package
# copying and installing your just built project
$ cp target/yourproject-version.zip /opt/
$ cd /opt/
$ unzip yourproject-version.zip
# running your project
$ cd yourproject-version
$ bin/kikaha.sh
```
Your bundle has the follow structure:
- ```bin``` - contains useful scripts to start kikaha
- ```conf``` - contains boilerplate configuration files
- ```lib``` - contains your maven defined dependencies
- ```webapp``` - contains your static files
