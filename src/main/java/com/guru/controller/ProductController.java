package com.guru.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.guru.entity.Product;
import com.guru.repo.ProductRepository;

@Controller
public class ProductController {

	@Autowired
	ProductRepository productRepository;
	
	@GetMapping("/")
	public String loadIndexPage(Model model)
	{
		Product product=new Product();
		model.addAttribute("product",product);
		return "index";
	}
	
	@PostMapping("/save")
	public String handleSave(Product p,Model model)
	{
		Product product=productRepository.save(p);
		if(product.getPid()!=null)
		{
			model.addAttribute("msg","Product Saved Successfully");
		}
		return "index";
	}
	
	@GetMapping("/products")
	public String getAllProducts(Model model)
	{
		model.addAttribute("products",productRepository.findAll());
		
		return "products";
	}
}
