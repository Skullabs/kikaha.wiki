---
title: "Dependency Injection"
excerpt: ""
---
Kikaha's core is [SPI](https://docs.oracle.com/javase/6/docs/api/java/util/ServiceLoader.html) based, and uses it to search for implementations of its internal APIs. This allowed Kikaha to keep its development stack quite lean, and does not forces developers to import specific CDI library.

On other hand, Java's CDI (JSR-330 and JSR-299) is a very popular mechanism of *dependency injection* and Kikaha also support it. Both approaches of dependency injection is discussed on the following topics.
[block:api-header]
{
  "type": "basic",
  "title": "Making implementations Injectable"
}
[/block]
At many places at this documentation you will be noticed to make an implementation an **Injectable Service** or a **Managed Service**. Kikaha will consider something an injectable (managed) service if:
* It is defined as an SPI implementation of an interface (or a superclass)
* Is annotated with ```javax.inject.Singleton```
[block:api-header]
{
  "type": "basic",
  "title": "Manually providing dependency as SPI"
}
[/block]
Java 6 brought SPI support out-of-box. It loads implementations of an interface (or extensions of superclasses) dynamically. It allows libraries developers to avoid scans the entire ClassPath in order to find interface implementations at the startup time of an application. Kikaha makes intense use of SPI in order to improve its warm up time.

