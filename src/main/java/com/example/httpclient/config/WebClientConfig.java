package com.example.httpclient.config;

import java.time.Duration;

import org.apache.hc.client5.http.impl.async.CloseableHttpAsyncClient;
import org.apache.hc.client5.http.impl.async.HttpAsyncClients;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.client.reactive.HttpComponentsClientHttpConnector;
import org.springframework.http.client.reactive.JdkClientHttpConnector;
import org.springframework.http.client.reactive.JettyClientHttpConnector;
import org.springframework.http.client.reactive.ReactorClientHttpConnector;
import org.springframework.web.reactive.function.client.WebClient;

import io.netty.channel.ChannelOption;

@Configuration
public class WebClientConfig {

    @Bean("webClientWithNetty")
    public WebClient webClientWithNetty() {
        reactor.netty.http.client.HttpClient reactorHttpClient =
                reactor.netty.http.client.HttpClient.create()
                        .responseTimeout(Duration.ofSeconds(30))
                        .option(ChannelOption.CONNECT_TIMEOUT_MILLIS, 10000);

        return WebClient.builder()
                .clientConnector(new ReactorClientHttpConnector(reactorHttpClient))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("webClientWithJetty")
    public WebClient webClientWithJetty() throws Exception {
        org.eclipse.jetty.client.HttpClient jettyHttpClient =
                new org.eclipse.jetty.client.HttpClient();
        jettyHttpClient.start();

        return WebClient.builder()
                .clientConnector(new JettyClientHttpConnector(jettyHttpClient))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("webClientWithJdkHttpClient")
    public WebClient webClientWithJdkHttpClient() {
        java.net.http.HttpClient httpClient =
                java.net.http.HttpClient.newBuilder()
                        .connectTimeout(
                                Duration.ofSeconds(10)) // Sets a 10-second connection timeout
                        .build();

        return WebClient.builder()
                .clientConnector(new JdkClientHttpConnector(httpClient))
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }

    @Bean("webClientWithApacheHttpClient")
    public WebClient webClientWithApacheHttpClient() {
        CloseableHttpAsyncClient apacheHttpClient = HttpAsyncClients.createDefault();

        HttpComponentsClientHttpConnector connector =
                new HttpComponentsClientHttpConnector(apacheHttpClient);

        /*
        HttpAsyncClientBuilder clientBuilder = HttpAsyncClients.custom();
        clientBuilder.setDefaultRequestConfig(...);
        CloseableHttpAsyncClient client = clientBuilder.build();
        ClientHttpConnector connector = new HttpComponentsClientHttpConnector(client);

        WebClient webClient = WebClient.builder().clientConnector(connector).build();
        */

        return WebClient.builder()
                .clientConnector(connector)
                .baseUrl("https://jsonplaceholder.typicode.com")
                .build();
    }
}
