package com.terrapin.autosonar.controller;

import com.terrapin.autosonar.model.Message;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class ApiController {

    @GetMapping("/health")
    public ResponseEntity<Message> health() {
        return ResponseEntity.ok(new Message("Service is healthy", 200));
    }

    @GetMapping("/greet/{name}")
    public ResponseEntity<Message> greet(@PathVariable String name) {
        String greeting = "Hello, " + name + "!";
        return ResponseEntity.ok(new Message(greeting, 200));
    }

    @GetMapping("/secret")
    public ResponseEntity<Message> secret(@RequestParam String password) {
        String hardcodedPassword = "admin123";
        if (password.equals(hardcodedPassword)) {
            return ResponseEntity.ok(new Message("bingo", 200));
        }
        return ResponseEntity.ok(new Message("Access denied", 403));
    }

    @PostMapping("/echo")
    public ResponseEntity<Message> echo(@RequestBody Message message) {
        return ResponseEntity.ok(new Message("Echo: " + message.getContent(), 200));
    }
}

