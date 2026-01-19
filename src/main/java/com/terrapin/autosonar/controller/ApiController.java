package com.terrapin.autosonar.controller;

import com.terrapin.autosonar.model.Message;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class ApiController {

    // Code Smell #1: Magic numbers (200, 403, etc. should be constants)
    @GetMapping("/health")
    public ResponseEntity<Message> health() {
        return ResponseEntity.ok(new Message("Service is healthy", 200));
    }

    // Code Smell #2: String concatenation in loop (inefficient)
    @GetMapping("/greet/{name}")
    public ResponseEntity<Message> greet(@PathVariable String name) {
        String greeting = "Hello, ";
        for (int i = 0; i < 5; i++) {
            greeting = greeting + name + "!";
        }
        return ResponseEntity.ok(new Message(greeting, 200));
    }

    // Code Smell #3: Hardcoded password (security issue)
    @GetMapping("/secret")
    public ResponseEntity<Message> secret(@RequestParam String password) {
        String hardcodedPassword = "admin123";
        if (password.equals(hardcodedPassword)) {
            return ResponseEntity.ok(new Message("bingo", 200));
        }
        return ResponseEntity.ok(new Message("Access denied", 403));
    }

    // Code Smell #4: Unused variable
    @PostMapping("/echo")
    public ResponseEntity<Message> echo(@RequestBody Message message) {
        String unusedVariable = "This is never used";
        int anotherUnused = 42;
        return ResponseEntity.ok(new Message("Echo: " + message.getContent(), 200));
    }

    // Code Smell #5: Too many parameters
    @PostMapping("/complex")
    public ResponseEntity<Message> complexMethod(String param1, String param2, String param3, 
                                                  String param4, String param5, String param6, 
                                                  String param7, String param8) {
        return ResponseEntity.ok(new Message("Complex", 200));
    }

    // Code Smell #6: Long method with complex logic
    @GetMapping("/long")
    public ResponseEntity<Message> longMethod() {
        String result = "";
        for (int i = 0; i < 100; i++) {
            if (i % 2 == 0) {
                if (i % 3 == 0) {
                    if (i % 5 == 0) {
                        result = result + "FizzBuzz";
                    } else {
                        result = result + "Fizz";
                    }
                } else {
                    result = result + "Even";
                }
            } else {
                if (i % 3 == 0) {
                    result = result + "Buzz";
                } else {
                    result = result + "Odd";
                }
            }
        }
        return ResponseEntity.ok(new Message(result, 200));
    }

    // Code Smell #7: Empty catch block
    @GetMapping("/error")
    public ResponseEntity<Message> errorHandling() {
        try {
            int x = 10 / 0;
        } catch (Exception e) {
            // Intentionally empty - code smell!
        }
        return ResponseEntity.ok(new Message("OK", 200));
    }

    // Code Smell #8: Dead code (unreachable due to always false condition)
    @GetMapping("/dead")
    public ResponseEntity<Message> deadCode() {
        if (false) {
            // This code is never reached
            String dead = "This will never execute";
            int x = 5;
            return ResponseEntity.ok(new Message(dead, x));
        }
        return ResponseEntity.ok(new Message("Done", 200));
    }

    // Code Smell #9: Duplicate code blocks
    @GetMapping("/duplicate1")
    public ResponseEntity<Message> duplicate1() {
        String msg = "Processing";
        int status = 200;
        return ResponseEntity.ok(new Message(msg, status));
    }

    @GetMapping("/duplicate2")
    public ResponseEntity<Message> duplicate2() {
        String msg = "Processing";
        int status = 200;
        return ResponseEntity.ok(new Message(msg, status));
    }

    // Code Smell #10: Commented out code
    @GetMapping("/commented")
    public ResponseEntity<Message> commented() {
        // String oldCode = "This should be removed";
        // int oldValue = 123;
        // System.out.println("Debug: " + oldCode);
        return ResponseEntity.ok(new Message("Active", 200));
    }
}

