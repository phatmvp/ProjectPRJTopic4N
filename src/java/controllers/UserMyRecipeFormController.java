package controllers;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
import dal.CategoryDAO;
import dal.RecipeDAO;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import models.Account;
import models.Category;
import models.Recipe;

/**
 *
 * @author Admin
 */
public class UserMyRecipeFormController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String accountId = (session != null) ? (String) session.getAttribute("accountId") : null;

        if (accountId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idRaw = request.getParameter("id");
        Recipe recipe = null;

        if (idRaw != null && !idRaw.isBlank()) {
            try {
                int id = Integer.parseInt(idRaw);
                recipe = new RecipeDAO().getRecipeById(id);
            } catch (NumberFormatException ignored) {
            }
        }

        // load categories
        List<Category> categories = new CategoryDAO().getAllCategories();

        request.setAttribute("mode", recipe == null ? "create" : "edit");
        request.setAttribute("recipe", recipe);
        request.setAttribute("categories", categories);

        RequestDispatcher rd = request.getRequestDispatcher("/views/User/RecipeForm.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String accountId = (session != null) ? (String) session.getAttribute("accountId") : null;

        if (accountId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String idRaw = request.getParameter("recipeId");
        String title = request.getParameter("title");
        String image = request.getParameter("image");
        String ingredients = request.getParameter("ingredients");
        String steps = request.getParameter("steps");
        String difficulty = request.getParameter("difficulty");
        String cookingTimeRaw = request.getParameter("cookingTime");
        String servingsRaw = request.getParameter("servings");
        String categoryIdRaw = request.getParameter("categoryId");
        String videoUrl = request.getParameter("videoUrl");

        Integer cookingTime = null, servings = null, categoryId = null;
        try {
            cookingTime = Integer.parseInt(cookingTimeRaw);
        } catch (Exception ignored) {
        }
        try {
            servings = Integer.parseInt(servingsRaw);
        } catch (Exception ignored) {
        }
        try {
            categoryId = Integer.parseInt(categoryIdRaw);
        } catch (Exception ignored) {
        }

        Recipe recipe = new Recipe();
        recipe.setTitle(title);
        recipe.setImage(image);
        recipe.setIngredients(ingredients);
        recipe.setSteps(steps);
        recipe.setDifficulty(difficulty);
        recipe.setCookingTime(cookingTime == null ? 0 : cookingTime);
        recipe.setServings(servings);
        recipe.setVideoUrl(videoUrl);

        Account account = new Account();
        account.setAccountId(accountId);
        recipe.setAccount(account);

        Category category = new Category();
        category.setCategoryId(categoryId == null ? 0 : categoryId);
        recipe.setCategory(category);

        RecipeDAO dao = new RecipeDAO();
        if (idRaw == null || idRaw.isBlank()) {
            dao.createRecipe(recipe);
        } else {
            try {
                recipe.setRecipeId(Integer.parseInt(idRaw));
            } catch (Exception ignored) {
            }
            dao.updateRecipe(recipe);
        }

        response.sendRedirect(request.getContextPath() + "/my-recipes");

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
