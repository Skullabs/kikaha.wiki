In order to configure a SSL certificated server for you application, just point your JKS certificate at the kikaha's configuration file as shown bellow:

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

Note that Kikaha does not support listening to multiple TCP ports. You should set the ```server.port``` value to the expected HTTPS you want users access your application. The default HTTPS port is 443.