You can start using Kikaha without defining any configuration, since sensible default values are provided. Later on you might need to amend the settings to change the default behavior or adapt for specific runtime environments. Typical examples of settings that you might amend:
* Change listening port and address
* Defining authentication rules
* Configuring rewrite routes
* Configuring reverse proxy routes

The configuration system adopted to configure Kikaha is based on [Typesafe's Config](https://github.com/typesafehub/config) library. It is a very lightweight library, which provides a very pliable way to define software properties. By default, Config merges configuration files, which makes easy to provide separated and incremental configurations.

## Where configuration is read from
Every Kikaha module has a ```META-INF/reference.conf``` file. During the server bootstrap all reference files found at the classpath are read. Also, ```conf/application.conf``` files are read from classpath and merged back with the reference files. This make possible to have a custom ```conf/application.conf``` placed on your project to change the server default parameters.

## Creating your own project's configuration
If you plan to have a modular application, you can create a reference file for every module you need to configure. This reference file will contain the default values. Once your [project is packaged](https://github.com/Skullabs/kikaha/wiki/Create-new-application#packaging-and-installing-your-application) you can override any configuration parameter creating a ```application.conf``` at the ```conf``` directory.

The bellow sample code shows you how to consume Kikaha configuration and also how you can retrieve data from the _Typesafe's Configuration_ file.
```java
@Singleton
class MyConfigurationService {

  @Provided
  Configuration kikahaConfiguration;

  public String getIntegrationUsername(){
    Config configurationFile = kikahaConfiguration.config();
    return configurationFile.getString( "my-conf.integration.username" );
  }
}
```
