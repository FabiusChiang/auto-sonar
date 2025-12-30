package com.terrapin.autosonar.controller;

import com.terrapin.autosonar.model.Message;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.client.TestRestTemplate;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class ApiControllerTest {

    @LocalServerPort
    private int port;

    @Autowired
    private TestRestTemplate restTemplate;

    @Test
    void testHealthEndpoint() {
        String url = "http://localhost:" + port + "/api/health";
        ResponseEntity<Message> response = restTemplate.getForEntity(url, Message.class);
        
        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertEquals("Service is healthy", response.getBody().getContent());
        assertEquals(200, response.getBody().getStatusCode());
    }

    @Test
    void testGreetEndpoint() {
        String name = "World";
        String url = "http://localhost:" + port + "/api/greet/" + name;
        ResponseEntity<Message> response = restTemplate.getForEntity(url, Message.class);
        
        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertTrue(response.getBody().getContent().contains(name));
    }

    @Test
    void testEchoEndpoint() {
        String url = "http://localhost:" + port + "/api/echo";
        Message request = new Message("Test message", 200);
        ResponseEntity<Message> response = restTemplate.postForEntity(url, request, Message.class);
        
        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertTrue(response.getBody().getContent().contains("Echo:"));
    }
}

