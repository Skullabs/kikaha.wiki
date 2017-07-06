---
title: "Getting started in 1 minute"
excerpt: ""
---
As a micro-service middleware, Kikaha is just a library that helps developers to write fast codes faster. In practice it means that you can use any JVM build tool to create you project. Kikaha is available at the Maven Central Repository, so, if you choose to use Maven to build Kikaha we encourage you to take a look at the **[Creating a Kikaha maven project](doc:getting-started)** guide.

To automate most of build routines that maven imposes, Kikaha also comes with a simple Command Line Tool. Indeed, the fastest way to create the first Kikaha is through the [Kikaha's CLI](doc:kikahas-command-line-interface-tool) .

1. Download the **[Kikaha's command line interface tool](doc:kikahas-command-line-interface-tool)**.
2. Run the following commands at your terminal. The comments bellow will helps you to understand what will be done.
[block:code]
{
  "codes": [
    {
      "code": "# create an empty project named first-project\nkikaha project create 2.0 --name=first-project\n# enter into the just created project folder\ncd first-project\n# run your project\nkikaha run-app",
      "language": "shell"
    }
  ]
}
[/block]
Open your browser and enter the address **[http://localhost:9000](http://localhost:9000)**.
And... that's it! You just finished your *1 Minute tutorial*.
[block:api-header]
{
  "type": "basic",
  "title": "Notes about your just created project"
}
[/block]
You just created an empty Kikaha project from empty-project template. It becomes with only a basic set of dependencies leaving up to you include the extra modules and dependencies you need on your project. The dependencies included is:
- The Kikaha Core module
- The Kikaha Dependency Injection module - in order to provide CDI integration
- Logback - as default logging framework

> Out-of-box there is more than one project template available. Please, take a look at the **[Project templates](doc:kikahas-command-line-interface-tool#section-project-templates-)** page for more details.

As opposite from a Kikaha project created as an **[ordinary maven project](doc:getting-started)**, your just created project does not follow the default maven directory structure convention. Indeed, maven lets you configure your own structure, if you want it. The default directory structure we have here were designed to be less verbose and be easier to understand, specially for those developers that isn't quite familiar with Maven.
- ```source``` - To place your routes and another Java classes
- ```resources``` - To place your resource files ( Server configuration, JPA configuration, template configuration, etc )
- ```webapp``` - To place your static files or templates
- ```tests``` - To place your unit tests
- ```tests-resources``` - To place resources that belongs exclusively to unit/integration tests
[block:api-header]
{
  "type": "basic",
  "title": "Nexts steps"
}
[/block]
Now that you just finished your _1 minute tutorial_ you may be interested in:
- **[Creating your first Http Route](doc:creating-your-first-http-route)**
- **[Serving static assets](doc:routing-static-assets)** - when you just want a fast service to server static HTML or Mustache-based content