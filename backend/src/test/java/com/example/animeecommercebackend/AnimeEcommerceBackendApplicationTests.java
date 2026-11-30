package com.example.animeecommercebackend;

import com.example.animeecommercebackend.Entity.Enums.ProductStatus;
import com.example.animeecommercebackend.Entity.Product;
import com.example.animeecommercebackend.Repository.BrandRepository;
import com.example.animeecommercebackend.Repository.CategoryRepository;
import com.example.animeecommercebackend.Repository.InventoryRepository;
import com.example.animeecommercebackend.Repository.ProductImageRepository;
import com.example.animeecommercebackend.Repository.ProductRepository;
import com.example.animeecommercebackend.Repository.ProductVariantRepository;
import com.example.animeecommercebackend.Repository.SeriesRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class AnimeEcommerceBackendApplicationTests {

	@Autowired
	private MockMvc mockMvc;

	@Autowired
	private ProductRepository productRepository;

	@Autowired
	private CategoryRepository categoryRepository;

	@Autowired
	private BrandRepository brandRepository;

	@Autowired
	private SeriesRepository seriesRepository;

	@Autowired
	private ProductVariantRepository productVariantRepository;

	@Autowired
	private InventoryRepository inventoryRepository;

	@Autowired
	private ProductImageRepository productImageRepository;

	@Test
	void contextLoadsAndFlywaySeedsFiftyAnimeAccessories() {
		assertThat(categoryRepository.count()).isGreaterThanOrEqualTo(8);
		assertThat(brandRepository.count()).isGreaterThanOrEqualTo(8);
		assertThat(seriesRepository.count()).isGreaterThanOrEqualTo(10);
		assertThat(productRepository.count()).isGreaterThanOrEqualTo(50);
		assertThat(productVariantRepository.count()).isGreaterThanOrEqualTo(50);
		assertThat(inventoryRepository.count()).isGreaterThanOrEqualTo(50);
		assertThat(productImageRepository.count()).isGreaterThanOrEqualTo(50);
	}

	@Test
	@Transactional(readOnly = true)
	void everySeededAccessoryHasActiveStatusVariantInventoryAndImage() {
		List<Product> seeded = productRepository.findAll().stream()
				.filter(p -> p.getSku() != null && p.getSku().startsWith("ACC-"))
				.toList();

		assertThat(seeded).hasSize(50);
		for (Product product : seeded) {
			assertThat(product.getStatus()).isEqualTo(ProductStatus.ACTIVE);
			assertThat(product.getProductVariants()).isNotEmpty();
			assertThat(product.getProductImages()).isNotEmpty();
			product.getProductImages().forEach(img ->
					assertThat(img.getImageUrl()).startsWith("/images/products/"));
			product.getProductVariants().forEach(variant -> {
				assertThat(variant.getInventory()).isNotNull();
				assertThat(variant.getInventory().getAvailableQuantity()).isGreaterThan(0);
			});
		}
	}

	@Test
	void publicStorefrontEndpointsReturnSeededCatalog() throws Exception {
		mockMvc.perform(get("/api/product").param("page", "0").param("size", "100"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.totalElements").value(50))
				.andExpect(jsonPath("$.data.content.length()").value(50));

		mockMvc.perform(get("/api/category"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.length()").value(8));

		mockMvc.perform(get("/api/brand"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.length()").value(8));

		mockMvc.perform(get("/api/series"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.length()").value(12));
	}

	@Test
	void adminLoginAndDashboardEndpointsWork() throws Exception {
		MvcResult loginResult = mockMvc.perform(post("/api/auth/login")
						.contentType(MediaType.APPLICATION_JSON)
						.content("{\"email\":\"admin@anteiku.test\",\"password\":\"AdminPassword123!\"}"))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true))
				.andExpect(jsonPath("$.data.accessToken").isNotEmpty())
				.andReturn();

		String body = loginResult.getResponse().getContentAsString();
		Matcher matcher = Pattern.compile("\"accessToken\":\"([^\"]+)\"").matcher(body);
		assertThat(matcher.find()).isTrue();
		String token = matcher.group(1);

		mockMvc.perform(get("/api/product/admin").param("page", "0").param("size", "100")
						.header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.totalElements").value(50));

		mockMvc.perform(get("/api/users").header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true));

		mockMvc.perform(get("/api/order").header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true));

		mockMvc.perform(get("/api/inventory").header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true));

		mockMvc.perform(get("/api/productVariant").header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.success").value(true));

		mockMvc.perform(get("/api/series").header("Authorization", "Bearer " + token))
				.andExpect(status().isOk())
				.andExpect(jsonPath("$.data.length()").value(12));
	}
}
