package com.example.httpclient.config;

import java.time.Duration;

import org.apache.hc.client5.http.impl.classic.CloseableHttpClient;
import org.apache.hc.client5.http.impl.classic.HttpClients;
import org.apache.hc.client5.http.impl.io.PoolingHttpClientConnectionManagerBuilder;
import org.apache.hc.client5.http.io.HttpClientConnectionManager;
import org.springframework.boot.http.client.ClientHttpRequestFactoryBuilder;
import org.springframework.boot.http.client.ClientHttpRequestFactorySettings;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.HttpComponentsClientHttpRequestFactory;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.http.client.JettyClientHttpRequestFactory;
import org.springframework.http.client.ReactorClientHttpRequestFactory;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

import io.netty.channel.ChannelOption;

@Configuration
public class RestClientConfig {

    @Bean("restClientWithJdkHttpClient")
    public RestClient restClientWithJdkHttpClient() {
        return RestClient.builder()
                .requestFactory(new JdkClientHttpRequestFactory())
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("restClientWithSimpleHttpClient")
    public RestClient restClientWithSimpleHttpClient() {
        return RestClient.builder()
                .requestFactory(new SimpleClientHttpRequestFactory())
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("restClientWithApacheHttpClient5")
    public RestClient restClientWithApacheHttpClient5() {

        ClientHttpRequestFactorySettings factorySettings = ClientHttpRequestFactorySettings.defaults()
                .withConnectTimeout(Duration.ofMillis(2))
                .withReadTimeout(Duration.ofMillis(5));

        HttpClientConnectionManager connectionManager =
                PoolingHttpClientConnectionManagerBuilder.create()
                        .setMaxConnTotal(100)
                        .setMaxConnPerRoute(20)
                        .build();

        CloseableHttpClient httpClient =
                HttpClients.custom().setConnectionManager(connectionManager).build();
/*
import org.springframework.http.client.ClientHttpRequestFactory;
import org.springframework.http.client.HttpComponentsClientHttpRequestFactory;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.http.client.JettyClientHttpRequestFactory;
import org.springframework.http.client.ReactorClientHttpRequestFactory;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
*/
        return RestClient.builder()
                .requestFactory(new HttpComponentsClientHttpRequestFactory(httpClient))
                .requestFactory(ClientHttpRequestFactoryBuilder.httpComponents().build(factorySettings))
                .requestFactory(ClientHttpRequestFactoryBuilder.detect().build(factorySettings))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("restClientWithJettyHttpClient")
    public RestClient restClientWithJettyHttpClient() throws Exception {
        org.eclipse.jetty.client.HttpClient jettyHttpClient =
                new org.eclipse.jetty.client.HttpClient();
        jettyHttpClient.setConnectTimeout(10000);
        jettyHttpClient.start();

        return RestClient.builder()
                .requestFactory(new JettyClientHttpRequestFactory(jettyHttpClient))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("restClientWithNettyHttpClient")
    public RestClient restClientWithNettyHttpClient() {
        reactor.netty.http.client.HttpClient reactorHttpClient =
                reactor.netty.http.client.HttpClient.create()
                        .responseTimeout(Duration.ofSeconds(30))
                        .option(ChannelOption.CONNECT_TIMEOUT_MILLIS, 10000);

        return RestClient.builder()
                .requestFactory(new ReactorClientHttpRequestFactory(reactorHttpClient))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }
}
