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
## Default configuration parameters
The bellow configuration file describes all the reference parameters Kikaha brings out-of-box. You can override as you need.
```
server {

	# connection bind configuration
	host: "0.0.0.0"
	port: 9000
	welcome-file: "index.html"

	routes {
		default-rewrite-rule: {
			virtual-host: "{virtualHost}"
			path: "/{path}"
		}
		rewrite: []
		reverse = [ ]
	}
	
	ssl: {
		keystore: ""
		truststore: ""
		password: ""
		cert-security-provider: "TLS"
		keystore-security-provider: "JKS"
	}

	# static resources configuration
	resources-path: "webapp"

	# authentication configuration
	auth: {

		fixed-auth: {
			username: "admin"
			password: "admin"
			role: "admin"
		}

		form-auth: {
			name: "DefaultFormAuth"
			login-page: "/auth/"
			error-page: "/auth/error/"
			post-location: "j_security_check"
			permition-denied-page: ""
		}

		identity-managers.default = kikaha.core.auth.FixedUserAndPasswordIdentityManager

		security-context-factories {
			default: kikaha.core.auth.DefaultSecurityContextFactory
			distributed: kikaha.hazelcast.HazelcastSecurityContextFactory
		}

		notification-receivers {}

		mechanisms {
			basic = kikaha.core.auth.DefaultBasicAuthenticationMechanism
			form = kikaha.core.auth.DefaultFormAuthenticationMechanism
		}

		default-rule: {
			pattern: "/*"
			identity-manager: "default"
			notification-receiver: "default"
			security-context-factory: "default"
			mechanisms: [ "basic" ]
			expected-roles: [ "minimum-access-role" ]
			exclude-patterns: []
		}

		# active authentication rules.
		# any valid rule will inherit data from default-rule defined before.
		rules: [
			# define authentication rules should have at least a pattern definition.
			# {
			#    pattern: "/*"
			#    identity-manager: "default"
			#    notification-receiver: "default"
			#    security-context-factory: "default"
			#    mechanisms: [ "default" ]
			#    expected-roles: [ "minimum-access-role" ]
			# }
		]
	}

	hazelcast: {
	
		# defines the group identification this hazelcast instance will use as identification.
		# when running in "client" mode, this identification will be used as credentials to connect
		# into a remote cluster node. when running in "cluster-node" mode, it will be as credentials
		# used to grant access to a client connection.
		group: {
			name: "dev"
			password: ""
		}
	
		# it will be responsible for:
		#  - automatically creates a session identification cookie on requests if not present
		#  - will ensure that the session is distributed on every cluster node
		#  - the session attached is defined by kikaha.hazelcast.Session class
		session-management {
		
			# enable/disable the session management
			enabled: true
			
			# expiration time of a session, defined in seconds
			# tip: the use of low number improve security,
			#   avoiding session id fixation. In other hand, it
			#   will expire the session too soon, forcing the user
			#   to redo the authentication. Default value: 24h
			time-to-live: 86400
		}

		# defines how hazelcast will be configured on this node
		# available options:
		#  - "client" : hazelcast will connect to a cluster as client
		#  - "cluster-node" : hazelcast will be a cluster node, locally storing data in memory
		mode: "cluster-node"
		
		# the configuration needed by hazelcast when it is consuming a cluster
		# as a client. the bellow informations are needed by hazelcast ClientConfig class
		client {
			addresses: []
		}

		data {
			maps: []
		}

		data-defaults {
			map {
				name: "default"
				in-memory-format: "BINARY"
				backup-count:0
				async-backup-count: 1
				read-backup-data: true
				time-to-live-seconds: 0
				max-idle-seconds: 0
				eviction-policy: "LRU"
				max-size {
					policy:"PER_NODE"
					value: 5000
				}
				eviction-percentage: 25
				near-cache {
					invalidate-on-change: true
					cache-local-entries: false
				}
				map-store {
					class-name: "com.hazelcast.examples.MapStore"
					enabled: "true"
					write-delay-seconds: 60
				}
				indexes: [
				#	{ ordered: true, attribute:"id" },
				#	{ ordered: false, attribute:"name" }
				]
				entry-listeners: [
				#{
				#	include-value: true
				#	local: false
				#	class-name: "com.hazelcast.examples.EntryListener"
				#}
				]
			}
		}
	}

}

hazelcast.config: conf/hazelcast.xml
```