To make a class an *injectable service* through SPI, as specified the **[Java's ServiceLoader API](https://docs.oracle.com/javase/6/docs/api/java/util/ServiceLoader.html)**, basically you have to create a text file with the *canonical name* of the intended implementation and include a line with the concrete class' canonical name for each implementation you want to available.

For an example, if you just created an implementation of ```kikaha.core.security.AuthenticationMechanism``` and intend to manually make it available as an injectable service you have to create a file at the ```resources``` folder called ```META-INF/services/kikaha.core.security.AuthenticationMechanism``` and insert one line with the canonical name of any your AuthenticationMechanism's implementation.
[block:code]
{
  "codes": [
    {
      "code": "# we have two implementations at this example\nsample.security.UsernameAndPasswordAuthenticationMechanism\nsample.security.SSLAuthenticationMechanism",
      "language": "text",
      "name": "META-INF/services/kikaha.core.security.AuthenticationMechanism"
    }
  ]
}
[/block]
For a more detailed overview about SPI, please take a deep look at the **[Java's ServiceLoader API](https://docs.oracle.com/javase/6/docs/api/java/util/ServiceLoader.html)** documentation.
[block:api-header]
{
  "type": "basic",
  "title": "CDI Support (JSR-330 and JSR-299)"
}
[/block]
Once Kikaha was designed to serve micro-services, in order to keep things simple and avoid complicated/obfuscated code design, it only offers basic JSR-330 and JSR-299 support. Bellow a comparison table of Annotations that is supported by Kikaha CDI Module.
[block:parameters]
{
  "data": {
    "h-1": "CDI (JSR-330/JSR-299)",
    "h-0": "Functionality",
    "0-0": "Singleton services",
    "0-1": "javax.inject.Singleton",
    "1-0": "Inject a service into a field",
    "1-1": "javax.inject.Inject",
    "2-0": "Producer/factory method pattern",
    "2-1": "javax.enterprise.inject.Produces",
    "3-1": "javax.annotation.PostConstruct",
    "3-0": "A method that should be dispatched after a service is instantiated.",
    "4-0": "Multiple services implementing the same type",
    "4-1": "javax.inject.Inject +\njavax.enterprise.inject.Typed (works only on Iterable fields)",
    "5-0": "Create annotations that qualifies candidates to be injected",
    "5-1": "javax.inject.Qualifier"
  },
  "cols": 2,
  "rows": 6
}
[/block]
Kikaha has CDI support available through the ```kikaha-injection``` module.
[block:code]
{
  "codes": [
    {
      "code": "kikaha project add_dep \"io.skullabs.kikaha:kikaha-injection\"",
      "language": "shell"
    },
    {
      "code": "<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>${kikaha.version}</version>\n  <artifactId>kikaha-injection</artifactId>\n</dependency>\n<!-- all dependency is resolved at the compile time.\n     thus, maven kikaha developers should include the\n     following library (needed only at compile time)\n     in order to the Dependency Discovery process works\n     as expected. -->\n<dependency>\n  <groupId>io.skullabs.kikaha</groupId>\n  <version>${kikaha.version}</version>\n  <artifactId>kikaha-injection-processor</artifactId>\n  <scope>provided</scope>\n</dependency>",
      "language": "xml",
      "name": "Maven"
    }
  ]
}
[/block]

[block:api-header]
{
  "type": "basic",
  "title": "The basics of CDI with Samples"
}
[/block]
Every time you need dependency injection on your source code, you will use annotations available at the ```javax.inteject``` and ```javax.enterprise.inject``` packages. On our examples we shall assume we've use the following imports:
[block:code]
{
  "codes": [
    {
      "code": "// basic imports\nimport javax.enterprise.inject.*;\nimport javax.inject.*;",
      "language": "java"
    }
  ]
}
[/block]
###  Injecting dependencies
You can inject both Singleton and Non-Singleton dependencies on your source classes, as long as your class (which will have dependencies injected) is managed through the CDI context. The bellow sample code exemplify this behavior.

[block:callout]
{
  "type": "info",
  "title": "Managed classes",
  "body": "You will see this term widely used at this documentation. Managed classes are classes that is instantiated by the Kikaha's CDI context. Classes that handled requests is an example of classes that the CDI context instantiate at the boot of your application."
}
[/block]

[block:callout]
{
  "type": "info",
  "title": "CDI Context",
  "body": "Is a basic service that initiate the entire Kikaha application. It handles all service discovery needed by the Kikaha Lifecycle. It instantiate, to list a few: Modules, Listeners, Http Handlers, the configuration reader, and all services created by developers. To understand how CDI Context is initialized take a look at the **[Architecture Overview](doc:architecture-overview)** topic of this documentation."
}
[/block]

[block:code]
{
  "codes": [
    {
      "code": "@Singleton\npublic class MySingletonService {}\n\npublic class MyNonSingletonService {\n\n  @Inject MySingletonService singleton;\n}\n\n@Singleton\npublic class AServiceThatInjectDependencies(){\n  \n  @Inject MyNonSingletonService nonSingleton;\n  \n  @Inject MySingletonService singleton;\n}",
      "language": "java"
    }
  ]
}
[/block]
Classes annotated with the ```@Singleton``` annotation will always be managed by the CDI context. The CDI Context will always ensure to satisfy all dependencies a managed class may have. If a non-singleton class is required to be inject, it will be also instantiated and will have all its dependencies resolved too.

### Injecting implementations of Interfaces or Superclasses
It is also possible to inject concrete classes that implements a specific Interface (or extends a specific superclass).
[block:code]
{
  "codes": [
    {
      "code": "public interface Hero {}\n\n@Singleton\npublic class Batman implements Hero {}\n\n@Singleton\npublic class Superman implements Hero {}\n\npublic class ActionSceneThatRequiresAnHero {\n\n  @Inject Hero hero;\n \n}",
      "language": "java"
    }
  ]
}
[/block]
At the above example, the first implementation of Hero available at the class path will be injected into the ```ActionSceneThatRequiresAnHero.hero``` field. In some cases, this may be not the expected behavior. Sometimes, we need all available implementations of a specific interface or superclass. The follow exemple, though, show how is possible to inject all ```Hero``` implementation on a managed class.
[block:code]
{
  "codes": [
    {
      "code": "public interface Hero {}\n\n@Singleton\npublic class Batman implements Hero {}\n\n@Singleton\npublic class Superman implements Hero {}\n\npublic class JusticeLeague {\n\n  @Inject @Typed(Hero.class)\n  Iterable<Hero> heros;\n}",
      "language": "java"
    }
  ]
}
[/block]
> Note: in order to have multiple implementations injected into your classes you should annotate your field with both ```@Inject``` and ```@Typed```  annotations. Also, it should be of ```Iterable``` type.

By default, a service is automatically mapped to be injected as its own class, or its direct implemented interfaces. You can use the ```@Typed``` annotation to specify which types of candidates your implementation should be available for, as shown at the bellow sample code.
[block:code]
{
  "codes": [
    {
      "code": "public interface Hero {}\n\npublic abstract class AbstractHero {}\n\n@Singleton\n@Typed(AbstractHero.class)\npublic class Batman extends AbstractHero implements Hero {}\n\n@Singleton\n@Typed(AbstractHero.class)\npublic class Superman extends AbstractHero implements Hero {}\n\npublic class JusticeLeague {\n\n  @Inject @Typed(AbstractHero.class)\n  Iterable<AbstractHero> heros;\n}",
      "language": "java"
    }
  ]
}
[/block]
### Using Qualifiers to deal with ambiguous candidates
Have more than one implementation candidates of a specific interface or superclass may become a problem, specially if these implementations may have different needs. Its possible to create a qualifier annotation handle this ambiguation, as shown at the following example.
[block:code]
{
  "codes": [
    {
      "code": "public interface Hero {}\n\n@Qualifier\n@Retention(RUNTIME)\npublic @interface @WithSuperPowers{}\n\n@Singleton\n@WithSuperPowers\npublic class Superman implements Hero {}\n\n@Qualifier\n@Retention(RUNTIME)\npublic @interface @WithLotOfMoney{}\n\n@Singleton\n@WithLotOfMoney\npublic class Batman implements Hero {}\n\npublic class JusticeLeague {\n\n  @Inject @WithLotOfMoney Hero heroWithMoney;\n  @Inject @WithSuperPowers Hero heroWithSuperPowers;\n}",
      "language": "java"
    }
  ]
}
[/block]
### The Factory Pattern
You can use the Factory Pattern to manually create an object and make them available on the *CDI Context*. The following exemple shows the usage of ```@javax.enterprise.inject.Produces``` annotation to define which method will create a specific object and make it available at the CDI.
[block:code]
{
  "codes": [
    {
      "code": "// Hero definition\npublic interface Hero {\n  String getName();\n}\n\n// Hero implementation\npublic class ManuallyCreatedHero implements Hero {\n  String name;\n  \n  public String getName(){ return name; }\n}\n\n// A service that will create Hero implementations\npublic class ManuallyCreatedHeroProvider {\n  \n  @Produces\n  // the method that will create the implementation\n  public Hero manuallyCreateHeroes(){\n    return new ManuallyCreatedHero( \"Chuck Norris\" );\n  }\n}\n\npublic class AServiceThatPrintTheNameOfHero {\n\n  @Inject Hero hero;\n  \n  public void printHeroName(){\n    System.out.println( hero.getName() );\n  }\n}",
      "language": "java",
      "name": ""
    }
  ]
}
[/block]
It may sounds like a verbose approach to create a simple object, but this approach also brings lots of benefits when you have a complex application to write. You may use this approach to create low coupled classes and easier to maintain. One common exemple of its usage is when you have pre-defined values defined on the configuration file, but you don't want it tight coupled to the ```kikaha.config.Config``` class.
[block:code]
{
  "codes": [
    {
      "code": "// Hero definition\npublic interface Hero {\n  String getName();\n}\n\n// Hero implementation\npublic class ManuallyCreatedHero implements Hero {\n  String name;\n  \n  public String getName(){ return name; }\n}\n\n// A service that will create Hero implementations\npublic class ManuallyCreatedHeroProvider {\n  \n  @Inject kikaha.config.Config config;\n  \n  @Produces\n  // the method that will create the implementation\n  public Hero manuallyCreateHeroes(){\n    return new ManuallyCreatedHero( config.getString( \"my-app.hero-name\" ) );\n  }\n}\n\npublic class AServiceThatPrintTheNameOfHero {\n\n  @Inject Hero hero;\n  \n  public void printHeroName(){\n    System.out.println( hero.getName() );\n  }\n}",
      "language": "java"
    }
  ]
}
[/block]
At this exemple, we can see that behaves exactly as in the later example and does not depends on ```kikaha.config.Config``` file, but the default implementation available at the CDI Context will always be populated with the hero name defined at the entry ```my-app.hero-name``` available at your ```application.conf``` file. In other hand, if, for some reason, you need to create it manually it is just a matter of write ```new ManuallyCreatedHeroProvider( "name here" )```.
[block:callout]
{
  "type": "warning",
  "body": "Is important to say that, unlike the Singleton ones, objects created through the Factory Pattern may have more than one copy. Every time a class needs an object that is provided through this pattern, the CDI execute the factory method in order to retrieve the expected object. This means that, if you have two services that needs to inject the same type of object - which is provided through this pattern - both will receive new copies of this object.",
  "title": "Be aware of multiple copies of the same object"
}
[/block]

[block:callout]
{
  "type": "warning",
  "title": "Objects created with Factory Pattern takes precedence over CDI created one",
  "body": "If you have a Singleton implementation of a specific type and also have a method annotated with the ```@Produces``` annotation, the CDI will always use the object created by the factory as an injectable candidate - even if the method returns ```null```."
}
[/block]