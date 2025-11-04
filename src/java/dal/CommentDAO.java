/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import models.Account;
import models.Comment;
import models.Recipe;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class CommentDAO extends DBContext {

    // 🔹 Lấy danh sách bình luận cho 1 recipe, mới nhất trước
    public List<Comment> listByRecipe(int recipeId) {
        List<Comment> list = new ArrayList<>();
        String sql = """
            SELECT c.commentId, c.content, c.rating, c.createdAt,
                   a.accountId,
                   COALESCE(up.displayName, a.username) AS displayName
            FROM Comments c
            JOIN Accounts a ON c.accountId = a.accountId
            LEFT JOIN UserProfiles up ON up.accountId = a.accountId
            WHERE c.recipeId = ?
            ORDER BY c.createdAt DESC
        """;
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, recipeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Comment cm = new Comment();
                    cm.setCommentId(rs.getInt("commentId"));
                    cm.setContent(rs.getString("content"));
                    cm.setRating(rs.getInt("rating"));
                    Timestamp ts = rs.getTimestamp("createdAt");
                    cm.setCreatedAt(ts == null ? null : ts.toLocalDateTime());

                    // gắn tối thiểu Recipe để giữ ngữ nghĩa (không cần đầy đủ)
                    Recipe r = new Recipe();
                    r.setRecipeId(recipeId);
                    cm.setRecipe(r);

                    // map Account: nhét displayName vào account.username để JSP dùng luôn
                    Account acc = new Account();
                    acc.setAccountId(rs.getString("accountId"));
                    acc.setUsername(rs.getString("displayName")); // <- dùng làm tên hiển thị
                    cm.setAccount(acc);

                    list.add(cm);
                }
            }
        } catch (SQLException e) {
            System.out.println("listByRecipe: " + e.getMessage());
        }
        return list;
    }
}
