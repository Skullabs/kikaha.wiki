---
title: "Routing with Undertow API"
excerpt: "Using the undertow HttpHandler API to route your application"
---
Undertow is the Kikaha's HTTP engine. Behind the scenes all method mapped through the uRouting API will be delegated to an undertow's HttpHandler implementation. Developers who are familiar with this API could use Kikaha to auto-deploy its HttpHandler's routes.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport io.undertow.server.*;\nimport io.undertow.utils.*;\nimport kikaha.core.api.*;\nimport javax.inject.*;\n\n@Singleton\n@WebResource( value=\"/hello/world\", method=\"GET\" )\npublic class HelloWorldResource implements HttpHandler {\n  @Override\n  public void handleRequest(final HttpServerExchange exchange) throws Exception {\n    exchange.getResponseHeaders().put(Headers.CONTENT_TYPE, \"text/plain\");\n    exchange.getResponseSender().send(\"Hello World\");\n  }\n}\n",
      "language": "java",
      "name": "HelloWorldResource.java"
    }
  ]
}
[/block]
The above sample code produces the same result as the example code found at the **undertow.io** documentation page. The ```kikaha.core.modules.http.WebResource``` maps the resource to a endpoint location and HTTP method. But, unlike what happens with regular uRouting methods (and classes), this implementation needs to be managed.
[block:api-header]
{
  "type": "basic",
  "title": "Simplified Undertow API"
}
[/block]
All information available during a HTTP request could be retrieved by the HttpServerExchange object, exposed by the Undertow's HttpHandler interface. It is also an object which you can send response back to the HTTP client. Designed to be flexible, it a low-level API which could also make code a little verbose. Kikaha provide an out-of-box abstraction that a few convenient methods that avoid developers to write verbose code. The following sample code show how is possible to use this simplified API.
[block:code]
{
  "codes": [
    {
      "code": "import kikaha.urouting.*;\nimport javax.inject.*;\nimport io.undertow.server.*;\n\n@Singleton\npublic class MySampleRedirectHttpHandler implements HttpHandler {\n\n  @Inject UndertowHelper requestHelper;\n\n  @Override\n  public void handleRequest(final HttpServerExchange exchange) throws Exception {\n    // A wrapper for HttpServerExchange\n    SimpleExchange simplified = requestHelper.simplify( exchange );\n    String newLocation = simplified.getRelativePath() + \"/\" + simplified.getQueryParam( \"id\", Long.class );\n    simplified.sendResponse( DefaultResponse.seeOther( newLocation ) );\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]

[block:callout]
{
  "type": "info",
  "body": "In order to use the Simplified API, you should **[import](doc:urouting-api)** the ```kikaha-urouting``` module on your project."
}
[/block]