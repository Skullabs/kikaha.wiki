Kikaha has a very tiny and non-intrusive Security API written over Undertow's Security API. Basically it has a few components that together allow you to protect your resources. Let's checkout the main components you'll usually need to deal with:

- *Authentication Rules*: will define how your web resources will be protected against unauthorized access.
- *Authentication Mechanisms*: defines how to extract credentials from the request when trying to authenticate.
- *Identity Manager*: defines how to check if found credentials are valid.
- *Session Store*: defines how to sessions are managed on the server.
- *Password Encoder*: defines how passwords are stored and matched.

## Authentication Rules
In order to protect you resources from unauthorized access, you should include an entry in ```server.auth.rules``` array on your configuration file. It will behaves like [ACL](http://en.wikipedia.org/wiki/Access_control_list) where the first rule that matches the request will be applied. If no rule was matched, then the route will be executed as non-authenticated resource. Bellow we defined a rule the require authentication for any request made at "/protected/" resource and its sub-locations.
```yml
server:
  auth:
    rules:
      - pattern: "/protected/*"
        identity-manager: [ "default"]
        auth-mechanisms: ["basic"]
```
As you can note, there was a few attributes we defined on this sample rule. Let's checkout what are the available attributes:
* pattern: the unique mandatory attribute, it defines which resources will require authentication
* identity-manager: defines which Identity Manager's alias will be used to match the sent credentials.
* mechanisms: defines which Authentication Mechanism's alias will used to extract credentials.
* expected-roles: which roles should the Identity Manager retrieves to authorize the access to resources protected by this rule.
* authentication-required: defines if the routes which matches the _pattern_ previously defined would be accessible without being authenticated. By default, this is set to true.
* exclude-patterns: is an array of patters that should ignored during the authorization/authentication process.

## Authentication Mechanisms
Authentication mechanisms is responsible for extract credentials from HTTP requests. Usually they does not check if the credentials are valid, but delegates the validation to the IdentityManager defined on the matched Authentication Rule. Out-of-box only a few Authentication Mechanisms are provided. They are very common and allow developers to get started very quickly. Bellow they are listed and identified by its own `alias`:
 - *basic*: The implementation of Http's Basic Authentication.
 - *form*: The Form-based authentication. It will enforce security by requiring user to provide their credentials through a HTML form.
 - *json*: Will receive the credentials through a HTTP POST of a JSON object. This mechanism requires [kikaha-jackson](https://github.com/Skullabs/kikaha/tree/master/kikaha-modules/kikaha-jackson) module.

Now lets talk about its _alias_. All Authentication Mechanism should be defined on the configuration entry `server.auth.authentication-mechanisms` on a `alias: class.Name` form (see sample the configuration file bellow). The alias, as we discussed before, are used on the Authentication Rules and avoids you to repeat the Authentication Mechanism's Class Canonical Name every time you need to use it to protect a specific resource.

Here are a sample code with the default Authentication Mechanisms that comes out-of-box with Kikaha:
```yml
server:
  auth:
    auth-mechanisms:

      # available on kikaha-core's module
      basic: kikaha.core.modules.security.BasicAuthenticationMechanism
      form: kikaha.core.modules.security.FormAuthenticationMechanism

      # available on kikaha-jackson's module
      json: kikaha.urouting.serializers.jackson.JSONAuthenticationMechanism
```

If none of the above described mechanisms fits your needs you can easily create your own by implementing the interface ```kikaha.core.modules.security.AuthenticationMechanism``` and defining an alias for it. Please, keep in mind that cood Authentication Mechanisms usually delegates the Credential Validation to a proper IdentityManager.

## Identity Managers
Identity Managers are responsible for ensure credentials are valid. Also, is its responsibility retrieve the `Account` and its `Roles` from the place you've stored your data. Out-of-box there a few Identity Managers available:
 - "fixed": Uses a fixed username and password, defined on the configuration file, as the only valid credential
 - "db-auth": Uses a Database connection to validate credentials.

Both Identity Managers are discussed in details right below. A more sophisticated Identity Manager could be developed by implementing the ```kikaha.core.modules.security.IdentityManager``` interface. You may also consider to extend ```kikaha.core.modules.security.AbstractPasswordBasedIdentityManager``` class, which simplifies the process a little bit.

### The fixed Identity Manager
This is fastest way to get started an application which requires a username and a password as authentication. To configure your required credentials you can set the expected *username*, *password* and *role* defining entries at ```server.auth.fixed-auth``` of your configuration file.
```yml
server:
  auth:
    fixed-auth:
      username: "admin"
      password: "pass"
      role: "admin"
```
### The Database Identity Manager
This is a convenient and efficient way to retrieve accounts from a database. Basically, once you include the `kikaha-db` module to your project, you can define a couple of queries to:
- retrieve the username and password
- retrieve the roles.

```yml
server:
  datasources:
    default:
      driver-class-name: "org.apache.derby.jdbc.EmbeddedDriver"
      jdbc-url: "jdbc:derby:output/testDB;create=true"
      username: "sa"
      password: "sa"

  auth:
    db-auth:
      datasource: "unit-test"
      select-user-password: "SELECT password FROM users WHERE username = ?"
      select-user-roles: "SELECT role_name FROM user_roles WHERE username = ?"
```
### Custom Identity Manager
The code bellow illustrates how to create your own Identity Manager with fixed username and password. Developers are encouraged to follow this pattern to provide their own Identity Manager.

```java
package sample;
import kikaha.core.modules.security.*;

public class CustomIdentityManager extends AbstractPasswordBasedIdentityManager {

    final String username = "admin";
    final String password = "password";
    final String defaultRole = "admin";

    @Override
    public Account retrieveAccountFor( String id, String password ) {
        if ( this.username.equals( id ) && this.password.equals( password ) )
            return new FixedUsernameAndRolesAccount( username, defaultRole );
        return null;
    }
}
```
Don't forget to register an alias to your custom Identity Manager.
```yml
server:
  auth:
    identity-manager:
      custom: sample.CustomIdentityManager
```
## Session ID Manager
Session ID Managers are responsible for extract the Session ID from your request. By default, a cookie named JSESSION_ID will be used to identify which session the current request is related to. If by any reason you need to change this behavior, you can create your own Session ID Manager by implementing the `kikaha.core.modules.security.SessionIdManager` interface and registering it on your configuration file, as show below.
```yml
server:
  auth:
    session-id-manager: sample.SessionIdManager
```
## Session Store
Once the Session ID Manager was able to retrieve the Session ID from your request, the Session Store will use this ID to retrieve `Session` objects. On the most common scenarios, session objects are stored in-memory, or on a cache-designed database like Redis or Memcached. Out-of-box, there is a few SessionStore implementations you can use:
- kikaha.core.modules.security.StatelessSessionStore - specially designed to not store any object in memory. This is the default SessionStore implementation, specially because Kikaha is designed to micro-services, which often does not require objects to be stored.
- kikaha.hazelcast.HazelcastSessionStore - this was designed to store sessions in-memory on a distributed fashion as detailed on [this post](https://blog.kikaha.io/session-clustering-strategies-b41622da08a6).

If none of them fit your needs, please feel free to create your own by implementing the ```kikaha.core.module.security.SessionStore``` interface. You can register a Session Store by defining it on your configuration file as show below:
```yml
server:
  auth:
    session-store: kikaha.hazelcast.HazelcastSessionStore
```
## Password Encoders
In order to keep your secrets safety stored, you can use a Password Encoder to helps you to cryptography passwords. By default, Kikaha will keep the password untouched, but you can also use BCrypt.
```
server:
  auth:
    password-encoder: kikaha.bcrypt.BCryptPasswordEncoder
```
