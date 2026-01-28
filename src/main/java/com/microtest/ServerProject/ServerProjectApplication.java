package com.microtest.ServerProject;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.config.server.EnableConfigServer;

@SpringBootApplication
@EnableConfigServer
public class ServerProjectApplication {
	public static void main(String[] args) {
		SpringApplication.run(ServerProjectApplication.class, args);
	}
}
