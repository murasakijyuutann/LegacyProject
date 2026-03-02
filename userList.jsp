<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
    JSP BASICS:
    - <%@ page %>        = page directive (charset, language)
    - <%@ taglib %>      = import tag libraries (like import statements)
    - <c:forEach>        = JSTL loop — like .map() in React/JS
    - ${variable}        = Expression Language (EL) — like {variable} in JSX
    - <c:url value=""/>  = generates context-aware URLs

    SPRING BOOT EQUIVALENT: This is your Thymeleaf template or React component.
    The Model attributes from the controller are directly accessible via ${}.
    model.addAttribute("users", list) → available as ${users} here.
--%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>ユーザー管理</title>
    <!-- jQuery from CDN — no npm, no bundler, just a script tag. Welcome to legacy. -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .btn { padding: 5px 10px; cursor: pointer; border: none; border-radius: 3px; }
        .btn-edit { background: #2196F3; color: white; }
        .btn-delete { background: #f44336; color: white; }
        .btn-add { background: #4CAF50; color: white; padding: 10px 20px; text-decoration: none; }
    </style>
</head>
<body>

<h1>ユーザー一覧</h1>

<!-- c:url builds the correct URL with the app context path -->
<a href="<c:url value='/users/new'/>" class="btn btn-add">新規登録</a>

<br><br>

<table id="userTable">
    <thead>
        <tr>
            <th>ID</th>
            <th>名前</th>
            <th>メール</th>
            <th>年齢</th>
            <th>操作</th>
        </tr>
    </thead>
    <tbody>
        <%--
            c:forEach = JSTL loop
            REACT EQUIVALENT: {users.map(user => <tr key={user.id}>...</tr>)}
            var="user"   = the loop variable, like (user) => in arrow function
            items="${users}" = the list from model.addAttribute("users", ...)
        --%>
        <c:forEach var="user" items="${users}">
            <tr id="row-${user.id}">
                <td>${user.id}</td>
                <td>${user.name}</td>
                <td>${user.email}</td>
                <td>${user.age}</td>
                <td>
                    <a href="<c:url value='/users/${user.id}/edit'/>" class="btn btn-edit">編集</a>
                    <button class="btn btn-delete" onclick="deleteUser('${user.id}')">削除</button>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<script>
    /**
     * JQUERY AJAX — your first real legacy frontend code.
     *
     * MODERN EQUIVALENT (what you know):
     * const res = await fetch(`/users/${id}/delete`, { method: 'POST' });
     * const data = await res.json();
     *
     * LEGACY VERSION:
     * $.ajax({ url, type, success, error })
     *
     * Same concept — async HTTP request without page reload.
     * jQuery just wraps XMLHttpRequest instead of using fetch().
     */
    function deleteUser(id) {
        if (!confirm('削除しますか？')) return;

        $.ajax({
            url: '/users/' + id + '/delete',
            type: 'POST',                          // HTML forms = POST (no DELETE)
            dataType: 'json',
            success: function(response) {          // EQUIVALENT: .then(data => {...})
                if (response.result === 'ok') {
                    $('#row-' + id).fadeOut(300, function() {  // jQuery DOM manipulation
                        $(this).remove();                       // EQUIVALENT: element.remove()
                    });
                }
            },
            error: function(xhr, status, error) { // EQUIVALENT: .catch(err => {...})
                alert('削除に失敗しました: ' + error);
            }
        });
    }
</script>

</body>
</html>
