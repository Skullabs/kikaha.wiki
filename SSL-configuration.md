In order to configure a SSL certificated server for you application, just point your JKS certificate at the ```server.ssl.keystore``` parameter of your [kikaha's configuration file](https://github.com/Skullabs/kikaha/wiki/Configuring-the-server) as shown bellow:

```
server {

	host: "0.0.0.0"
	port: 443

	ssl: {
		keystore: "conf/your.domain.com.jks"
		password: "y0ur9a55w0r6"
	}
}
```

Note that, as a micro container, Kikaha does not support listening to multiple TCP ports. You should manually set the ```server.port``` value to the expected HTTPS you want users access your application. By default, browsers expects HTTPS communication under the port 443, as defined by [HTTP over TLS](http://tools.ietf.org/html/rfc2818#section-2.3) spec.