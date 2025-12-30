package com.terrapin.autosonar.model;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class MessageTest {

    @Test
    void testMessageCreation() {
        Message message = new Message("Test", 200);
        assertEquals("Test", message.getContent());
        assertEquals(200, message.getStatusCode());
    }

    @Test
    void testMessageSetters() {
        Message message = new Message();
        message.setContent("New content");
        message.setStatusCode(404);
        
        assertEquals("New content", message.getContent());
        assertEquals(404, message.getStatusCode());
    }
}

