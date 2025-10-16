# Spring RestClient and WebClient underlying client HTTP library

## This example demonstrate how to use the following client HTTP libraries for RestClient, WebClient, and RestTemplate

* JdkClientHttpRequestFactory for Java’s HttpClient
* HttpComponentsClientHttpRequestFactory for use with Apache HTTP Components HttpClient
* JettyClientHttpRequestFactory for Jetty’s HttpClient
* ReactorNettyClientRequestFactory for Reactor Netty’s HttpClient
* SimpleClientHttpRequestFactory as a simple default

See more information from
* https://docs.spring.io/spring-framework/reference/integration/rest-clients.html#rest-request-factories
* https://docs.spring.io/spring-framework/reference/web/webflux-webclient.html

| Client Type | JDK | Simple | Apache HttpComponent | Jetty | Netty |
|-------------|---------|--------|---------|--------|--------|
| **RestTemplate** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **WebClient** (Reactive) | ✅ |  | ✅ | ✅ | ✅ |
| **RestClient** (Spring 6.1+) | ✅ | ✅ | ✅ | ✅ | ✅ |
