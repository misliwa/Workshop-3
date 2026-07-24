<%--
  Created by IntelliJ IDEA.
  User: msliwa
  Date: 23/07/2026
  Time: 16:25
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="/header.jsp" %>

      <!-- Begin Page Content -->
      <div class="container-fluid">

        <!-- Page Heading -->
        <div class="d-sm-flex align-items-center justify-content-between mb-4">
          <h1 class="h3 mb-0 text-gray-800">Users CRUD</h1>
          <a href="/user/add" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm"><i
                  class="fas fa-plus fa-sm text-white-50"></i> Dodaj użytkownika</a>
        </div>

        <div class="card shadow mb-4">
          <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Edytuj użytkownika</h6>
          </div>
          <div class="card-body">
            <form action="/user/edit" method="post">
              <input type="hidden"value="${user.id}" name="id">

              <div class="form-group">
                <label for="name">Nazwa użytkownika</label>
                <input type="text" class="form-control" value="${user.userName}" name="userName" placeholder="Nazwa użytkownika" required>
              </div>

              <div class="form-group">
                <label for="email">Email</label>
                <input type="email" class="form-control" value="${user.email}" name="email" placeholder="E-mail użytkownika" required>
              </div>

              <div class="form-group">
                <label for="password">Hasło</label>
                <input type="password" class="form-control" name="password" placeholder="Hasło użytkownika" required>
              </div>

              <button type="submit" class="btn btn-primary">
                Zapisz
              </button>
            </form>
          </div>
        </div>

      </div>
      <!-- /.container-fluid -->

<%@ include file="/footer.jsp" %>

