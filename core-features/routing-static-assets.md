---
title: "Routing static assets"
excerpt: ""
---
Serving a public resource in Kikaha is the same as serving any other HTTP request. Well, almost the same: it is easier! Basically, it mirrors the URI location sent as request to the web asset folder (```webapp``` if you just created an empty project, or ```src/main/webapp``` if you just configured an ordinary maven project).

By default, routing static assets is disabled. To enable you can set the ```server.static.enable``` property to ```true``` on your configuration file.
[block:code]
{
  "codes": [
    {
      "code": "server:\n  static:\n    enabled: true",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Changing the web asset folder"
}
[/block]
The ```kikaha-maven-plugin``` is responsible for configure your web project, even if you just created an **[empty project](doc:getting-started-in-1-minute)**. On projects created through the command line tool, and project that inherits the default **[kikaha-project](doc:getting-started)**, is possible to change the web folder by changing the property ```config.dir.web``` on your ```pom.xml``` file.
[block:code]
{
  "codes": [
    {
      "code": "<properties>\n\t<config.dir.web>my/new/webapp/folder</config.dir.web>\n</properties>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
If you manually created (or want to manually create) a maven project, you should configure the ```kikaha-maven-plugin``` to point to the correct web folder.
[block:code]
{
  "codes": [
    {
      "code": "<plugin>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>${KIKAHA-VERSION-HERE}</version>\n  <artifactId>kikaha-maven-plugin</artifactId>\n  <configuration>\n  \t<webresourcesPath>path/to/new/location</webresourcesPath>\n  </configuration>\n</plugin>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]