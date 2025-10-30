<%-- 
    Document   : error
    Created on : 10/07/2024, 1:18:39 p. m.
    Author     : milto
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error de Login</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f5f5f5;
                margin: 0;
                padding: 20px;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }
            
            .error-container {
                background-color: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                text-align: center;
                max-width: 400px;
                width: 100%;
            }
            
            .error-icon {
                font-size: 48px;
                color: #d32f2f;
                margin-bottom: 15px;
            }
            
            .error-title {
                color: #d32f2f;
                font-size: 24px;
                margin-bottom: 10px;
            }
            
            .error-message {
                color: #666;
                margin-bottom: 20px;
                font-size: 16px;
            }
            
            .btn-volver {
                background-color: #2E7D32;
                color: white;
                border: none;
                padding: 12px 24px;
                border-radius: 4px;
                cursor: pointer;
                font-size: 16px;
                text-decoration: none;
                display: inline-block;
                transition: background-color 0.3s;
            }
            
            .btn-volver:hover {
                background-color: #1B5E20;
            }
            
            .credentials-info {
                background-color: #e8f5e8;
                padding: 15px;
                border-radius: 4px;
                margin-top: 20px;
                font-size: 14px;
                color: #2E7D32;
                border: 1px solid #c8e6c9;
            }
        </style>
    </head>
    <body>
        <div class="error-container">
            <div class="error-icon">❌</div>
            <h1 class="error-title">Error de Autenticación</h1>
            
            <div class="error-message">
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null) {
                        out.print(error);
                    } else {
                        out.print("Usuario o contraseña incorrectos");
                    }
                %>
            </div>
            
            <a href="index.html" class="btn-volver">Volver al Login</a>
            
            </div>
    </body>
</html>
