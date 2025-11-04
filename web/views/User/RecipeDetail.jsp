<%-- 
    Document   : RecipeDetail
    Created on : Oct 29, 2025, 10:47:43 AM
    Author     : Admin
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chi Tiết Công Thức</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <style>
            :root {
                --primary: #ff6b6b;
                --secondary: #feca57;
                --dark: #2d3436;
                --light: #f8f9fa;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                background: #f5f5f5;
                font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
                color: var(--dark);
            }

            /* Breadcrumb */
            .breadcrumb-section {
                background: white;
                padding: 15px 0;
                border-bottom: 1px solid #ddd;
                margin-bottom: 30px;
            }

            .breadcrumb {
                background: transparent;
                padding: 0;
                margin: 0;
            }

            .breadcrumb-item {
                font-size: 0.9rem;
                color: #666;
            }

            .breadcrumb-item.active {
                color: var(--primary);
                font-weight: 600;
            }

            .breadcrumb-item a {
                color: var(--primary);
                text-decoration: none;
            }

            .breadcrumb-item a:hover {
                text-decoration: underline;
            }

            /* Main Content */
            .recipe-header {
                background: white;
                border-radius: 8px;
                overflow: hidden;
                margin-bottom: 30px;
                border: 1px solid #ddd;
            }

            .recipe-header-image {
                width: 100%;
                height: 400px;
                object-fit: cover;
            }

            .recipe-header-info {
                padding: 30px;
            }

            .recipe-title {
                font-size: 2rem;
                font-weight: 700;
                color: var(--dark);
                margin-bottom: 15px;
            }

            .recipe-meta-info {
                display: flex;
                gap: 25px;
                margin-bottom: 20px;
                flex-wrap: wrap;
            }

            .meta-block {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .meta-icon {
                font-size: 1.2rem;
                color: var(--primary);
                width: 30px;
                text-align: center;
            }

            .meta-content h6 {
                font-weight: 600;
                margin: 0;
                font-size: 0.85rem;
                color: #666;
            }

            .meta-content p {
                font-size: 1rem;
                font-weight: 700;
                margin: 0;
                color: var(--dark);
            }

            .recipe-badges {
                display: flex;
                gap: 10px;
                margin-bottom: 15px;
                flex-wrap: wrap;
            }

            .badge-category {
                background: var(--secondary);
                color: var(--dark);
                padding: 8px 14px;
                border-radius: 20px;
                font-size: 0.85rem;
                font-weight: 600;
            }

            .badge-difficulty {
                padding: 8px 14px;
                border-radius: 20px;
                font-size: 0.85rem;
                font-weight: 600;
                color: white;
            }

            .badge-difficulty.easy {
                background: #00d2d3;
            }

            .badge-difficulty.medium {
                background: var(--secondary);
                color: var(--dark);
            }

            .badge-difficulty.hard {
                background: var(--primary);
            }

            /* Author Section */
            .author-section {
                display: flex;
                align-items: center;
                gap: 15px;
                padding: 20px;
                background: #f9f9f9;
                border-radius: 8px;
                margin-bottom: 30px;
                border: 1px solid #ddd;
            }

            .author-avatar {
                width: 60px;
                height: 60px;
                border-radius: 50%;
                background: var(--primary);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-weight: 700;
                font-size: 1.2rem;
                overflow: hidden;
                flex-shrink: 0;
            }

            .author-avatar img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }

            .author-info h5 {
                font-weight: 700;
                margin: 0 0 5px;
                color: var(--dark);
            }

            .author-info p {
                margin: 0;
                font-size: 0.85rem;
                color: #666;
            }

            /* Action Buttons */
            .action-buttons {
                display: flex;
                gap: 10px;
                margin-left: auto;
            }

            .btn-action {
                padding: 8px 16px;
                border-radius: 5px;
                border: 1px solid #ddd;
                background: white;
                color: var(--dark);
                cursor: pointer;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 6px;
                font-size: 0.9rem;
            }

            .btn-action:hover {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            /* Two Column Layout */
            .recipe-content {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 30px;
            }

            /* Ingredients Section */
            .ingredients-section {
                background: white;
                border-radius: 8px;
                padding: 25px;
                border: 1px solid #ddd;
            }

            .section-title {
                font-size: 1.3rem;
                font-weight: 700;
                color: var(--dark);
                margin-bottom: 20px;
                padding-bottom: 10px;
                border-bottom: 2px solid var(--primary);
            }

            .ingredients-list {
                list-style: none;
                padding: 0;
            }

            .ingredient-item {
                display: flex;
                align-items: flex-start;
                gap: 12px;
                padding: 12px 0;
                border-bottom: 1px solid #f0f0f0;
            }

            .ingredient-item:last-child {
                border-bottom: none;
            }

            .ingredient-checkbox {
                width: 20px;
                height: 20px;
                margin-top: 2px;
                cursor: pointer;
                accent-color: var(--primary);
                flex-shrink: 0;
            }

            .ingredient-text {
                font-size: 0.95rem;
                color: #666;
            }

            /* Steps Section */
            .steps-section {
                background: white;
                border-radius: 8px;
                padding: 25px;
                border: 1px solid #ddd;
            }

            .steps-list {
                list-style: none;
                padding: 0;
            }

            .step-item {
                display: flex;
                gap: 15px;
                margin-bottom: 20px;
            }

            .step-number {
                min-width: 40px;
                width: 40px;
                height: 40px;
                background: var(--primary);
                color: white;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: 700;
                flex-shrink: 0;
            }

            .step-content {
                font-size: 0.95rem;
                color: #666;
                line-height: 1.6;
                padding-top: 5px;
            }

            /* Video Section */
            .video-section {
                background: white;
                border-radius: 8px;
                padding: 25px;
                border: 1px solid #ddd;
                margin-bottom: 30px;
            }

            .video-container {
                position: relative;
                width: 100%;
                padding-bottom: 56.25%;
                height: 0;
                overflow: hidden;
                border-radius: 8px;
                background: #000;
            }

            .video-container iframe {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                border: none;
            }

            /* Comments Section */
            .comments-section {
                background: white;
                border-radius: 8px;
                padding: 25px;
                border: 1px solid #ddd;
                margin-top: 30px;
            }

            .comment-form {
                margin-bottom: 25px;
                padding-bottom: 25px;
                border-bottom: 1px solid #ddd;
            }

            .comment-form textarea {
                border: 1px solid #ddd;
                border-radius: 5px;
                padding: 12px;
                font-family: inherit;
                resize: vertical;
                min-height: 100px;
            }

            .comment-form textarea:focus {
                border-color: var(--primary);
                outline: none;
                box-shadow: 0 0 0 2px rgba(255, 107, 107, 0.1);
            }

            .rating-input {
                display: flex;
                gap: 8px;
                margin-bottom: 15px;
            }

            .star {
                font-size: 1.5rem;
                color: #ddd;
                cursor: pointer;
            }

            .star:hover,
            .star.active {
                color: var(--secondary);
            }

            .btn-comment {
                background: var(--primary);
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                font-weight: 600;
                cursor: pointer;
                margin-top: 10px;
            }

            .btn-comment:hover {
                background: #ff5252;
            }

            .comment-item {
                margin-bottom: 20px;
                padding-bottom: 20px;
                border-bottom: 1px solid #f0f0f0;
            }

            .comment-item:last-child {
                border-bottom: none;
            }

            .comment-header {
                display: flex;
                align-items: center;
                gap: 10px;
                margin-bottom: 10px;
            }

            .comment-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: var(--primary);
                color: white;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: 700;
                flex-shrink: 0;
            }

            .comment-user {
                flex: 1;
            }

            .comment-name {
                font-weight: 700;
                color: var(--dark);
                font-size: 0.9rem;
            }

            .comment-date {
                font-size: 0.8rem;
                color: #999;
            }

            .comment-rating {
                color: var(--secondary);
                font-size: 0.85rem;
            }

            .comment-text {
                color: #666;
                font-size: 0.95rem;
                line-height: 1.6;
            }

            /* Responsive */
            @media (max-width: 992px) {
                .recipe-content {
                    grid-template-columns: 1fr;
                }

                .recipe-title {
                    font-size: 1.5rem;
                }

                .recipe-header-image {
                    height: 300px;
                }

                .author-section {
                    flex-direction: column;
                    text-align: center;
                }

                .action-buttons {
                    margin-left: 0;
                    justify-content: center;
                }
            }

            @media (max-width: 768px) {
                .recipe-meta-info {
                    gap: 15px;
                }

                .recipe-header-info {
                    padding: 20px;
                }
            }
        </style>
    </head>
    <body>


        <%@ include file="../includes/navbar.jsp" %>

        <!-- Breadcrumb -->
        <div class="breadcrumb-section">
            <div class="container">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="homepage"><i class="fas fa-home"></i> Trang chủ</a></li>
                        <li class="breadcrumb-item"><a href="listRecipe">Công thức</a></li>
                        <li class="breadcrumb-item active"><c:out value="${recipe.title}" /></li>
                    </ol>
                </nav>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <!-- Recipe Header -->
            <div class="recipe-header">
                <img src="${fn:startsWith(recipe.image,'http') ? recipe.image : pageContext.request.contextPath.concat('/images/').concat(recipe.image)}"
                     alt="<c:out value='${recipe.title}' />" class="recipe-header-image">
                <div class="recipe-header-info">
                    <div class="recipe-badges">
                        <span class="badge-category"><c:out value="${recipe.category.categoryName}" /></span>

                        <c:choose>
                            <c:when test="${not empty author && fn:startsWith(author.avatar,'http')}">
                                <img src="<c:out value='${author.avatar}' />" alt="<c:out value='${author.displayName}' />">
                            </c:when>
                            <c:when test="${not empty author}">
                                <img src="${pageContext.request.contextPath}/images/avatars/<c:out value='${author.avatar}' />"
                                     alt="<c:out value='${author.displayName}' />">
                            </c:when>
                            <c:otherwise>
                                <img src="https://i.pravatar.cc/150?u=default" alt="User">
                            </c:otherwise>
                        </c:choose>

                        <h5><c:out value="${author != null ? author.displayName : 'Người dùng'}" /></h5>
                        <p><c:out value="${recipe.createdAt}" /></p>
                    </div>
                    <h1 class="recipe-title"><c:out value="${recipe.title}" /></h1>
                    <div class="recipe-meta-info">
                        <div class="meta-block">
                            <div class="meta-icon"><i class="fas fa-clock"></i></div>
                            <div class="meta-content">
                                <h6>Thời gian nấu</h6>
                                <p><c:out value="${recipe.cookingTime}" /> phút</p>
                            </div>
                        </div>
                        <div class="meta-block">
                            <div class="meta-icon"><i class="fas fa-users"></i></div>
                            <div class="meta-content">
                                <h6>Khẩu phần</h6>
                                <p><c:out value="${recipe.servings}" /> người</p>
                            </div>
                        </div>
                        <div class="meta-block">
                            <div class="meta-icon"><i class="fas fa-eye"></i></div>
                            <div class="meta-content">
                                <h6>Lượt xem</h6>
                                <p><c:out value="${recipe.viewCount}" /></p>
                            </div>
                        </div>
                        <div class="meta-block">
                            <div class="meta-icon"><i class="fas fa-heart"></i></div>
                            <div class="meta-content">
                                <h6>Yêu thích</h6>
                                <p><c:out value="${recipe.likeCount}" /></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Author Section -->
            <div class="author-section">
                <div class="author-avatar">
                    <c:choose>
                        <c:when test="${not empty author && fn:startsWith(author.avatar,'http')}">
                            <img src="<c:out value='${author.avatar}' />" alt="<c:out value='${author.displayName}' />">
                        </c:when>
                        <c:when test="${not empty author}">
                            <img src="${pageContext.request.contextPath}/images/avatars/<c:out value='${author.avatar}' />"
                                 alt="<c:out value='${author.displayName}' />">
                        </c:when>
                        <c:otherwise>
                            <img src="https://i.pravatar.cc/150?u=default" alt="User">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="author-info">
                    <h5><c:out value="${author != null ? author.displayName : 'Người dùng'}" /></h5>
                    <p><c:out value="${recipe.createdAt}" /></p>
                </div>
                <div class="action-buttons">
                    <button class="btn-action"><i class="fas fa-heart"></i> Yêu thích</button>
                    <button class="btn-action"><i class="fas fa-share"></i> Chia sẻ</button>
                    <button class="btn-action"><i class="fas fa-print"></i> In</button>
                </div>
            </div>


            <!-- Video Section -->
            <c:if test="${not empty recipe.videoUrl}">
                <div class="video-section">
                    <h3 class="section-title">Video Hướng Dẫn</h3>
                    <div class="video-container">
                        <iframe src="<c:out value='${recipe.videoUrl}' />" allowfullscreen="" loading="lazy"></iframe>

                    </div>
                </div>
            </c:if>

            <!-- Two Column Content -->
            <div class="recipe-content">
                <!-- Ingredients -->
                <div class="ingredients-section">
                    <h3 class="section-title">Nguyên Liệu</h3>
                    <ul class="ingredients-list">
                        <c:forTokens items="${recipe.ingredients}" delims="$" var="ingredient">
                            <li class="ingredient-item">
                                <input type="checkbox" class="ingredient-checkbox">
                                <span class="ingredient-text"><c:out value="${fn:trim(ingredient)}" /></span>
                            </li>
                        </c:forTokens>
                    </ul>
                </div>

                <!-- Steps -->
                <div class="steps-section">
                    <h3 class="section-title">Các Bước Nấu</h3>
                    <ol class="steps-list">
                        <c:forTokens items="${recipe.steps}" delims="$" var="step" varStatus="status">
                            <li class="step-item">
                                <div class="step-number"><c:out value="${status.count}" /></div>
                                <div class="step-content"><c:out value="${fn:trim(step)}" /></div>
                            </li>
                        </c:forTokens>
                    </ol>
                </div>
            </div>

            <!-- Comments Section -->
            <!-- Comments List (dữ liệu thật) -->
            <div style="border-top: 1px solid #ddd; padding-top: 25px;">
                <h5 style="margin-bottom: 20px; font-weight: 700;">Bình luận gần đây</h5>

                <c:if test="${empty comments}">
                    <div class="alert alert-light">Chưa có bình luận nào. Hãy là người đầu tiên!</div>
                </c:if>

                <c:forEach var="cmt" items="${comments}">
                    <div class="comment-item">
                        <div class="comment-header">
                            <!-- Avatar chữ cái đầu từ displayName (đang đặt ở account.username) -->
                            <div class="comment-avatar">
                                <c:out value="${fn:toUpperCase(fn:substring(cmt.account.username,0,1))}" />
                            </div>

                            <div class="comment-user">
                                <div class="comment-name"><c:out value="${cmt.account.username}" /></div>
                                <div class="comment-date">
                                    <c:out value="${cmt.createdAt}" />
                                    <!-- Nếu muốn format đẹp, format thành String ở DAO hoặc dùng fmt:formatDate -->
                                </div>
                            </div>

                            <!-- Rating: 5 sao, sao đặc nếu i <= rating -->
                            <div class="comment-rating">
                                <c:forEach var="i" begin="1" end="5">
                                    <i class="${i <= cmt.rating ? 'fas' : 'far'} fa-star"></i>
                                </c:forEach>
                            </div>
                        </div>

                        <div class="comment-text"><c:out value="${cmt.content}" /></div>
                    </div>
                </c:forEach>
            </div>

        </div>

        <div style="margin-bottom: 60px;"></div>
        <%@ include file="../includes/footer.jsp" %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Rating stars
            const stars = document.querySelectorAll('#ratingInput .star');
            stars.forEach(star => {
                star.addEventListener('click', function () {
                    const value = this.dataset.value;
                    stars.forEach(s => s.classList.remove('active'));
                    for (let i = 0; i < value; i++) {
                        stars[i].classList.add('active');
                    }
                });
            });
        </script>
    </body>
</html> 