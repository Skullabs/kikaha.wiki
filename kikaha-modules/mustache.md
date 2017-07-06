---
title: "Mustache"
excerpt: ""
---
You can use Mustache templates in order to make your HTML more readable. Out-of-box, there is two ways which Kikaha allows developers to use Mustache: serving static templates or defining custom routes that renders mustache templates. Kikaha provides these features as a tiny layer above the [JMustache](https://github.com/samskivert/jmustache) library. To enable this feature on your project use the following command:
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add-dep \"io.skullabs.kikaha:kikaha-urouting-mustache\"",
      "language": "shell",
      "name": "Shell"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <artifactId>kikaha-urouting-mustache</artifactId>\n</dependency>",
      "language": "xml",
      "name": "Maven"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Serving static Mustache templates"
}
[/block]
Most of Single Page Applications (SPA) uses a single HTML page to render the entire application at the browser. Its possible to use Mustache to make the HTML file more readable. Static Mustache templates was designed to SPA, it does not take parameters (by default) but, allows developers to split its templates into small templates and include them as **[partials](https://mustache.github.io/mustache.5.html)**.

By default, templates should be placed at the ```webapp``` folder. Any template that ends with ```.mustache``` extension will be automatically available with the same name, but with a new extension ```.do```. For exemple, if you have a template named ```login.mustache``` placed at the ```views/auth``` folder (relative to the ```webapp``` directory), it will be automatically available as ```http://localhost:9000/views/auth/login.do```.
[block:api-header]
{
  "type": "basic",
  "title": "Setting attributes on Mustache templates"
}
[/block]
Static mustache templates does not allows developers to set up attributes or values into the templates (except partials). To send attributes you have to create a route that set this programmatically.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.mustache.*;\nimport kikaha.urouting.api.*;\nimport javax.inject.*;\nimport java.util.*;\n\n@Singleton\n@Path( \"profiles/detail\" )\npublic class ProfileDetailResource {\n  \n  @GET\n  @Path( \"one\" )\n  @Produces( Mimes.HTML )\n  public MustacheTemplate renderProfileTemplate1() {\n    return new MustacheTemplate()\n      .templateName( \"profile-details.mustache\" )\n      .paramObject( new ProfileDetails( \"World\" ) );\n  }\n  \n  @GET\n  @Path( \"two\" )\n  public Response renderProfileTemplate2(){\n    return MustacheResponse.ok()\n      .templateName( \"profile-details.mustache\" )\n      .header(\"Name\",\"World\")\n      .paramObject( new ProfileDetails( \"World\" ) );\n  }\n} ",
      "language": "java",
      "name": "ProfileDetailResource.java"
    },
    {
      "code": "<html>\n\t<body>\n\t\t<h1>Hello,{{name}}!</h1>\n  </body>\n</html>",
      "language": "html",
      "name": "profile-detailes.mustache"
    },
    {
      "code": "package sample;\n\nimport lombok.*;\n\n@Value\npublic class ProfileDetails{\n \n  final String name;\n}",
      "language": "java",
      "name": "ProfileDetails.java"
    }
  ]
}
[/block]
At the above example there is two endpoints that renders a Mustache Template. Both performs the same task, and renders the same content. But, in a closer look its easy to identify that they have different designs and solves different needs.

The first endpoint, available at ```http://localhost:9000/profiles/detail/one```, we will have the template ```profiles-details.mustache``` rendered, and the object ```ProfileDetailes``` will hold all parameters that the template needs to be rendered (attribute name, in this case).

The second approach, available at ```http://localhost:9000/profiles/detail/two```, we will have a more flexible design. Similar to any ```kikaha.urouting.api.Response```, the ```kikaha.mustache.MustacheResponse``` will allow developer to define custom HTTP Headers, Cookies and Status Code.

In both cases, ```templateName``` method defines which template will be rendered, and ```paramObject``` will hold the object that stores any value needed by the template. It could be any type that JMustache supports. You can see a detailed overview of which types could be rendered **[here](https://github.com/samskivert/jmustache#usage)**.