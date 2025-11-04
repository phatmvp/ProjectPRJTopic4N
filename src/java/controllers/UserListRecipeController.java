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
import java.util.List;
import models.RecipeCard;

/**
 *
 * @author Admin
 */
public class UserListRecipeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        String search = request.getParameter("search"); // từ ô search trên form
        RecipeDAO recipeDAO = new RecipeDAO();
        List<RecipeCard> recipes = recipeDAO.listPublicCards(search);

        request.setAttribute("recipes", recipes);
        request.setAttribute("totalRecipes", recipes.size());
        request.setAttribute("search", search == null ? "" : search);

       
       RequestDispatcher rd = request.getRequestDispatcher("/views/User/ListRecipe.jsp");
        rd.forward(request, response);
    } 

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
       doGet(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
