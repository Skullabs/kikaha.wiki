---
title: "What is Kikaha"
excerpt: ""
---
Kikaha aims to be *the easiest platform for writing fast microservices*. Written over Undertow platform (you know, it is **[really fast](https://www.techempower.com/benchmarks/#section=data-r10&hw=ec2&test=plaintext)**), it was designed to be a micro container that handle high throughput demands and provide high scalability.  Its internal design is clean-code-driven, because open source software should be easy to be improved. Also, we believe on the JVM communities, what they have done, the goals we already achieved and on its improvements. This make we proud to contribute to JVM, **[the fastest web platform ever](https://www.techempower.com/benchmarks/#section=data-r10&hw=ec2&test=plaintext)**.

[![Maven Central](https://maven-badges.herokuapp.com/maven-central/io.skullabs.kikaha/kikaha-parent/badge.svg)](https://maven-badges.herokuapp.com/maven-central/io.skullabs.kikaha/kikaha-parent)  [![Codeship Status](https://img.shields.io/codeship/3e90ba20-7994-0132-52d3-5ad3a80e87e7/master.svg)](https://www.codeship.io/projects/55927)

[block:api-header]
{
  "type": "basic",
  "title": "First Steps"
}
[/block]
In order to get started with Kikaha you could follow one or more steps bellow:
  * **[1 Minute Tutorial](doc:getting-started-in-1-minute)**  - the easiest (and fastest) way to getting you first project running
  * **[Creating a Kikaha maven project](doc:getting-started)** - for those whom knows Maven basics
  * **[Serving static assets](doc:routing-static-assets)** - when you just want a fast service to server static HTML or Mustache-based content
[block:api-header]
{
  "type": "basic",
  "title": "The Development Stack"
}
[/block]
We believe on OpenSource, and we believe that OpenSource Software should be focused on little tasks, allowing developers to choose what they need to use in their projects. Kikaha, besides depending on the Undertow, it also uses other high-quality libraries to provide a pleasant development environment to its micro-services developers.

* **[CDI JSR299/JSR330](doc:dependency-injection)** Support
* **[micro Routing API](doc:urouting-api) ** an easy-to-use (and compile time generated) routing API that is quite similar to **JAX-RS**.
* **[Jackson](https://github.com/FasterXML/jackson)** for JSON serialization support.
* **[SLF4J](http://www.slf4j.org/)** for logging support
* **[Vibur DBCP](http://www.vibur.org/)** for performant and transparent database access layer
* **[Hazelcast](doc:hazelcast)** for session clustering - which made Kikaha apps stateless. It also is also a great In-Memory Data Grid you can use to persist data.

A detailed overview of Kikaha's dependencies are available [here](doc:architecture-overview) .
[block:api-header]
{
  "type": "basic",
  "title": "License"
}
[/block]
Kikaha is released under Apache 2.0 licensed and will always use (or depends) on OpenSource softwares that is also released under the same license, or that is compatible with [Apache License 2.0](http://www.apache.org/licenses/LICENSE-2.0.html).