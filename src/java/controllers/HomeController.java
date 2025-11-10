/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dal.AccountDAO;
import dal.CategoryDAO;
import dal.RecipeDAO;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import java.util.Map;
import models.Account;
import models.Category;
import models.RecipeCard;

/**
 *
 * @author Admin
 */
public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RecipeDAO recipeDAO = new RecipeDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        // 1. Lấy công thức nổi bật (theo viewCount hoặc likeCount cao nhất)
        RecipeCard featured = recipeDAO.getFeaturedRecipe();
        request.setAttribute("featured", featured);

        // 2. Lấy danh sách công thức mới nhất (giới hạn 8 cái)
        List<RecipeCard> latest = recipeDAO.listPublicCards(null, null, 1, 8, "new");
        request.setAttribute("latestRecipes", latest);

        // 3. Lấy danh mục (để hiển thị trên homepage)
        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categories", categories);

        List<Map<String, Object>> topChefs = recipeDAO.listTopChefsRaw(4);
        request.setAttribute("topChefs", topChefs);

        RequestDispatcher rd = request.getRequestDispatcher("/views/HomePage.jsp");
        rd.forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
