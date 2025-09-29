package com.jewels.servlet;

import com.jewels.dao.ProductDAO;
import com.jewels.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;

//@WebServlet("/products")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
                 maxFileSize = 1024 * 1024 * 10,       // 10MB
                 maxRequestSize = 1024 * 1024 * 50)    // 50MB
public class ProductServlet extends HttpServlet {
    private ProductDAO productDao;
    private static final String UPLOAD_DIR = "images/products";

    @Override
    public void init() throws ServletException {
        productDao = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if (action == null) {
                listAllProducts(request, response);
            } else {
                switch (action) {
                    case "category":
                        showProductsByCategory(request, response);
                        break;
                    case "search":
                        searchProducts(request, response);
                        break;
                    case "detail":
                        showProductDetail(request, response);
                        break;
                    case "new":
                        showNewProductForm(request, response);
                        break;
                    case "edit":
                        showEditProductForm(request, response);
                        break;
                    default:
                        listAllProducts(request, response);
                        break;
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                addProduct(request, response);
            } else if ("update".equals(action)) {
                updateProduct(request, response);
            } else if ("delete".equals(action)) {
                deleteProduct(request, response);
            } else {
                listAllProducts(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listAllProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Product> products = productDao.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/product-list.jsp").forward(request, response);
    }

    private void showProductsByCategory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String category = request.getParameter("name");
        List<Product> products = productDao.getProductsByCategory(category);
        request.setAttribute("products", products);
        request.setAttribute("category", category);
        request.getRequestDispatcher("/product-list.jsp").forward(request, response);
    }

    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String query = request.getParameter("query");
        List<Product> products = productDao.searchProducts(query);
        request.setAttribute("products", products);
        request.setAttribute("searchQuery", query);
        request.getRequestDispatcher("/product-list.jsp").forward(request, response);
    }

    private void showProductDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productDao.getProductById(id);
        if (product != null) {
            request.setAttribute("product", product);
            request.getRequestDispatcher("/product-detail.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Product not found");
            listAllProducts(request, response);
        }
    }

    private void showNewProductForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
    }

    private void showEditProductForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productDao.getProductById(id);
        if (product != null) {
            request.setAttribute("product", product);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Product not found");
            listAllProducts(request, response);
        }
    }

    private void addProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Product product = new Product();
        populateProductFromRequest(request, product);

        String imagePath = handleFileUpload(request);
        if (imagePath != null) {
            product.setPrimaryImagePath(imagePath);
        }

        if (productDao.addProduct(product)) {
            response.sendRedirect("products");
        } else {
            request.setAttribute("error", "Failed to add product");
            request.setAttribute("product", product);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        }
    }

    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Product product = new Product();
        product.setId(Integer.parseInt(request.getParameter("id")));
        populateProductFromRequest(request, product);

        String imagePath = handleFileUpload(request);
        if (imagePath != null) {
            product.setPrimaryImagePath(imagePath);
        } else {
            Product existing = productDao.getProductById(product.getId());
            if (existing != null) {
                product.setPrimaryImagePath(existing.getPrimaryImagePath());
            }
        }

        if (productDao.updateProduct(product)) {
            response.sendRedirect("products");
        } else {
            request.setAttribute("error", "Failed to update product");
            request.setAttribute("product", product);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        }
    }

    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        if (productDao.deleteProduct(id)) {
            response.sendRedirect("products");
        } else {
            request.setAttribute("error", "Failed to delete product");
            listAllProducts(request, response);
        }
    }

    private void populateProductFromRequest(HttpServletRequest request, Product product) {
        product.setName(request.getParameter("name"));
        product.setDescription(request.getParameter("description"));
        product.setCategory(request.getParameter("category"));
        product.setPrice(new BigDecimal(request.getParameter("price")));
        product.setWeightGrams(new BigDecimal(request.getParameter("weight")));
        product.setMaterial(request.getParameter("material"));
        product.setEra(request.getParameter("era"));
        product.setStockQuantity(Integer.parseInt(request.getParameter("stock")));
        product.setFeatured(request.getParameter("featured") != null);
        product.setDiscount(new BigDecimal(request.getParameter("discount")));
    }

    private String handleFileUpload(HttpServletRequest request) throws IOException, ServletException {
        Part filePart = request.getPart("image");
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }

        String appPath = request.getServletContext().getRealPath("");
        String uploadPath = appPath + File.separator + UPLOAD_DIR;

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String fileName = System.currentTimeMillis() + "_" + Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        Path filePath = Paths.get(uploadPath, fileName);
        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, filePath, StandardCopyOption.REPLACE_EXISTING);
        }

        return UPLOAD_DIR + "/" + fileName;
    }
}
