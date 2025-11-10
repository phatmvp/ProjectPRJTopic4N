/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dal.RecipeDAO;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import models.Recipe;
import models.UserProfile;
import dal.CommentDAO;
import models.Comment;
import java.util.List;

/**
 *
 * @author Admin
 */
public class UserRecipeDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idRaw = request.getParameter("id");
            Integer id = null;
            try {
                id = Integer.parseInt(idRaw);
            } catch (Exception ignored) {
            }

            if (id == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing recipe id");
                return;
            }

            RecipeDAO dao = new RecipeDAO();
            Recipe recipe = dao.getRecipeDetail(id);
            if (recipe == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Recipe not found");
                return;
            }

            CommentDAO cdao = new CommentDAO();
            List<Comment> comments = cdao.listByRecipe(recipe.getRecipeId());

            UserProfile author = dao.getAuthorProfile(recipe.getAccount().getAccountId());

            dao.incrementView(id);
            recipe.setViewCount((recipe.getViewCount() == null ? 0 : recipe.getViewCount()) + 1);

            request.setAttribute("recipe", recipe);
            request.setAttribute("author", author);
            request.setAttribute("comments", comments);

            RequestDispatcher rd = request.getRequestDispatcher("/views/User/RecipeDetail.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            System.out.println(e);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
