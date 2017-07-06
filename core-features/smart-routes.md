---
title: "Smart Routes"
excerpt: ""
---
Smart Routes are routes that can change the default behavior of standard requests. With Smart Routes you can redirect, intercept, filter and also proxy requests to another server. There is five basic types of Smart Routes on Kikaha:
- Proxy Routes: where you can proxy specific requests to another server
- Rewrite Routes: permit to rewrite request paths (similar to Apache httpd's ```mod_rewrite```)
- Redirect Routes: send redirect status (30x) for specific requests
- Filters: allow intercept and change any request before it hit the expected endpoint
- CORS: allow developers to configure how do Cross-Origin Requests should behave
[block:api-header]
{
  "type": "basic",
  "title": "Proxing requests to another server (Reverse routing)"
}
[/block]
Assume that we have an Restful application that mainly process PDF and turn its pages into PNG images. Despite the several REST endpoints exposed by the application, only ```/api/pdf/process``` takes a lot of CPU time making the entire application slow while one (or more) PDF is being processed.

It is possible to delegate the request of ```/api/pdf/process``` to another server, avoiding the entire server starving from resources while PDFs is processed. The configuration bellow illustrates how is possible to achieve this.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tsmart-routes:\n  \treverse:\n    \t- path: \"/api/pdf/process\"\n        to: \"http://process.pdf.localdomain/\"",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
At the above example, all requests on ```/api/pdf/process``` will be delegated to the host ```process.pdf.localdomain```.

Now, lets also assume that in our example there is also an indexing routine that takes too much CPU time of our server. Its endpoint is ```/api/pdf/index```. It is possible to use placeholders to make a more versatile routing.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tsmart-routes:\n  \treverse:\n\t\t\t- path: \"/api/pdf/{routine}\"\n        # optionally you can use the virtual-host parameter too.\n        # if not defined, the virtual-host parameter matches any\n        # host, and save the value at the {virtual-host} variable\n        #\n        # virtual-host: \"{virtual-host}\"\n      \tto: \"http://{routine}.pdf.localdomain/\"",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
In this example, not only ```/api/pdf/process``` will be delegated to the host ```process.pdf.localdomain```, also ```/api/pdf/index``` will be routed to ```index.pdf.localdomain``` too.
[block:api-header]
{
  "type": "basic",
  "title": "Internally rewriting some requests URIs"
}
[/block]
The bellow configuration illustrates how you can use Kikaha's *rewrite rule* to serve multiple static sites in a single server instance.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tsmart-routes:\n\t\trewrite:\n\t\t\t- virtual-host: \"{tenant}.static.net\"\n\t\t\t\tpath: \"{path}\"\n\t\t\t\tto: \"{tenant}/{path}\"",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
In this example, once a request comes to *http://customer1.static.net/products/details.html*, it will render the file *details.html* placed at the folder *customer1/products*.
[block:api-header]
{
  "type": "basic",
  "title": "Redirecting URIs"
}
[/block]
Bellow is a configuration that behaves quite similar to the above configuration, but instead of internally rewriting the path to match internal endpoints, it will response a 303 response which the browse will be responsible to make another call at the just specified address.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tsmart-routes:\n\t\tredirect:\n\t\t\t- virtual-host: \"{tenant}.static.net\"\n\t\t\t\tpath: \"{path}\"\n\t\t\t\tto: \"{tenant}/{path}\"",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Filtering requests"
}
[/block]
If create managed implementations of ```kikaha.core.modules.smart.Filter``` interface, you would be able to intercept any incomming request before it reaches any of the internal REST endpoints. The bellow sample code shows how you can filter incoming requests and decide if you should or not avoid the browser to access a specific endpoint.
[block:code]
{
  "codes": [
    {
      "code": "import kikaha.core.modules.smart.*;\nimport kikaha.urouting.*;\nimport javax.inject.*;\n\n@Singleton\npublic class MyInterceptionFilter implements Filter {\n\n  @Inject UndertowHelper undertow;\n\n  public void doFilter(HttpServerExchange exchange, FilterChain chain) {\n    SimpleExchange simpleExchange = undertow.simplify( exchange );\n    long postId = simpleExchange.getQueryParameter( \"postId\", Long.class );\n\n    if ( \"/api/abc\".equals( simpleExchange.getRelativePath() ) && postId > 1000 )\n      simpleExchange.sendResponse( DefaultResponse.forbiden() );\n    else\n      chain.runNext();\n  }\n}",
      "language": "java",
      "name": ""
    }
  ]
}
[/block]
Note that it is using the Simplified Undertow API, which you can see more details **[Routing with Undertow API](doc:routing-with-undertow)**.
[block:api-header]
{
  "type": "basic",
  "title": "Cross-Origin Requests"
}
[/block]
Most of recent browsers can handle Cross-Origin Request if the server is properly configured. Kikaha provides a *Filter* that intercept requests and handle CORS requests. Bellow is the available parameters to configure CORS requests with Kikaha.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tsmart-routes:\n  \tcors:\n    \tenabled: false\n      always-allow-origin: false\n      always-allow-credentials: false\n      allowed-methods:\n       - \"GET\"\n      allowed-hosts:",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
All CORS-related parameters are placed inside the ```server.smart-routes.cors``` path at the configuration file:
- **enabled**: defines where CORS filters is enabled
- **allowed-methods**: define which HTTP Methods are allowed.
- **allowed-hosts**: define which sources could make CORS requests on your application. It could be empty if the ```always-allow-origin``` is set to ```true```.
- **always-allow-origin**: (optional - default false) if ```true```, it will accept of any source
- **always-allow-credentials**: (optional - default false) if ```true```, it will accept cookies from any source