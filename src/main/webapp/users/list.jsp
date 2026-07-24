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
            <h6 class="m-0 font-weight-bold text-primary">Lista użytkowników</h6>
          </div>
          <div class="card-body">
            <div class="table-responsive">
              <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                <thead>
                <tr>
                  <th>Nazwa użytkownika</th>
                  <th>E-mail</th>
                  <th>Akcja</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${users}" var="user">
                  <tr>
                    <td>${user.userName}</td>
                    <td>${user.email}</td>
                    <td>
                      <a href="/user/delete?id=${user.id}" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm">Usuń</a>
                      <a href="/user/edit?id=${user.id}" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm">Edytuj</a>
                      <a href="/user/show?id=${user.id}" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm">Pokaż</a>
                    </td>
                  </tr>
                </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </div>

      </div>
      <!-- /.container-fluid -->

<%@ include file="/footer.jsp" %>

