<%-- 
    Document   : FAprofile
    Created on : Apr 11, 2021, 6:23:32 PM
    Author     : Admin
--%>

<%@page import="dao.admindao"%>
<%@page import="java.util.List"%>
<%@page import="bean.department"%>
<%@page import="bean.department"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html>

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <meta name="description" content="Start your development with a Dashboard for Bootstrap 4.">
  <meta name="author" content="Creative Tim">
  <title>E attendance-Admin</title>
  <!-- Favicon -->
  <link rel="icon" href="../assets/img/brand/favicon.png" type="image/png">
  <!-- Fonts -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Open+Sans:300,400,600,700">
  <!-- Icons -->
  <link rel="stylesheet" href="assets1/vendor/nucleo/css/nucleo.css" type="text/css">
  <link rel="stylesheet" href="assets1/vendor/@fortawesome/fontawesome-free/css/all.min.css" type="text/css">
  <!-- Argon CSS -->
  <link rel="stylesheet" href="assets1/css/argon.css?v=1.2.0" type="text/css">
</head>

<body>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%> 
 
 <nav class="sidenav navbar navbar-vertical  fixed-left  navbar-expand-xs navbar-light bg-white" id="sidenav-main">
    <div class="scrollbar-inner">
      <!-- Brand -->
      <div class="sidenav-header  align-items-center">
        <a class="navbar-brand" href="javascript:void(0)">
          <div class="text-primary display-5">E attendance</div>   <div class="text-primary display-4">Admin</div>
        </a>
      </div>
      <div class="navbar-inner">
        <!-- Collapse -->
        <div class="collapse navbar-collapse" id="sidenav-collapse-main">
          <!-- Nav items -->
          <ul class="navbar-nav">
            <li class="nav-item">
              <a class="nav-link" href="dashboard.jsp">
                <i class="ni ni-tv-2 text-primary"></i>
                <span class="nav-link-text">Dashboard</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="faculties.jsp">
                <i class="ni ni-planet text-orange"></i>
                <span class="nav-link-text">Faculties</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="students.jsp">
                <i class="ni ni-pin-3 text-primary"></i>
                <span class="nav-link-text">Students</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="departments.jsp">
                <i class="ni ni-single-02 text-yellow"></i>
                <span class="nav-link-text">Departments</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link active" href="subjects.jsp">
                <i class="ni ni-bullet-list-67 text-default"></i>
                <span class="nav-link-text">Subjects</span>
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="reports.jsp">
                <i class="ni ni-send text-dark"></i>
                <span class="nav-link-text">Reports</span>
              </a>
            </li>
          </ul>
          <!-- Divider -->
          <hr class="my-3">
          <!-- Heading -->
       
         
        </div>
      </div>
    </div>
  </nav>
  <!-- Main content -->
  <div class="main-content" id="panel">
    <!-- Topnav -->
  
    <!-- Header -->
    <!-- Header -->
    <div class="header bg-primary pb-6">
      <div class="container-fluid">
        <div class="header-body">
          <div class="row align-items-center py-4">
            <div class="col-lg-6 col-7">
              
<!--              <nav aria-label="breadcrumb" class="d-none d-md-inline-block ml-md-4">
                <ol class="breadcrumb breadcrumb-links breadcrumb-dark text-primary bg-white font-weight-bold">
                 Add Workdays 
                </ol>
              </nav>-->
            </div>
            <div class="col-lg-6 col-5 text-right">
              <a href="#" class="btn btn-sm btn-neutral">Logout</a>

            </div>
          </div>
        </div>
      </div>
    </div>
    <!-- Page content -->
    <div class="container-fluid mt--6" >
      <div class="row">
       
        <div class="col-xl-12 order-xl-1">
          <div class="card">
            <div class="card-header">
              <div class="row align-items-center">
                <div class="col-8">
                  <h3 class="mb-0">Add Student </h3>
                </div>
                <div class="col-4 text-right">
<!--                  <a href="#!" class="btn btn-sm btn-primary">Settings</a>-->
                </div>
              </div>
            </div>
               <%
                List<department> list=admindao.DepartmentInfo();
                request.setAttribute("list",list);
                %>
            <div class="card-body">
               <form action="Student?action=register" method="post">
                <h6 class="heading-small text-muted mb-4">Student information</h6>
                <div class="pl-lg-4">
                  <div class="row">
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-username">Name</label>
                        <input type="text" name="name" class="form-control"  value="">
                      </div>
                    </div>
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-email">Date of Birth</label>
                        <input type="date" name="date" class="form-control">
                      </div>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-first-name">Department</label>
                        <select name="dept" class="form-control">
                              <c:forEach items="${list}" var="d" varStatus='i'>
                                  <option value="${d.getName()} ${d.getBranch()}">${d.getName()} &nbsp;&nbsp;${d.getBranch()}</option>
                              </c:forEach>
                        </select>
                      </div>
                    </div>
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-last-name">Semester</label>
                        <select name="semester" class="form-control">
                            <option value="I">I</option>
                              <option value="II">II</option>
                                <option value="III">III</option>
                                  <option value="IV">IV</option>
                                    <option value="V">V</option>
                                      <option value="VI">VI</option>
                        </select>
                      </div>
                    </div>
                  </div>
                </div>
                <hr class="my-4" />
                <!-- Address -->
                <h6 class="heading-small text-muted mb-4">Contact information</h6>
                <div class="pl-lg-4">
                  <div class="row">
                    <div class="col-md-12">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-address">Address</label>
                        <input type="text" name="address" class="form-control"  value="" >
                      </div>
                    </div>
                  </div>
                  <div class="row">
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-city">Contact number</label>
                        <input type="text" name="phone" class="form-control"  value="">
                      </div>
                    </div>
                    <div class="col-lg-6">
                      <div class="form-group">
                        <label class="form-control-label text-primary" for="input-city">Mailing Address</label>
                        <input type="text" name="mail" class="form-control"  value="">
                      </div>
                    </div>
                   
                  </div>
                </div>
              
                
               
                <hr>
               <input type="submit" class="btn btn-lg btn-primary" value="ADD STUDENT">
              </form>
            </div>
          </div>
        </div>
      </div>
      <!-- Footer -->
      <footer class="footer pt-0">
        <div class="row align-items-center justify-content-lg-between">
          <div class="col-lg-6">
            <div class="copyright text-center  text-lg-left  text-muted">
              &copy; 2021 <a href="https://www.creative-tim.com" class="font-weight-bold ml-1" target="_blank">E attendance</a>
            </div>
          </div>
       
        </div>
      </footer>
    </div>
  </div>
  <!-- Argon Scripts -->
  <!-- Core -->
  <script src="assets1/vendor/jquery/dist/jquery.min.js"></script>
  <script src="assets1/vendor/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
  <script src="assets1/vendor/js-cookie/js.cookie.js"></script>
  <script src="assets1/vendor/jquery.scrollbar/jquery.scrollbar.min.js"></script>
  <script src="assets1/vendor/jquery-scroll-lock/dist/jquery-scrollLock.min.js"></script>
  <!-- Argon JS -->
  <script src="assets1/js/argon.js?v=1.2.0"></script>
</body>

</html>
