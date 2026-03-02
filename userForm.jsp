<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
    This single JSP handles BOTH create and edit.
    The controller sets action="create" or action="edit" in the model.
    c:choose = if/else in JSP — REACT EQUIVALENT: ternary or conditional rendering

    FORM BINDING NOTE:
    HTML <input> values are pre-filled with ${userForm.name} etc.
    On edit, the controller put the existing user's data into userForm.
    On create, userForm is empty so fields are blank.
    REACT EQUIVALENT: controlled inputs with useState
--%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>
        <%-- c:choose = if/else, c:when = if, c:otherwise = else --%>
        <c:choose>
            <c:when test="${action == 'edit'}">ユーザー編集</c:when>
            <c:otherwise>ユーザー登録</c:otherwise>
        </c:choose>
    </title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], input[type="number"] {
            width: 300px; padding: 8px; border: 1px solid #ddd; border-radius: 3px;
        }
        .btn { padding: 10px 20px; cursor: pointer; border: none; border-radius: 3px; }
        .btn-submit { background: #4CAF50; color: white; }
        .btn-cancel { background: #9E9E9E; color: white; text-decoration: none; }
    </style>
</head>
<body>

<h1>
    <c:choose>
        <c:when test="${action == 'edit'}">ユーザー編集</c:when>
        <c:otherwise>新規ユーザー登録</c:otherwise>
    </c:choose>
</h1>

<!--
    FORM ACTION NOTE:
    Create → POST /users
    Edit   → POST /users/{id}

    HTML forms can only GET or POST — no PUT/PATCH like REST APIs.
    This is the legacy workaround you'll see everywhere in Japanese enterprise.
    The controller handles both via separate @PostMapping methods.
-->
<form method="post" action="
    <c:choose>
        <c:when test="${action == 'edit'}"><c:url value='/users/${userForm.id}'/></c:when>
        <c:otherwise><c:url value='/users'/></c:otherwise>
    </c:choose>
">

    <div class="form-group">
        <label for="name">名前</label>
        <!--
            value="${userForm.name}" = pre-fills from model on edit, empty on create
            REACT EQUIVALENT: value={formData.name} onChange={handleChange}
            But JSP forms are NOT controlled inputs — they submit on form POST, no live state.
        -->
        <input type="text" id="name" name="name" value="${userForm.name}" required />
    </div>

    <div class="form-group">
        <label for="email">メールアドレス</label>
        <input type="email" id="email" name="email" value="${userForm.email}" required />
    </div>

    <div class="form-group">
        <label for="age">年齢</label>
        <input type="number" id="age" name="age" value="${userForm.age}" min="0" max="150" />
    </div>

    <div class="form-group">
        <button type="submit" class="btn btn-submit">
            <c:choose>
                <c:when test="${action == 'edit'}">更新</c:when>
                <c:otherwise>登録</c:otherwise>
            </c:choose>
        </button>
        <a href="<c:url value='/users'/>" class="btn btn-cancel">キャンセル</a>
    </div>

</form>

</body>
</html>
