---
title: "Configuring the server"
excerpt: ""
---
You can start using Kikaha without defining any configuration, since sensible default values are provided. Later on you might need to amend the settings to change the default behavior or adapt for specific runtime environments. Typical examples of settings that you might amend:
* Change listening port and address
* Defining authentication rules
* Configuring rewrite routes
* Configuring reverse proxy routes

Kikaha's configuration system was quite inspired on the Typesafe Config library. In fact, it served as the main configuration abstraction for Kikaha since its first version. Despite is was a very reliable and well tested library it also had a very verbose internal API, which made the code that relied on it hard to maintain. The new configuration abstraction is YML-based, but kept the best features from Config library, merging configuration files between modules.

## Where configuration is read from?
Every Kikaha module has a ```META-INF/defaults.yml``` file. These files should contain all required configuration a module should had. During the server bootstrap all ```defaults.yml``` files found at the classpath are read and merged with all ```conf/application.conf``` files. This allow developers to write their custom ```conf/application.yml``` and place it on your project to change the server's default parameters.

If you are testing your source code, and need special configuration parameters in order to setup your test environment, you can create a file called ```conf/application-test.yml```. Any parameter set there will override those set at your ```conf/application.yml```.

## Creating a configuration file for your project
Any file placed at the ```resources``` folder will be available at the classpath of your application. You can create the ```conf/application.yml``` at that folder and overwrite any server parameter you need to get your application up and running.

Once it is a simple YML file, you can also put any extra parameter you want on it. The bellow sample code shows you how to consume a configuration entry from your ```conf/application.yml``` file.
[block:code]
{
  "codes": [
    {
      "code": "package sample;\n\nimport javax.inject.*;\nimport kikaha.config.Config;\n\n@Singleton\nclass ASingletonServiceThatCanReadTheConfiguration {\n\n  @Inject\n  Config config;\n\n  public String getIntegrationUsername(){\n    return config.getString( \"my-conf.integration.username\" );\n  }\n}",
      "language": "java",
      "name": "ASingletonServiceThatCanReadTheConfiguration.java"
    }
  ]
}
[/block]
## Default configuration parameters
The bellow configuration file describes all the parameters Kikaha brings out-of-box. You can override it for any propose you need by creating your our ```conf/application.yml``` file and defining some configuration entries.
[block:code]
{
  "codes": [
    {
      "code": "# Default server configuration\nserver:\n\n  # Websocket configuration\n  websocket:\n\t\t# The default Content serializer for websocket responses\n    default-serializer: \"text/plain\"\n\t\t# The default Content unserializer for websocket requests\n    default-unserializer: \"text/plain\"\n    # Defines the max number of threads to handle incomming websocket requests\n\t\t# If set to a number lower than 1, it will create a dynamic thread pool \n\t\t# to handler requests.\n    worker-threads: -1\n\n  # HTTP listener configurations\n  http:\n    host: '0.0.0.0'\n    port: 9000\n    enabled: true\n\n  # HTTPS listener configurations\n  https:\n    host: '0.0.0.0'\n    port: 9001\n\n    keystore: \"server.keystore\"\n    truststore: \"server.truststore\"\n    cert-security-provider: \"TLS\"\n    keystore-security-provider: \"JKS\"\n    password: \"password\"\n    enabled: false\n\n    redirect-to-http: true\n\n  # Undertow internals\n  undertow:\n    io-threads: -1\n    worker-threads: -1\n    buffer-size: 1024\n\n    server-options:\n      ENABLE_STATISTICS: false\n      RECORD_REQUEST_START_TIME: false\n\n    socket-options:\n      BACKLOG: 20000\n\n  # Static asset routing\n  static:\n    enabled: false\n\n  # Smart routes\n  smart-routes:\n\t\t# Rewrite routes\n    rewrite:\n\t\t# Reverse proxy routes\n    reverse:\n\t\t# Request filtering\n    filter:\n\t\t# CORS support\n    cors:\n      enabled: false\n      always-allow-origin: false\n      always-allow-credentials: false\n      allowed-methods:\n      allowed-hosts:\n\n  # Authentication/Authorization\n  auth:\n\n\t\t# Configuration for fixed-user-and-pass Identity Manager\n    fixed-auth:\n      username: \"admin\"\n      password: \"admin\"\n      role: \"admin\"\n\n\t\t# Configuration for Form-based AuthMechanism\n    form-auth:\n      login-page: \"/auth/\"\n      error-page: \"/auth/error/\"\n      permission-denied-page: \"\"\n\n\t\t# SecurityContext factory\n    security-context-factory: kikaha.core.modules.security.DefaultSecurityContextFactory\n\n\t\t# Available IdentityManagers\n    identity-managers:\n      default: kikaha.core.modules.security.FixedUserAndPasswordIdentityManager\n\n\t\t# Available AuthMechanisms\n    auth-mechanisms:\n      basic: kikaha.core.modules.security.BasicAuthenticationMechanism\n      form: kikaha.core.modules.security.FormAuthenticationMechanism\n\n\t\t# Auth rules (empty by default)\n    rules:\n\n  # Configuration for Mustache templates\n  mustache:\n    cache-templates: false\n\n\t# Configurations for micro-Routing API\n  urouting:\n      default-encoding: \"UTF-8\"\n      default-content-type: \"text/plain\"\n      exception-handler: kikaha.urouting.UnhandledExceptionHandler\n\n\t# Hazelcast configuration\n\thazelcast:\n    config: \"conf/hazelcast.xml\"\n\n\t# JavaMail configuration\n  mail:\n    host: \"localhost\"\n    port: 25\n    username: \"username\"\n    password: \"password\"\n    default-sender: \"contact@example.com\"\n    use-tls: true\n    use-auth: true\n    protocol: \"smtps\"\n",
      "language": "json",
      "name": "application.yml"
    }
  ]
}
[/block]