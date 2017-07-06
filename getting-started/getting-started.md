---
title: "Creating a Kikaha maven project"
excerpt: "This page will help you get started with kikaha. You'll be up and running in a jiffy!"
---
The most common way to configure a Kikaha project is using [Apache Maven](http://maven.apache.org/). Just create a ```pom.xml``` file and set ```kikaha-project``` as your maven parent project. It will setup up a minimal project containing the ```kikaha-core``` API and the ```kikaha-maven-plugin```.
[block:code]
{
  "codes": [
    {
      "code": "<project xmlns=\"http://maven.apache.org/POM/4.0.0\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n\txsi:schemaLocation=\"http://maven.apache.org/POM/4.0.0 http://maven.apache.org/maven-v4_0_0.xsd\">\n\n\t<modelVersion>4.0.0</modelVersion>\n\n\t<parent>\n\t\t<groupId>io.skullabs.kikaha</groupId>\n\t\t<artifactId>kikaha-project</artifactId>\n\t\t<version>PUT-KIKAHA-VERSION-HERE</version>\n\t</parent>\n\n\t<groupId>sample.app</groupId>\n\t<version>1.0-SNAPSHOT</version>\n\t<artifactId>kikaha-app</artifactId>\n\t<packaging>jar</packaging>\n  \n  <dependencies>\n\t\t<dependency>\n\t\t\t<groupId>io.skullabs.kikaha</groupId>\n\t\t\t<artifactId>kikaha-core</artifactId>\n\t\t</dependency>\n    <!-- Configuring a logging library: using JDK defaults -->\n\t\t<dependency>\n\t\t\t<groupId>org.slf4j</groupId>\n\t\t\t<artifactId>slf4j-jdk14</artifactId>\n\t\t\t<version>${version.slf4j}</version>\n\t\t</dependency>\n  </dependencies>\n\n</project>\n",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
Kikaha follow the default maven directory structure convention, but they are optional. You can configure your own structure if you want it. The default directories are:
- ```src/main/java``` - For your routes and another Java classes
- ```src/main/resources``` - For your resource files ( Server configuration, JPA configuration, template configuration, etc )
- ```src/main/webapp``` - For your static files or templates.
- ```src/test/java``` - For your unit tests
- ```src/test/resources``` - For your test resources

Kikaha uses SLF4j as its main logging provider. You are allowed to use any SLF4j compliant implementation. At this example, we are using Logback. We encourage you to take a look at the **[Logging Configuration](doc:logging-configuration)** topic for more details about how to properly configure a logging system for your application.

## Running your application
Kikaha has its own maven plugin (```kikaha-maven-plugin```). You can use it to run your project without the need to deploy it in pre-built environment. As mentioned before, this plugin was already set on ```kikaha-project``` so, you don't have to mind about its configuration. You are able to run the server directly from the command line:
```console
# compilation lines will ommited
$ kikaha run_app
jun 08, 2016 6:55:25 PM kikaha.config.ConfigLoader loadFiles
INFO: Loading configurations from: file:/home/miere/.m2/repository/io/skullabs/kikaha/kikaha-core/2.0.0-beta4/kikaha-core-2.0.0-beta4.jar!/META-INF/defaults.yml
jun 08, 2016 6:55:25 PM kikaha.core.modules.security.DefaultSecurityContextFactory postConstruct
WARNING: The DefaultSecurityContextFactory isn't designed for production proposes. Please consider using the HazelcastSecurityContextFactory.
jun 08, 2016 6:55:25 PM kikaha.core.modules.http.HttpModule loadHttpListener
INFO: Listening for HTTP requests at 0.0.0.0:9000
jun 08, 2016 6:55:25 PM kikaha.core.modules.undertow.UndertowBasicConfigurationModule load
INFO: Configuring Undertow options...
jun 08, 2016 6:55:25 PM kikaha.core.modules.undertow.UndertowBasicConfigurationModule setBufferSize
INFO:   buffer-size: 1024
jun 08, 2016 6:55:25 PM org.xnio.Xnio <clinit>
INFO: XNIO version 3.3.6.Final
jun 08, 2016 6:55:25 PM org.xnio.nio.NioXnio <clinit>
INFO: XNIO NIO Implementation Version 3.3.6.Final
jun 08, 2016 6:55:25 PM kikaha.core.cdi.ApplicationRunner main
INFO: Application started in 109ms.
```
## Packaging and Installing your application
With Kikaha's Maven Plugin you can also bundle your project into a zip file:
```console
# compilation lines will ommited
$ kikaha package
# copying and installing your just built project
$ cp target/yourproject-version.zip /opt/
$ cd /opt/
$ unzip yourproject-version.zip
# running your project in background
$ cd yourproject-version
$ chmod +x bin/kikaha.sh
$ bin/kikaha.sh start
```
If your build proceed with success, the generated bundle will have the follow structure:
- ```bin``` - contains useful scripts to start kikaha
- ```conf``` - contains boilerplate configuration files
- ```lib``` - contains your maven defined dependencies
- ```webapp``` - contains your static files
[block:api-header]
{
  "type": "basic",
  "title": "Doing it your way"
}
[/block]
Create a Kikaha was easy, but what if you create your own project anatomy? The above project was made using ```kikaha-project``` artifact as parent project definition. It brings to your project a few preset configurations that will make easy to change almost everything on your Maven project anatomy.

## Setting custom source and resource folders to your project
Please consider the following snippet code:
[block:code]
{
  "codes": [
    {
      "code": "<properties>\n  <config.dir.source>sources</config.dir.source>\n  <config.dir.resource>resources</config.dir.resource>\n  <config.dir.test.source>tests</config.dir.test.source>\n  <config.dir.test.resource>tests-resources</config.dir.test.resource>\n  <config.dir.output>output</config.dir.output>\n  <config.dir.web>webapp</config.dir.web>\n</properties>",
      "language": "xml"
    }
  ]
}
[/block]
The above snippet once is put on your ```pom.xml``` file it changes your project's folder configuration to:
- ```sources``` - For your routes and another Java classes
- ```resources``` - For your resource files ( Server configuration, JPA configuration, template configuration, etc )
- ```webapp``` - For your static files or templates.
- ```tests``` - For your unit tests
- ```tests-resources``` - For your test resources

## Integration Tests vs Unit Tests
By default, ```kikaha-project``` provides a set of unit-test configuration for your project. It allows you configure whether you will run all your unit tests, all your integration tests or both. Bellow is the default configuration.
[block:code]
{
  "codes": [
    {
      "code": "<properties>\n  <config.skip.tests>false</config.skip.tests>\n  <config.skip.tests.unit>${config.skip.tests}</config.skip.tests.unit>\n  <config.skip.tests.integration>${config.skip.tests}</config.skip.tests.integration>\n</properties>",
      "language": "xml"
    }
  ]
}
[/block]
With you want to skip unit tests, you can run your command line redefining the ```config.skip.tests.integration``` to ```true```. It also makes easier to create tests and deployment profiles to your project.

## Keep control of your project dependencies
As mentioned before, ```kikaha-project``` provides a set of dependencies ready to be imported on your project but only the bellow set of dependencies (both not needed at runtime) are automatically set on your project. These dependencies are useful libraries that will make easier to test unity your source code and avoid repetitive boilerplate codes.
[block:code]
{
  "codes": [
    {
      "code": "<dependencies>\n  <dependency>\n    <groupId>junit</groupId>\n    <artifactId>junit</artifactId>\n  </dependency>\n  <dependency>\n    <groupId>org.projectlombok</groupId>\n    <artifactId>lombok</artifactId>\n  </dependency>\n  <dependency>\n    <groupId>org.mockito</groupId>\n    <artifactId>mockito-core</artifactId>\n  </dependency>\n</dependencies>",
      "language": "xml"
    }
  ]
}
[/block]
You can get more details about these dependencies at the **[Architecture Overview](doc:architecture-overview)** topic of  this documentation.