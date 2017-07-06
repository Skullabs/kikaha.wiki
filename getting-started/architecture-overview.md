---
title: "Architecture Overview"
excerpt: ""
---
When you are designing a software which requires a good performance is important to understand exactly what may happen and be prepared to any surprise. The follow picture will help you to understand exactly what Kikaha does provide on its stack.
[block:image]
{
  "images": [
    {
      "image": [
        "https://files.readme.io/UcrKqkkQKYWHi0aNSu6A_Kikaha%20Architecture%20Overview.png",
        "Kikaha Architecture Overview.png",
        "838",
        "391",
        "#d6dde9",
        ""
      ],
      "caption": "Kikaha's architecture overview"
    }
  ]
}
[/block]
If you have in mind that in order to handle HTTP requests Kikaha only require the core module, it's easy to understand that Kikaha is just a tiny layer around most of functionalities Undertow has. The blue blocks represents modules that developers may, or not, include on its stack when they are developing an application. Most of these modules has its default properties already set, thus developers could enable (or disable) them as easy as including one - or more - modules as dependency on your project.

Every configuration process is started by the **Module Loader**, provided by the **Kikaha Core Module**. In fact, all steps needed to start and configure Undertow's internals and deploy HTTP routes are split into a few modules which is loaded by the Module Loader. The following picture will show you an overview of Kikaha's Module Lifecycle.
[block:image]
{
  "images": [
    {
      "image": [
        "https://files.readme.io/0vwOQPGuTnOTiTEl14W1_Kikaha%20Bootstrap%20Overview.png",
        "Kikaha Bootstrap Overview.png",
        "839",
        "684",
        "#5f9f7a",
        ""
      ],
      "sizing": "full",
      "caption": "Kikaha Lifecycle"
    }
  ]
}
[/block]
The first thing is loaded once you start a Kikaha application is the Dependency Injection Context. It is responsible for look into the ClassPath and pre-load all **[SPI](https://docs.oracle.com/javase/tutorial/sound/SPI-intro.html)**s implementations and Singletons. Once CDI is started all configuration files are loaded and made available for the entire application. Module Loader takes place when CDI and Configurations are loaded. As is possible to see at the above picture, all basic routines as configure listening ports and start Undertow. 
[block:api-header]
{
  "type": "basic",
  "title": "Modules Overview"
}
[/block]
Bellow a basic overview of all modules available out-of-box on Kikaha and you can add it into your project.

### Config module
A basic configuration layer which developers are allowed to configure their softwares through human readable YML files.
[block:code]
{
  "codes": [
    {
      "code": "# if you are using the CLI (command line interface)\n# it is probably already added on your project\nkikaha project add_dep \"io.skullabs.kikaha:kikaha-config\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-config</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### CDI module
A very tiny Dependency Injection context. It is quite fast once it was designed to retrieve all information required to the injection process during the source code compilation.
[block:code]
{
  "codes": [
    {
      "code": "# if you are using the CLI (command line interface)\n# it is probably already added on your project\nkikaha project add_dep \"io.skullabs.kikaha:kikaha-injection\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-injection</artifactId>\n</dependency>\n<!-- required at compilation time only -->\n<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-injection-processor</artifactId>\n  <scope>provided</scope>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### Core Features
Contains the routines that loads all modules, configure all smart routes and start the Undertow server. During this process all CDI elements are read, all Singleton objects and all configuration read from the *Classpath* are made available to the entire application.
[block:code]
{
  "codes": [
    {
      "code": "# if you are using the CLI (command line interface)\n# it is probably already added on your project\nkikaha project add_dep \"io.skullabs.kikaha:kikaha-core\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-core</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### Maven plugin
Automates a few daily routines a developer may has while using Kikaha such as creating a zip package or running the current project. You can see it in action on the **[Getting Started guide](doc:getting-started-in-1-minute)**.
[block:code]
{
  "codes": [
    {
      "code": "<plugin>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-maven-plugin</artifactId>\n</plugin>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### Database module
Provide a tiny abstraction over ViburDBCP connection pool. It reads all database configuration and provide a ready-to-inject ```DataSource``` object. You can see more about details about this module **[here](doc:database-access)**.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add_dep \"io.skullabs.kikaha:kikaha-db\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-db</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### JavaMail module
Provide a tiny abstraction over the JavaMail API.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add_dep \"io.skullabs.kikaha:kikaha-db\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-java-mail</artifactId>\n</dependency>",
      "language": "xml"
    }
  ]
}
[/block]
### Hazelcast module
Automates the most important routines when dealing with Hazelcast Distributed Structures. Also, is the Kikaha's Session Clustering main implementation. There is a Hazelcast topic covering most of its functionalities **[here](doc:hazelcast)**.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add_dep \"io.skullabs.kikaha:kikaha-hazelcast\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-hazelcast</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
### micro Routing (uRouting) API
An API heavily inspired on JAX-RS to allow developers map HTTP endpoints through annotations. As happens with CDI routines, it is Reflection-free and provide no overhead at runtime once it converts annotated methods in Undertow routes at compile time.

The micro Routing API have many points of customization - from Serializers to ExceptionHandlers. Most of usual points of customization are already available as uRouting Extension Modules:
- ***JSON support***: available through the ```kikaha-urouting-jackson``` module.
- ***XML support***: available through the ```kikaha-urouting-jaxb``` module.
- ***Mustache templating support***: available through the ```kikaha-urouting-mustache``` module.

There is a detailed guide of uRouting API available **[here](doc:urouting-api)**.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add_dep \"io.skullabs.kikaha:kikaha-hazelcast\"",
      "language": "shell",
      "name": "Using cli"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>PUT-KIKAHA-VERSION-HERE</version>\n  <artifactId>kikaha-hazelcast</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Dependencies"
}
[/block]
Kikaha was designed to be small, and thus, it means its dependency tree was carefully chosen. Bellow are the minimal dependencies you need in order to have a Kikaha application running.

* **[Undertow](http://undertow.io/)** - The main Kikaha's dependency. Basically, Kikaha was developed to be a tiny layer between the developer and Undertow
* **[SnakeYAML](https://bitbucket.org/asomov/snakeyaml)** - Very simple Yaml parser used for configuration propose only.
* **[SLF4j](http://www.slf4j.org/)** - The Kikaha's main logger. See **[Logging Configuration](doc:logging-configuration)** for more details.
* **[JSR-330](http://download.oracle.com/otndocs/jcp/dependency_injection-1.0-final-oth-JSpec/)** - Dependency Injection for Java 1.0 Final Release.

## Extra dependencies
Some of Kikaha's dependencies are imported by optional modules ( e.g. ```kikaha-hazelcast``` ). If you are a Maven/Gradle user, you probably won't download these dependencies manually, but it is good which is the dependency set an application would depend to. Bellow are the list of dependencies imported by Kikaha's optional modules.
* **[Hazelcast](http://hazelcast.org/)** - Very performant, this in-memory datagrid implementation allows Kikaha to distribute its session and provide in-memory persistence for application developers. It is used by ```kikaha-hazelcast``` module. See **[Hazelcast Integration](doc:hazelcast-integration)** for more details.
* **[Jackson](http://wiki.fasterxml.com/JacksonHome)** - a multi-purpose Java library for processing JSON data format. It is used by ```kikaha-urouting-jackson``` module, a module Kikaha uses to provide JSON serialization for routes developed with ```kikaha-urouting``` module.
* **[Mustache](https://github.com/samskivert/jmustache)** - a very fast Mustache implementation for Java.
* **[ViburDBCP](http://www.vibur.org/)** - a very fast Database Connection Pool used by ```kikaha-db``` module.

[block:api-header]
{
  "type": "basic",
  "title": "Understanding Undertow's Internal Architecture"
}
[/block]
Undertow is directly responsible for Kikaha's throughput performance. So, to obtain the best performance results from Kikaha we have to understand the Undertow architecture.

Basically, Undertow have three important things:
* IO Threads - responsible to handle incoming requests
* Worker Threads - responsible to handle requests that take too much time
* Connectors - responsible to handle different protocols, like HTTP, HTTPS and AJP.

Once an HTTP(S) request has arrived in the Undertow connector, an IO Thread handles the connection. It will delegate the connection to your ```HttpHandler```[1] implementation.

> The XNIO worker manages both the IO threads, and a thread pool that can be used for blocking tasks. In general non-blocking handlers will run from withing an IO thread, while blocking tasks such as Servlet invocations will be dispatched to the worker thread pool. [2]

[1](http://undertow.io/undertow-docs/undertow-docs-1.2.0/index.html#built-in-handlers) - More details about Undertow's HttpHandler.
[2](http://undertow.io/undertow-docs/undertow-docs-1.2.0/index.html#management-of-io-and-worker-threads) - Management of IO and Worker Threads
[block:api-header]
{
  "type": "basic",
  "title": "Improving the Routing Performance"
}
[/block]
Kikaha micro Routing API creates a tiny layer between the developer code and Undertow to avoid repetitive boilerplate code. This layer is generated at compilation time, which makes easy to debug your code and find implementation bugs.

There is no magic code here. Basically it:
1. extract parameters
2. un-serializes incomming request body
3. call your route method
4. serializes you response back

Every blocking requests is run under a Worker Thread. Keep in mind that the Worker Thread is configurable through ```server.undertow.worker-threads``` parameter at configuration file. The default value is 200.

If you don't plan to use any IO Blocking operation on your route method, we encourage you to use Asynchronous Routing. This will make you request to be handled in the IO Thread. IO Thread is faster, but have limited resources - usually the number of IO Thread is the same of the number of CPU processors available on you server. You can set your own value changing the ```server.undertow.io-threads``` parameter on your configuration file (default is ```-1``` - setting to the number of CPU processors on the server).

Also, you can set custom Undertow and XNIO (the IO backend used by Undertow) parameters to improve the application performance. All Undertow options can be set at ```server.undertow.server-options```. XNIO options can be set at ```server.undertow.socket-options```. All available options are better described **[here](http://undertow.io/undertow-docs/undertow-docs-1.2.0/index.html#common-listener-options)**, at the Undertow documentation.

Bellow is a configuration file that configures Kikaha to behave exactly as Undertow was **[configured](https://github.com/TechEmpower/FrameworkBenchmarks/blob/master/frameworks/Java/undertow/src/main/java/hello/HelloWebServer.java)** to the **[Techempower Performance Benchmark](https://www.techempower.com/benchmarks/#section=data-r10&hw=ec2&test=plaintext)**.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tundertow:\n    io-threads: -1\n    worker-threads: 200\n    buffer-size: 16384 # 1024*16\n\n    socket-options:\n      BACKLOG: 10000\n\n    server-options:\n      ALWAYS_SET_KEEP_ALIVE: false\n      ALWAYS_SET_DATE: true\n      ENABLE_CONNECTOR_STATISTICS: false\n      RECORD_REQUEST_START_TIME: false\n",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]