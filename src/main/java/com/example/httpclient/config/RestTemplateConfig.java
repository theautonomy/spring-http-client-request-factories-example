package com.example.httpclient.config;

import java.time.Duration;

import org.apache.hc.client5.http.impl.classic.CloseableHttpClient;
import org.apache.hc.client5.http.impl.classic.HttpClients;
import org.apache.hc.client5.http.impl.io.PoolingHttpClientConnectionManagerBuilder;
import org.apache.hc.client5.http.io.HttpClientConnectionManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.HttpComponentsClientHttpRequestFactory;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.http.client.JettyClientHttpRequestFactory;
import org.springframework.http.client.ReactorClientHttpRequestFactory;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.client.RestTemplate;

import io.netty.channel.ChannelOption;

@Configuration
public class RestTemplateConfig {

    @Bean("restTemplateWithJdkHttpClient")
    public RestTemplate restTemplateWithJdkHttpClient() {
        return new RestTemplate(new JdkClientHttpRequestFactory());
    }

    @Bean("restTemplateWithSimpleHttpClient")
    public RestTemplate restTemplateWithSimpleHttpClient() {
        return new RestTemplate(new SimpleClientHttpRequestFactory());
    }

    @Bean("restTemplateWithApacheHttpClient5")
    public RestTemplate restTemplateWithApacheHttpClient5() {
        HttpClientConnectionManager connectionManager =
                PoolingHttpClientConnectionManagerBuilder.create()
                        .setMaxConnTotal(100)
                        .setMaxConnPerRoute(20)
                        .build();

        CloseableHttpClient httpClient =
                HttpClients.custom().setConnectionManager(connectionManager).build();

        return new RestTemplate(new HttpComponentsClientHttpRequestFactory(httpClient));
    }

    @Bean("restTemplateWithJettyHttpClient")
    public RestTemplate restTemplateWithJettyHttpClient() throws Exception {
        org.eclipse.jetty.client.HttpClient jettyHttpClient =
                new org.eclipse.jetty.client.HttpClient();
        jettyHttpClient.setConnectTimeout(10000);
        jettyHttpClient.start();

        return new RestTemplate(new JettyClientHttpRequestFactory(jettyHttpClient));
    }

    @Bean("restTemplateWithNettyHttpClient")
    public RestTemplate restTemplateWithNettyHttpClient() {
        reactor.netty.http.client.HttpClient reactorHttpClient =
                reactor.netty.http.client.HttpClient.create()
                        .responseTimeout(Duration.ofSeconds(30))
                        .option(ChannelOption.CONNECT_TIMEOUT_MILLIS, 10000);

        return new RestTemplate(new ReactorClientHttpRequestFactory(reactorHttpClient));
    }
}
