---
title: "Logging Configuration"
excerpt: ""
---
Kikaha is out-of-box configured to use SLF4J as its main log implementation. It means that, you can use any logging service that is compatible with SLF4J as you logging implementation.

## Using the SLF4j
Bellow a sample code using the core API.
[block:code]
{
  "codes": [
    {
      "code": "import org.slf4j.Logger;\nimport org.slf4j.LoggerFactory;\n\n// http://www.slf4j.org/manual.html\npublic class HelloWorld {\n  public static void main(String[] args) {\n    Logger logger = LoggerFactory.getLogger(HelloWorld.class);\n    logger.info(\"Hello World\");\n  }\n}",
      "language": "java",
      "name": "HelloWorld.java"
    }
  ]
}
[/block]
If you are a Lombok user, you will have a more clean HelloWorld code.
[block:code]
{
  "codes": [
    {
      "code": "import org.slf4j.Logger;\nimport lombok.extern.slf4j.Slf4j;\n\n@Slf4j\npublic class HelloWorld {\n  public static void main(String[] args) {\n    log.info(\"Hello World\");\n  }\n}",
      "language": "java",
      "name": "HelloWorld.java"
    }
  ]
}
[/block]
## Configuring a log appender
On the first run of your HelloWorld sample you will face the following warning message.
```console
SLF4J: Failed to load class "org.slf4j.impl.StaticLoggerBinder".
SLF4J: Defaulting to no-operation (NOP) logger implementation
SLF4J: See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.
```
This is a simple message printed from SLF4j warning you that only its api (```slf4j-api```) was present in the classpath. If you have followed the **[Getting Started guide](doc:getting-started)** and included the ```kikaha-project``` module on your maven project (as parent or at dependencyManagement), just include one the following on your ```dependencies```.
[block:code]
{
  "codes": [
    {
      "code": "<!-- Simple Logging -->\n<dependency>\n  <groupId>org.slf4j</groupId>\n  <artifactId>slf4j-simple</artifactId>\n  <version>${version.slf4j}</version>\n</dependency>\n<!-- Log4J -->\n<dependency>\n  <groupId>org.slf4j</groupId>\n  <artifactId>slf4j-log4j12</artifactId>\n  <version>${version.slf4j}</version>\n</dependency>\n<!-- Logback -->\n<dependency>\n  <groupId>ch.qos.logback</groupId>\n  <artifactId>logback-classic</artifactId>\n  <version>${version.logback}</version>\n</dependency>",
      "language": "xml",
      "name": "pom.xml"
    }
  ]
}
[/block]
For more logging options or details please consult the **[SLF4j manual](http://www.slf4j.org/manual.html)**.