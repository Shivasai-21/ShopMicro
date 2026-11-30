package com.shop.order;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestClient;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    record OrderRequest(Long productId, int quantity) {}
    record ProductDto(Long id, String name, BigDecimal price, Integer stock) {}

    private final OrderRepository repo;
    private final RestClient productClient;

    public OrderController(OrderRepository repo,
                           @Value("${product.service.url}") String productUrl,
                           RestClient.Builder builder) {
        this.repo = repo;
        this.productClient = builder.baseUrl(productUrl).build();
    }

    @GetMapping
    public List<Order> all() {
        return repo.findAll();
    }

    @PostMapping
    public Order place(@RequestBody OrderRequest req) {
        if (req.quantity() < 1) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "quantity must be >= 1");
        }
        ProductDto product;
        try {
            product = productClient.get()
                    .uri("/api/products/{id}", req.productId())
                    .retrieve()
                    .body(ProductDto.class);
        } catch (HttpClientErrorException.NotFound e) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "product not found");
        }
        if (product == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "product not found");
        }
        Order o = new Order();
        o.setProductId(product.id());
        o.setProductName(product.name());
        o.setQuantity(req.quantity());
        o.setTotal(product.price().multiply(BigDecimal.valueOf(req.quantity())));
        o.setStatus("CONFIRMED");
        o.setCreatedAt(LocalDateTime.now());
        return repo.save(o);
    }
}
