package com.guru.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import com.guru.entity.Product;

public interface ProductRepository extends JpaRepository<Product, Integer>{
	
}
