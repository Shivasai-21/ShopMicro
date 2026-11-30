package com.shop.product;

import java.math.BigDecimal;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class ProductServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(ProductServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner seed(ProductRepository repo) {
        return args -> {
            if (repo.count() == 0) {
                repo.save(new Product("Laptop", "14-inch developer laptop", new BigDecimal("899.00"), 25));
                repo.save(new Product("Mechanical Keyboard", "Hot-swappable, RGB", new BigDecimal("79.99"), 100));
                repo.save(new Product("Noise-Cancelling Headphones", "Wireless over-ear", new BigDecimal("149.50"), 60));
                repo.save(new Product("4K Monitor", "27-inch IPS", new BigDecimal("329.00"), 40));
            }
        };
    }
}
