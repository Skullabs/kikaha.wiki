---
title: "Database Access"
excerpt: "Configuring a Connection Pool for your JDBC-based database connections"
---
Connection Pool is a convenient way to deal with JDBC connections and provide nice and efficient performance to the application at all. ViburDBCP is an impressively fast and lightweight Database Connection Pool which Kikaha's Database module provides tight integration with. Include ```kikaha-db``` module on your project in order to have Database support.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add-dep \"io.skullabs.kikaha:kikaha-db\"",
      "language": "shell"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <artifactId>kikaha-db</artifactId>\n</dependency>",
      "language": "xml",
      "name": "Maven"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "Configuring the database module"
}
[/block]
All *DataSource* configurations are made through the ```server.datasources``` entry point at the ```application.conf```.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\tdatasources:\n    default:\n      log-query-execution-longer-than-ms: 20\n      log-stacktrace-for-long-query-execution: false\n      default-auto-commit: true\n      jdbc-url: \"jdbc:mysql://db.corp.com/test_db\"\n      username: \"username\"\n      password: \"p@5zw0rd\"\n\n    production:\n      jdbc-url: \"jdbc:mysql://db.corp.com/test_db\"\n      username: \"username\"\n      password: \"p@5zw0rd\"\n\n    development:\n      jdbc-url: \"jdbc:mysql://localhost/test_db\"\n      username: \"root\"\n      password: \"\"",
      "language": "text",
      "name": "application.conf"
    }
  ]
}
[/block]
Above we have a sample DataSource configuration named ```production```, another one named ```development```, and a third one named ```default```. As you can see, both have the ```jdbc-url```, ```username``` and ```password``` attributes defines: these are required parameters any DataSource should have. Any other parameter is optional, and is configured to use **[Vibur's default values](http://vibur.org)**.

The code bellow makes use from the ```production``` DataSource.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport kikaha.core.api.*;\nimport javax.inject.*;\nimport javax.sql.*;\n\n@Singleton\npublic class EmployeeSearchService {\n\n  @Inject\n  @Named(\"production\") // could be omitted if using the 'default' one.\n  DataSource db;\n\n  public printAllEmployees()\n  {\n\t\ttry (Connection con = ds.getConnection())\n    {\n      Statement stmt = con.createStatement();\n      ResultSet rs = stmt.executeQuery(\"select empid, name from Employee\");\n\n      while(rs.next()){\n        String msg = \"Employee ID=\"+rs.getInt(\"empid\")+\", Name=\"+rs.getString(\"name\");\n        System.out.println( msg );\n      }\n    }\n  }\n}",
      "language": "java",
      "name": "EmployeeSearchService.java"
    }
  ]
}
[/block]
Is  possible to note that, in order to inject "production" DataSource, you should specify the source name through the ```@javax.inject.Named``` annotation. You will have to use that annotation for every DataSource injection point, except when you intent to inject the ```default``` DataSource - in this case, the ```@Named``` annotation is optional.
[block:api-header]
{
  "type": "basic",
  "title": "Connection Pool configuration parameters"
}
[/block]
Most of *Vibur*s configuration was brought to the Kikaha Database module and are available to developers use. Bellow is a list of available parameters and its default values. For more informations, please refer to the Vibur's **[documentation](http://www.vibur.org/#configuration-settings)**. 

* pool-initial-size: 10
* pool-max-size: 100
* pool-fair: true
* pool-enable-connection-tracking: false
* jdbc-url: 
* username: "root"
* password: "root"
* connection-timeout-in-ms: 500
* login-timout-in-seconds: 10
* acquire-retry-delay-in-ms: 1000
* acquire-retry-attempt: 3
* connection-idle-limit-in-seconds: 15
* validate-timeout-in-seconds: 3
* test-connection-query: "isValid"
* init-sql: "isValid"
* log-query-execution-longer-than-ms: 80
* log-stacktrace-for-long-query-execution: true
* log-large-resultset: 500
* log-stacktrace-for-large-resultset: true
* log-connection-longer-than-ms: 100
* clear-sql-warnings: false
* reset-defaults-after-use: false
* default-auto-commit: true
* default-read-only: false
* statement-cache-max-size: 0
* pool-reducer-class: "org.vibur.dbcp.pool.PoolReducer"
* reducer-time-interval-in-seconds: 60
* reducer-samples: 20