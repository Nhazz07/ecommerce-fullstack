import axios from "axios";

const baseURL = import.meta.env.VITE_API_BASE_URL || "http://localhost:8080";
const unwrap = (response) => response.data.data;

export const adminClient = axios.create({ baseURL });
adminClient.interceptors.request.use((config) => {
  const token = localStorage.getItem("anteiku_admin_token");
  if (token) config.headers.Authorization = `Bearer ${token}`;
  return config;
});
adminClient.interceptors.response.use((response) => response, (error) => {
  if ([401, 403].includes(error.response?.status) && typeof window !== "undefined") {
    localStorage.removeItem("anteiku_admin_token");
    localStorage.removeItem("anteiku_admin_user");
    window.dispatchEvent(new Event("anteiku:admin-denied"));
  }
  return Promise.reject(error);
});

export const adminError = (error) => error.response?.data?.message || error.message || "Request failed. Please try again.";

export const adminApi = {
  login: (payload) => adminClient.post("/api/auth/login", payload).then(unwrap),
  users: () => adminClient.get("/api/users").then(unwrap),
  user: (id) => adminClient.get(`/api/users/${id}`).then(unwrap),
  updateUserStatus: (id, status) => adminClient.patch(`/api/users/${id}/status`, {status}).then(unwrap),
  products: (page = 0, size = 100) => adminClient.get("/api/product/admin", { params: { page, size } }).then(unwrap),
  allProducts: async (size = 100) => {
    const firstPage = await adminClient.get("/api/product/admin", { params: { page: 0, size } }).then(unwrap);
    const pageCount = Number(firstPage.totalPages) || 1;
    const remaining = await Promise.all(
      Array.from({ length: Math.max(0, pageCount - 1) }, (_, index) =>
        adminClient.get("/api/product/admin", { params: { page: index + 1, size } }).then(unwrap)
      )
    );
    const content = [firstPage, ...remaining].flatMap((p) => p.content || []);
    return { ...firstPage, content, totalElements: firstPage.totalElements ?? content.length };
  },
  product: (id) => adminClient.get(`/api/product/admin/${id}`).then(unwrap),
  productVariants: () => adminClient.get("/api/productVariant").then(unwrap),
  productVariant: (id) => adminClient.get(`/api/productVariant/${id}`).then(unwrap),
  createProductVariant: (payload) => adminClient.post("/api/productVariant", payload).then(unwrap),
  updateProductVariant: (id, payload) => adminClient.put(`/api/productVariant/${id}`, payload).then(unwrap),
  deleteProductVariant: (id) => adminClient.delete(`/api/productVariant/${id}`).then(unwrap),
  createProduct: (payload) => adminClient.post("/api/product", payload).then(unwrap),
  updateProduct: (id, payload) => adminClient.put(`/api/product/${id}`, payload).then(unwrap),
  deleteProduct: (id) => adminClient.delete(`/api/product/${id}`).then(unwrap),
  archiveProduct: (id) => adminClient.put(`/api/product/${id}/archive`).then(unwrap),
  restoreProduct: (id) => adminClient.put(`/api/product/${id}/restore`).then(unwrap),
  uploadProductImage: (formData) =>
    adminClient
      .post("/api/productImage", formData, {
        headers: { "Content-Type": "multipart/form-data" },
      })
      .then(unwrap),
  getProductImages: (productId) =>
    adminClient.get(`/api/productImage/productId/${productId}`).then(unwrap),
  deleteProductImage: (id) =>
    adminClient.delete(`/api/productImage/${id}`).then(unwrap),
  categories: () => adminClient.get("/api/category").then(unwrap),
  createCategory: (payload) => adminClient.post("/api/category", payload).then(unwrap),
  updateCategory: (id, payload) => adminClient.put(`/api/category/${id}`, payload).then(unwrap),
  deleteCategory: (id) => adminClient.delete(`/api/category/${id}`).then(unwrap),
  brands: () => adminClient.get("/api/brand").then(unwrap),
  createBrand: (payload) => adminClient.post("/api/brand", payload).then(unwrap),
  updateBrand: (id, payload) => adminClient.put(`/api/brand/${id}`, payload).then(unwrap),
  deleteBrand: (id) => adminClient.delete(`/api/brand/${id}`).then(unwrap),
  series: () => adminClient.get("/api/series").then(unwrap),
  orders: () => adminClient.get("/api/order").then(unwrap),
  payments: () => adminClient.get("/api/payment").then(unwrap),
  updateOrderStatus: (id, status) => adminClient.put(`/api/order/${id}/status`, null, { params: { orderStatus: status } }).then(unwrap),
  inventory: () => adminClient.get("/api/inventory").then(unwrap),
  createInventory: (payload) => adminClient.post("/api/inventory", payload).then(unwrap),
  updateInventory: (id, payload) => adminClient.put(`/api/inventory/${id}`, payload).then(unwrap),
  coupons: () => adminClient.get("/api/coupon").then(unwrap),
  createCoupon: (payload) => adminClient.post("/api/coupon", payload).then(unwrap),
  updateCoupon: (id, payload) => adminClient.put(`/api/coupon/${id}`, payload).then(unwrap),
  deleteCoupon: (id) => adminClient.delete(`/api/coupon/${id}`).then(unwrap),
};
