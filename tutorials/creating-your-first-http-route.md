---
title: "Creating your first Http Route"
excerpt: ""
---
Consider that you need to create an REST Web Service API to create and retrieve users. To simplify our example, we will persist it in a Map.

> We will assume you have installed the **[Command line interface tool](doc:kikahas-command-line-interface-tool)** before you have started following this tutorial.

First of all, create an *empty-project* called *user-sample*.
[block:code]
{
  "codes": [
    {
      "code": "# create the project\nkikaha project create 2.0 --name=user-sample\n# enter into the project folder\ncd user-sample",
      "language": "shell",
      "name": null
    }
  ]
}
[/block]
This will create a project with basic libraries that will enable you to create Http Routes with JSON serialization support.

Then, create the ```User``` class.
[block:code]
{
  "codes": [
    {
      "code": "package sample.user;\n\npublic class User {\n\n    final Long id = System.currentTimeMillis();\n    String name;\n\n    public String getName(){ return name; }\n    public void setName( String name ){\n        this.name = name;\n    }\n}",
      "language": "java",
      "name": "User.java"
    },
    {
      "code": "/* This is a simplified version of the same class User, but using Lombok */\npackage sample.user;\nimport lombok.*;\n\n@Data\npublic class User {\n    long id = System.currentTimeMillis();\n    String name;\n}",
      "language": "java",
      "name": "Lombok Version"
    }
  ]
}
[/block]
Note that *we love simplifications*, so the ```id``` is auto-generated too. Now, lets create our first route class (```UserResource class```).
[block:code]
{
  "codes": [
    {
      "code": "package sample.user;\n\nimport java.util.*;\nimport javax.inject.*;\nimport kikaha.urouting.api.*;\n\n@Path( \"users\" )\n@Produces( Mimes.JSON )\n@Singleton\npublic class UserResource {\n\n    final Map<Long, User> users = new HashMap<Long, User>();\n  \n    @GET\n  \tpublic Collection<User> retrieveAllUsers(){\n      return users.values();\n    }\n\n    @GET\n    @Path( \"{id}\" )\n    public User retrieveUserById(\n            @PathParam( \"id\" ) Long id ) {\n        return users.get( id );\n    }\n\n    @POST\n    @Path( \"{id}\" )\n    @Consumes( Mimes.JSON )\n    public void persistUser( User user ) {\n        users.put( user.getId(), user );\n    }\n}",
      "language": "java",
      "name": "UserResource.java"
    }
  ]
}
[/block]
Now run your application!
[block:code]
{
  "codes": [
    {
      "code": "kikaha run-app",
      "language": "shell"
    }
  ]
}
[/block]
That's it! Now, we have a REST endpoint where you are able to:
* *POST* an ```User``` as JSON at ```http://localhost:9000/users/```
* *GET* all registered users at ```http://localhost:9000/users/```
* *GET* a JSON representation of ```User```, searching by id by at ```http://localhost:9000/users/{the-user-id}```.
[block:api-header]
{
  "type": "basic",
  "title": "Next Steps"
}
[/block]
Now that you have created your first project, you may be interested in:
* Take a look the **[Understanding the micro Routing API](doc:understanding-the-micro-routing-api)** guide for an overview of how the *micro Routing API* works.
* Write your first **[WebSocket](doc:web-socket-routing)** route.
* **[Serving static assets](doc:routing-static-assets)** - when you just want a fast service to server static HTML or Mustache-based content