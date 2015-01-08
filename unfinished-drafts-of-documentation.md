## Which extensions are available on current version

### Core
Automations on Undertow bootstrap routines to make easier to embed it on your application. It:
- Automate routing registering, avoiding manual ( and repetitive ) definitions of HttpHandle routes
- Provide deployment hooks to make developers able to be notified when Undertow is starting or shutting down
- Provide a request hook mechanism that, similarly to Servlet Filters, allow developers to intercept and change a the HttpServerExchange

See this module [documentation](https://github.com/Skullabs/kikaha/tree/master/kikaha-core/README.md) for more information.

### uRouting ( micro Routing )
Provide an easy to use routing API ( JAXRS like ). It provides:
- Annotation driven routing API
- A routing API optimized in compile time, by having no reflections for routing it makes undertow a lightweight execution environment
- Extensible (un)serialization mechanism ( to convert data (in)to JSON, XML, etc )
- Orthogonal exception handler
- and many more...

See this module [documentation](https://github.com/Skullabs/kikaha/tree/master/kikaha-urouting/README.md) for more information.

### Hazelcast integration
Provide tight integration with the leading in-memory data-grid implementation ( [Hazelcast](http://hazelcast.org/) ). This module provides:
- Easy-to-use Hazelcast Instance configuration ( as a Cluster Node )
- Easy-to-use Hazelcast Instance configuration ( as a Client for Cluster Nodes )
- Full integrated with all _distributed data structures_ provided by Hazelcast
- Easier configuration environment with easy fallback to XML Based Configuration
- Easier configuration environment with easy programmatic configuration ( for ClientConfig and Config )
- and many more...

See this module [documentation](https://github.com/Skullabs/kikaha/tree/master/kikaha-hazelcast/README.md) for more information.

## Useful resources to getting started
``` TODO ```

## Useful troubleshooting resources
``` TODO ```


