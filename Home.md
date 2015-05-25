The easiest way to configure a Kikaha project is using [Apache Maven](http://maven.apache.org/). If you do not intent to use Maven to configure, download kikaha's jars [here](https://github.com/Skullabs/kikaha/releases/tag/e1.4.0-Final). This guide will focus only on Maven configuration.

Add the Kikaha uRouting API into your pom.xml. It will allow easy http routing for your project.

> Note that Kikaha depends on [tRip](https://github.com/Skullabs/trip/wiki) as IoC container, so an optional dependency (trip-processor) will be added to boost our development productivity.

```xml
<dependency>
  <groupId>io.skullabs.kikaha</groupId>
  <version>1.4.0</version>
  <artifactId>kikaha-urouting</artifactId>
</dependency>
<dependency>
  <groupId>io.skullabs.trip</groupId>
  <version>1.2.4</version>
  <artifactId>trip-processor</artifactId>
  <scope>provided</scope>
</dependency>
```
Kikaha follow the default maven directory structure convention, but they are optional. You can configure your own structure if you want it. The default directories are:
- ```src/main/java``` - For your routes and another Java classes
- ```src/main/resources``` - For your resource files ( Server configuration, JPA configuration, template configuration, etc )
- ```src/main/webapp``` - For your static files or templates.
- ```src/test/java``` - For your unit tests
- ```src/test/resources``` - For your test resources

## Running your application
Kikaha has its own maven plugin ( kikaha-maven-plugin ). You can use it to run your project without the need to deploy it in pre-built environment. Add the follow plugin to your pom.xml.
```xml
<plugin>
  <groupId>io.skullabs.kikaha</groupId>
  <version>1.4.0</version>
  <artifactId>kikaha-maven-plugin</artifactId>
</plugin>
```
Now, you are able to run the server directly from the command line:
```console
$ mvn install kikaha:run
fev 04, 2015 10:50:08 PM kikaha.core.impl.HttpHandlerDeploymentHook onDeploy
INFO: Looking for HttpHandler routes...
fev 04, 2015 10:50:08 PM kikaha.core.websocket.WebSocketDeploymentHook onDeploy
INFO: Deploying WebSocket resources...
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer createResourceManager
INFO: Exposing resource files at src\main\webapp
fev 04, 2015 10:50:08 PM org.xnio.Xnio <clinit>
INFO: XNIO version 3.3.0.Final
fev 04, 2015 10:50:08 PM org.xnio.nio.NioXnio <clinit>
INFO: XNIO NIO Implementation Version 3.3.0.Final
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer start
INFO: Server started in 406ms.
fev 04, 2015 10:50:08 PM kikaha.core.UndertowServer start
INFO: Server is listening at 0.0.0.0:9000
```
## Packaging and Installing your application
With Kikaha's Maven Plugin you can also bundle your project into a zip file:
```console
$ mvn install kikaha:package
# copying and installing your just built project
$ cp target/yourproject-version.zip /opt/
$ cd /opt/
$ unzip yourproject-version.zip
# running your project
$ cd yourproject-version
$ bin/kikaha.sh
```
If your build proceed with success, the generated bundle will have the follow structure:
- ```bin``` - contains useful scripts to start kikaha
- ```conf``` - contains boilerplate configuration files
- ```lib``` - contains your maven defined dependencies
- ```webapp``` - contains your static files