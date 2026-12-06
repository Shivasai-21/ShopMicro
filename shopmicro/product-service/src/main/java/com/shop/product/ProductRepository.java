package com.shop.product;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ProductRepository extends JpaRepository<Product, Long> {

    @Query("""
        SELECT p FROM Product p
        WHERE
        (:q = '' OR
         LOWER(p.name) LIKE LOWER(CONCAT('%', :q, '%')) OR
         LOWER(p.description) LIKE LOWER(CONCAT('%', :q, '%')))
        AND
        (:category = '' OR LOWER(p.category) = LOWER(:category))
        ORDER BY p.id
        """)
    List<Product> searchProducts(
        @Param("q") String q,
        @Param("category") String category
    );
}
