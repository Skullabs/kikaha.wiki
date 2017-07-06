---
title: "Hazelcast"
excerpt: ""
---
Hazelcast is the leading open source in-memory data grid. It was designed to store data in-memory but in a distributed fashion, similar to Memcached and Redis. The ```kikaha-hazelcast``` integrated the most used structures that Hazelcast offers. This guide will cover these features and how do configure them. For a complete set of configurations and features that Hazelcast offers, please refer to the **[Hazelcast documentation](http://hazelcast.org)**.
[block:api-header]
{
  "type": "basic",
  "title": "Configuring your project to use Hazelcast"
}
[/block]
First of all, add ```kikaha-hazelcast``` as dependency.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add-dep \"io.skullabs.kikaha:kikaha-hazelcast\"",
      "language": "shell"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <artifactId>kikaha-hazelcast</artifactId>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
Define where is the ```hazelcast.xml``` file you want to use. As recommended, the bellow sample configuration suggests you to place the ```hazelcast.xml``` file at the ```<resources_dir>/conf``` directory.
[block:code]
{
  "codes": [
    {
      "code": "server:\n  hazelcast:\n    config: \"conf/hazelcast.xml\"",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
Now, you can configure Hazelcast the same way is documented at **[Hazelcast's Manual](http://hazelcast.org/documentation/)**.
[block:api-header]
{
  "type": "basic",
  "title": "Distributed Data Structures"
}
[/block]
Hazelcast offers distributed implementations of Java interfaces. You can find a Java interface list of all available structure Hazelcast offers **[here](http://docs.hazelcast.org/docs/3.6/manual/html-single/index.html#distributed-data-structures)**.

Despite being very useful, use Hazelcast is very labor and verbose. Kikaha's Hazelcast module is a tiny layer that integrates most of these distributed structures with the CDI module, allowing developers to inject Hazelcast structures anywhere. Bellow, there is a class with all Hazelcast structures developers are allowed to inject on its classes.
[block:callout]
{
  "type": "info",
  "body": "Note that Hazelcast module uses the ```javax.inject.Named``` annotation to identify the Distributed Structure is about to be instantiated. It is a mandatory annotation."
}
[/block]

[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport javax.inject.*;\nimport java.util.*;\nimport java.concurrency.atomic.*;\n\nimport com.hazelcast.core.*;\n\n@Singleton\npublic class SampleService {\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tIMap<Long, AtomicBoolean> map;\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tMultiMap<Long, AtomicBoolean> multimap;\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tIQueue<AtomicBoolean> queue;\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tISet<AtomicBoolean> set;\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tIList<AtomicBoolean> list;\n\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tITopic<AtomicBoolean> topic;\n\t\n\t@Inject\n\t@Named( \"atomic-booleans\" )\n\tReplicatedMap<Long,AtomicBoolean> replicatedMap; \n\n\t@Inject\n\t@Named( \"executor-service\" )\n\tIExecutorService executorService;\n\n\t@Inject\n\t@Named( \"ilock\" )\n\tILock lock;\n\t\n\t@Inject\n\t@Named( \"id-generator\" )\n\tIdGenerator idGenerator;\n}",
      "language": "java",
      "name": "SampleService.java"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Programmatically configuring Hazelcast's Distributes Data Strucutures"
}
[/block]
It is possible to be notified when Kikaha creates an instance of any Hazelcast's Distributes Data Strucutures (DDS). It helps to fill the gap when Hazelcast doesn't provide a data loader ou data store for a specific DDS.

Every time a distributable strucuture is created in the JVM, Kikaha searches for ```kikaha.hazelcast.HazelcastProducedDataListener``` implementations. Bellow is illustrated how is ossible to define the initial ID for a Hazelcast ```IdGenerator```.

> Note that, in order be reachable by the Kikaha's Hazelcast module at the start up time, you have to make all ```kikaha.hazelcast.HazelcastProducedDataListener``` implementations **[injectable](doc:dependency-injection)**.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.hazelcast.HazelcastProducedDataListener;\nimport com.hazelcast.core.*;\nimport javax.inject.*;\n\n@Singleton\npublic class IdGeneratorLoader\n\timplements HazelcastProducedDataListener<IdGenerator> {\n  \n  @Inject\n  // Inject your dao or JDBC connection here to retrieve data from DB\n  IdGeneratorDao dao;\n\n\tpublic void dataProduced( IdGenerator data ){\n  \tlong lastId = dao.loadLastIdFromDatabase( data.getName() );\n    data.init( lastId );\n  }\n}",
      "language": "java",
      "name": "IdGeneratorLoader.java"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Distributed Session Management with Hazelcast"
}
[/block]
As described at the **[Authentication and authorization](doc:understanding-authentication-and-authorization-wit)** topic, Kikaha will store all logged in user's information into a ```kikaha.core.security.SessionStore``` implementation. Kikaha's Hazelcast module implements a SessionStore that store any Session (and its data) into a ```com.hazelcast.core.IMap``` called ```session-cache```. Developers are encouraged to configure the *session-cache*'s eviction policy at the ```hazelcast.xml``` file, in order to avoid ```OutOfMemoryException```.

Basically, to setup Hazelcast as your Session Manager, once you had added ```kikaha-hazelcast``` as a dependency, we just need to configure the Hazelcast as the primary ```SecurityContext``` of your application by changing the ```server.auth.security-context-factory``` property of your configuration file to point to ```kikaha.hazelcast.HazelcastSecurityContextFactory``` implementation.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tauth:\n  \tsecurity-context-factory: kikaha.hazelcast.HazelcastSecurityContextFactory",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
Bellow a sample ```hazelcast.xml``` file, that evicts 25% of all stored session based on LRU eviction police. For more details about eviction policy, please consider read the **[Hazelcast's Manual](http://docs.hazelcast.org/docs/3.6/manual/html-single/index.html#evicting-map-entries)** entry about this topic.
[block:code]
{
  "codes": [
    {
      "code": "<hazelcast\n\txsi:schemaLocation=\"http://www.hazelcast.com/schema/config hazelcast-config-3.4.xsd\"\n\txmlns=\"http://www.hazelcast.com/schema/config\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\">\n\n  <map name=\"default\">\n    <time-to-live-seconds>0</time-to-live-seconds>\n    <max-idle-seconds>0</max-idle-seconds>\n    <eviction-policy>LRU</eviction-policy>\n    <max-size policy=\"PER_NODE\">5000</max-size>\n    <eviction-percentage>25</eviction-percentage>\n    <min-eviction-check-millis>100</min-eviction-check-millis>\n  </map>\n\n</hazelcast>",
      "language": "xml",
      "name": "hazelcast.xml"
    }
  ]
}
[/block]