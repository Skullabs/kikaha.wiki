---
title: "HTTP and HTTPS"
excerpt: ""
---
Kikaha comes with a few modules out-of-box, two of them are HTTP and HTTPS modules. Both enable developers to listen, respectively, HTTP and HTTPS requests. Bellow is described how to enable and configure these modules.
[block:api-header]
{
  "type": "basic",
  "title": "Listening to HTTP requests"
}
[/block]
The HTTP module comes enabled by default. Developers could configure through the ```application.yml``` file as shown bellow.
[block:code]
{
  "codes": [
    {
      "code": "server:\n  http:\n    enabled: true\n    host: \"0.0.0.0\"\n    port: 9000",
      "language": "yaml",
      "name": "application.yml"
    }
  ]
}
[/block]
All HTTP properties is placed at the ```server.http``` and has the following attributes:
* **enabled**: defines when the HTTP module is enabled. (default: **true**)
* **host**: defines which address the HTTP socket should be bound to. (default: **0.0.0.0**)
* **port**: defines which port the HTTP socket should listen to connections  (default: **9000**)
[block:api-header]
{
  "type": "basic",
  "title": "Enabling HTTPS"
}
[/block]
The HTTPS module comes disabled by default. To configure a HTTPS you can enable it in a similar approach as shown above at the HTTP module. Bellow is the default HTTPS module configuration.
[block:code]
{
  "codes": [
    {
      "code": "server:\n\n  https:\n    enabled: false\n    host: '0.0.0.0'\n    port: 9001\n\n    keystore: \"server.keystore\"\n    keystore-security-provider: \"JKS\"\n    truststore: \"server.truststore\"\n    cert-security-provider: \"TLS\"\n    password: \"password\"\n\n    redirect-to-http: true",
      "language": "yaml",
      "name": "application.conf"
    }
  ]
}
[/block]
All HTTPS properties is placed at the ```server.https``` and has the following attributes:
* **enabled**: defines when the HTTPS module is enabled. (default: **false**)
* **host**: defines which address the HTTPS socket should be bound to. (default: **0.0.0.0**)
* **port**: defines which port the HTTPS socket should listen to connections  (default: **9001**)
* **keystore**: defines the signed certificate stored in a _Java keystore_ format
* **keystore-security-provider**: the keystore security provider. (default: JKS)
* **truststore**: the truststore certificate. (optional)
* **cert-security-provider**: the truststore certificate provider. (default: TLS)
* **password**: the certificate password
* **redirect-to-http**: if set to ```true``` will make all requests made to HTTP being redirected to the HTTPS port.