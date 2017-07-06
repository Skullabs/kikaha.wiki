---
title: "uRouting API"
excerpt: "A simple routing API in a JAXRS fashion optimized at compile time"
---
## What is a route?
The router is the component that translates each incoming HTTP request to a method call. In this documentation we conventionally call these methods ```route```. The main Kikaha's **micro Routing** mechanism is defined by the ```kikaha-urouting``` module, although is also possible to through ```io.undertow.server.HttpHandler```.

## What is the micro Routing API?
The **micro Routing** is a* compile time generated* layer that binds your controller method to the Undertow's low-level API. It means that, under the hood, a class that implements ```io.undertow.server.HttpHandler``` is generated to call your **route method**.

## So, basically, Kikaha just delegates a request handled by Undertow's to my code?
Yes, it is just a tiny bridge layer between your code and Undertow server.

## How do I define a micro route?
The micro routing was developed to be simple and with low (or almost no) overhead. Its API was strongly inspired by** [JAX-RS](http://www.mkyong.com/tutorials/jax-rs-tutorials/)**, **[Play Framework](https://www.playframework.com)** and **[Scalatra](http://www.scalatra.org)**, both awesome and powerful technologies that together cover most part of JVM's web developers community.

Basically, to create a micro route you should annotate a method with a ```@GET``` and ```@Path``` annotations, as shown by the bellow example.
[block:callout]
{
  "type": "info",
  "body": "The sample codes provided here will make use of classes from ```kikaha.urouting.api``` package. Consider add the ```import kikaha.urouting.api.*;``` on your source in order to reproduce the follow examples."
}
[/block]

[block:code]
{
  "codes": [
    {
      "code": "public class UserResource {\n\n    // the stored data\n    final List<User> users = new ArrayList<>();\n\n    @Path( \"users\" )\n    @GET\n    @Produces(\"application/json\")\n    public List<User> retrieveAllUsers(){\n      return users;\n    }\n}",
      "language": "java"
    }
  ]
}
[/block]
> Notes:
> * It is also possible to define a root path for every route method you create on your class annotating the class with a ```@kikaha.urouting.api.Path```.
> * The ```@kikaha.urouting.api.Produces``` statically defines which is the Content-Type you intent to return
> * You can have as many *route methods* as you want. There is no limitation out-of-box.

## Am I able to handle requests in an asynchronous fashion?
Yes. Some web resources may take a long time to retrieve all data needed to send a response to the HTTP client, such as database queries or web crawling. In case like this you may need to handle the request in an asynchronous fashion to avoid starving Undertow resources ( worker threads, etc ).

The bellow sample code shows how you can send an asynchronous response to the client once your database have a response. The response is sent by ask the ```kikaha.urouting.api.AsyncResponse``` object that was "injected" by the **Request Context** (there is a topic covering this bellow).
[block:code]
{
  "codes": [
    {
      "code": "public class AsyncUserResource {\n\n\t// the database implementation to simplify this sample code\n  // we will use hypothetical implementation bellow to mimic an async db client\n  AsyncDBClient db;\n  \n  @GET\n\t@Path(\"users\")\n  @Produces( Mimes.JSON )\n  public void retrieveUsers( @Context AsyncResponse response ){\n\t\tdb.select().from( User.class )\n      .resultList( ( foundUsers ) -> {\n        response.write( foundUsers );\n      });\n  }\n}",
      "language": "java",
      "name": null
    }
  ]
}
[/block]
## Which HTTP methods you are able to handle?
The following HTTP methods Kikaha is able to handle:
* GET - `kikaha.urouting.api.GET`
* DELETE - `kikaha.urouting.api.DELETE`
* POST - `kikaha.urouting.api.POST`
* PUT - `kikaha.urouting.api.PUT`
* PATCH - `kikaha.urouting.api.PATCH`

## How can I consume the body of a POST or PUT request?
The sample bellow shows how is possible to handle a POST/PUT request with micro Routing API.
[block:code]
{
  "codes": [
    {
      "code": "public class UserResource {\n\n    // the stored data\n    final Set<User> users = new HashSet<>();\n\n  \t// handling both PUT and POST to simplify the example\n    @POST @PUT\n    @Path( \"users\" )\n    @Consumes(\"application/json\")\n  \t// once it does not return a response, the default response is 204\n    public void addUser( User user ){\n      users.add( user );\n    }\n}",
      "language": "java"
    }
  ]
}
[/block]
> Notes:
> * The "User" object has no annotation. It will indicates to micro Routing API that it is the representation of the body request.
> * You cannot send more than one object to the server as HTTP does not support this behavior.
> * The ```@kikaha.urouting.api.Consumes``` statically defines which is the Content-Type you intent to consume for the body object.

## Am I able to handle arguments placed at the URI path?
Yes, you are able to handle requests in a similar as JAXRS does. Bellow is an example showing how you can retrieve a user by its id. In this case, the id is placed as a **path parameter** inside the URI path you defined at ```@kikaha.urouting.api.Path``` annotation.
[block:code]
{
  "codes": [
    {
      "code": "public class UserResource {\n\n    // the stored data\n    final Map<Long, User> users = new HasmMap<>();\n\n    @GET\n\t\t@Path( \"users/{id}\" )\n    @Produces(\"application/json\")\n    public User retrieveUserById( @PathParam(\"id\") Long id ){\n      return users.get( id );\n    }\n}",
      "language": "java"
    }
  ]
}
[/block]
> Notes:
> * The ```@kikaha.urouting.api.PathParam``` was used to extract the "id" parameter from the path. There is also more information you can retrieve from the request using pre-defined annotation from micro Routing API. Bellow are some examples:
> * ```@kikaha.urouting.api.QueryParam( "id" )```: Retrieves the sent query parameters named "id"
> * ```@kikaha.urouting.api.CookieParam( "SESSION_ID" )```: Retrieves the first sent cookie named "SESSION_ID"
> * ```@kikaha.urouting.api.HeaderParam( "X-Token" )```: Retrieves the first send header named "X-Token".
> * You can also **inject arguments from the Request Context** using the ```@kikaha.urouting.api.Context```.

## Am I able to define Headers, Cookies or custom status codes for my route methods?
Yes, absolutely. Similar to JAX-RS, you can return an instance of ```kikaha.urouting.api.Response``` to define custom data you want to send back to the HTTP client.

The method ```addUser``` at bellow sample code shows how you can send the **[location header](http://en.wikipedia.org/wiki/HTTP_location)** of a just created object.
[block:code]
{
  "codes": [
    {
      "code": "@Path( \"users\" )\n@Produces(\"application/json\")\n@Consumes(\"application/json\")\npublic class UserResource {\n\n\t\t// the stored data\n    final Map<Long, User> users = new HasmMap<>();\n\n    @GET\n\t\t@Path( \"{id}\" )\n    public User retrieveUserById( @PathParam(\"id\") Long id ){\n      return users.get( id );\n    }\n\n  \t// handling both PUT and POST to simplify the example\n    @POST @PUT\n    public Response addUser( User user ){\n      users.put( user.getId(), user );\n      return DefaultResponse.response()\n        \t.statusCode( 204 )\n        \t.header( \"Location\", \"/users/\" + user.getId() );\n    }\n}",
      "language": "java",
      "name": "UserResource.java"
    },
    {
      "code": "public class User {\n  // weak auto-generated id for sample usage only\n  // do not use under production\n  long id = new Date().getTime();\n  String name;\n  // getters and setters here...\n}",
      "language": "java",
      "name": "User.java"
    }
  ]
}
[/block]
> Notes:
> * The ```DefaultResponse``` is the main implementation of ```Response``` interface
> * It has some static constructor methods to make development easier
> * It allows you to set the **response status code**, **include headers** and **define new cookies**.
> * It also allows you to **define the body** and the **content-type** of your response.
[block:api-header]
{
  "type": "basic",
  "title": "Injecting dependencies into routes"
}
[/block]
All Kikaha's uRouting route is automatically deployed as **[an injectable service](doc:dependency-injection)**. In practice, it means that, if you are using the **[CDI module](doc:dependency-injection)**, you could inject any dependency through the ```@javax.inject.Inject``` annotation, even if you does not annotate the class with the ```@javax.inject.Singleton``` annotation.
[block:api-header]
{
  "type": "basic",
  "title": "Injecting arguments from Request Context"
}
[/block]
In every request received Undertow stores the request data (headers, cookies, query parameters, etc) in an instance of ```HttpServerExchange``` object. This object was designed to provide any useful data while the request is happening (*request context* only). You cannot access this informations outside of a request.
 
Sometimes you need to extract some meta information from your requests, like Autentication Tokens, the current Logged In user, the current Tenant, etc. It can become a repetitive task if you have many routing endpoints. Kikaha allows developers to inject data retrieved by the *request context* into your routing methods.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.urouting.api.*;\nimport io.undertow.security.idm.Account;\n\npublic class UserResource {\n  \n  @POST\n  public void persistUser( @Context Account account, User user ){\n    // do something with the logged in account\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
The above example code shows how is possible to inject the current logged in account in the ```persistUser``` method. Note that the ```@kikaha.urouting.api.Context``` annotation was used to inject the ```io.undertow.security.idm.Account``` object extracted from the Undertow's request context object (HttpServerExchange).

Out of box, Kikaha allows developers to inject the following data extracted from Request Context:
* ```io.undertow.security.idm.Account```: the Undertow implementation of current logged in user
* ```io.undertow.server.HttpServerExchange```: the object that contains all data available at  request context
* ```io.undertow.server.handlers.form.FormData```: Undertow implementation used to represent a Form Data received by the HTTP client
* ```io.undertow.security.api.SecurityContext```: Undertow implementation used to represent the security context from the current request.
* ```kikaha.core.security.SecurityContext```: A Kikaha specific implementation of Undertow's *io.undertow.security.api.SecurityContext*. It has an improved API and offers a more convenient approach to deal with the current session.
* ```kikaha.core.security.Session```: The current logged in session. It allows developers to store data into the current session.

Developers are encouraged to create their own ```kikaha.urouting.api.ContextProducer``` every time is needed to inject meta-data received from current request context.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.urouting.api.*;\nimport javax.inject.*;\n\n@Singleton\npublic class TenantContextProducer implements ContextProducer<Tenant> {\n\n\t@Override\n\tpublic Tenant produce( HttpServerExchange exchange ) throws RoutingException {\n    String hostAndPort = exchange.getHostAndPort()\n\t\treturn new Tenant( hostAndPort );\n\t}\n}",
      "language": "java",
      "name": "TenantContextProducer.java"
    },
    {
      "code": "public class Tenant {\n\n\tfinal private String hostAndPort;\n\n\tpublic Tenant( String hostAndPort ){\n  \tthis.hostAndPort = hostAndPort;\n  }\n  \n  public String toString(){\n  \treturn hostAndPort;\n  }\n}",
      "language": "java",
      "name": "Tenant.java"
    },
    {
      "code": "@Path(\"api/users\")\npublic class UserResource {\n\n\t@GET\n  @Path(\"{userId}\")\n  public User retrieveUserById(\n  \t@Context Tenant tenant, @PathParam(\"userId\") Long id ){\n    // do something\n  }\n}",
      "language": "java",
      "name": "UserResource.java"
    }
  ]
}
[/block]
The above sample implementation shows how is possible to inject a Tenant object (representing which is the tenant of current request) in the routing method. At this example, we are assuming that the Tenant Id is the current sub-domain, like ```mycustomer.mydomain.com```, but it is possible to retrieve this information from dynamic sources like databases or some cache mechanisms like **[Hazelcast](doc:hazelcast-integration) **.
[block:api-header]
{
  "type": "basic",
  "title": "Handling File Uploads"
}
[/block]
The sample code bellow shows how to handle an upload request with *'multipart/form-data'* content type.
[block:code]
{
  "codes": [
    {
      "code": "@Path(\"api/pdf/upload\")\npublic class PDFUploadResource {\n\n\t@MultiPartFormData\n  public void handleUpload( File file ){\n  \tSystem.out.println( file.getName() );\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
The *File file* parameter, that represents the uploaded file, can be altogether if other special parameters like ```@PathParam``` or ```@Context``` annotated attributes.
[block:api-header]
{
  "type": "basic",
  "title": "Handling Exceptions"
}
[/block]

[block:code]
{
  "codes": [
    {
      "code": "@Singleton\npublic class UserService {\n  \n  @Inject\n  EntityManager em;\n\n  @GET\n\t@Path(\"users\")\n  public Iterable<User> retrieveUsers(){\n    Query query = em.createQuery(\"SELECT e FROM User e\");\n    return (Iterable<User>) query.getResultList();\n  }\n}",
      "language": "java",
      "name": null
    }
  ]
}
[/block]
Consider the above sample code. The ```retrieveUsers``` is a very straightforward method to retrieve all persisted ```User```s found in the database. But, what would happen if the method throws ```javax.persistence.QueryTimeoutException```. You probably will try to handle this exception with a try/catch block. It wouldn't be a big deal until this behavior starts to repeat in every method that uses ```Query.getResultList()``` method.

To avoid repetitive coding style handling exceptions, you can define a global Exception Handler. It allows you to define custom HTTP responses when specific exceptions are thrown. The following sample codes illustrates how to handle the ```QueryTimeoutException```.
[block:code]
{
  "codes": [
    {
      "code": "import kikaha.urouting.api.*;\nimport javax.inject.*;\n\n@Singleton\npublic class QueryTimeoutExceptionHandler\n  implements ExceptionHandler<QueryTimeoutException> {\n  \n  public Response handle( QueryTimeoutException cause ){\n    return DefaultResponse.serverError( cause.getMessage() );\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
> Note that we should make ```QueryTimeoutExceptionHandler``` **[injectable](doc:dependency-injection)**, in order be automatically discovered by Kikaha's start up routine. That's the reason we put the ```@Singleton``` annotation into the class.
[block:api-header]
{
  "type": "basic",
  "title": "Handling custom Content Types"
}
[/block]
What if you are designing an application that will receive data in an uncommon content-type like CVS or even XLS? Kikaha allows developers to include new mechanisms to handle and write back data in any formats (Content-Type) he needs. These mechanisms are called **Serializers and Unserializers**.

### Understanding Unserializers
*Unserializers are mechanisms designed to convert incomming data into another (more useful) format/object.* Every time you make a POST request and send an entity as body, Kikaha uses the *Content-Type* header to detect which ```Unserializer``` will handle this request and convert it into an object that represents your sent entity. The bellow code illustrates how you can handle this POST request.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.urouting.api.*;\nimport javax.inject.*;\n\n@Path(\"api/users\")\npublic class User {\n\n\t@POST\n  @Consumes( \"text/csv\" )\n  public void persistUser( User user ){\n    // call user persistence here \n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
If the HTTP client which is sending the request informs a Content-Type, it will be used to identify which ```kikaha.urouting.api.Unserializer``` implementation will be used to convert the sent data into ```User```. If the Content-Type header is missing, the fallback Content-Type defined by the ```@Consumes``` annotation will be used.

Out-of-box, Kikaha only supports PLAIN TEXT Content-Types. There is a module called ```kikaha-urouting-jackson``` and ```kikaha-urouting-jaxb``` that add JSON and XML support respectively. Bellow you can see how you can create your own CSV unserializer.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.core.modules.http.ContentType;\nimport kikaha.urouting.api.*;\nimport javax.inject.*;\n\n@Singleton\n@ContentType(\"text/csv\")\npublic class CSVUnserializer implements Unserializer {\n  \n  public <T> T unserialize( final HttpServerExchange input, final Class<T> targetClass, String encoding ) throws IOException {\n    // You can use the 'input' object to unserialize the entity\n    // Or import the Simplified Undertow API\n    T instance = // apply your unserialization rule here\n    return instance;\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
## Undestanding Serializers
*Serializers, in other hand, are responsible to convert an Java object into data that will be send back to the HTTP client*. Every time you need retrieve a list of users from your database and send it back to the browser, Kikaha will use the Content-Type returned by ```Response.contentType()``` to determine which ```kikaha.urouting.api.Serializer``` implementation will be used to translate the Java list of objects into a data that the browser understand. The method ```retrieveUsers``` bellow illustrates this.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.urouting.api.*;\nimport javax.inject.*;\n\n@Path(\"api/users\")\npublic class UserResource {\n  \n  // Inject here the services you need to retrieve data...\n  \n  @GET\n  public Response retrieveUsers(){\n    List<User> users = // retrieve the list of users\n    return DefaultResponses.ok( users )\n      .contentType( \"text/csv\" );\n  }\n  \n  @GET\n  @Path(\"alternative1\")\n  @Produces(\"text/csv\")\n  public Response retrieveUsersAlternative1(){\n    List<User> users = // retrieve the list of users\n    return DefaultResponses.ok( users );\n  }\n  \n  @GET\n  @Path(\"alternative2\")\n  @Produces(\"text/csv\")\n  public List<User> retrieveUsersAlternative2(){\n    List<User> users = // retrieve the list of users\n    return users;\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
The above sample code also illustrate two alternative ways to send back the user list to the HTTP cliente. The ```retrieveUsersAlternative1``` shows that is possible to define the produced response Content-Type through the ```@Produces``` annotation. The ```retrieveUsersAlternative2``` shows that you can just return the user list object, also indicating the produced response Content-Type through the ```@Produces``` annotation.

> Note: in both cases (serialization and unserialization), when no Content-Type is defined "text/plain" is assumed. Thus, developers are encouraged always inform the desired Content-Type for each exposed endpoint, or at the class definition