<%-- 
    Document   : somadorJSP
    Created on : 7 de nov. de 2025, 19:56:10
    Author     : belmo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!HTTPsession session = request.getSession()>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
     
        <%Integer contaAcesso = (Integer)session.getAttribute("acesso");
            if (contaAcesso != null){
                session.setAttribute("acesso", (contaAcesso + 1));
            }
            else {
                session.setAttribute("acesso", 1);
            } %>
            
        <h1>SomadorJSP</h1>
        <form action="somadorJSP.jsp" method ="POST">
            <input type ="text" name ="ini" placeholder ="inicio"><br>
            <input type ="text" name ="fim" placeholder ="fim"><br><br>
            <input type ="submit">  <br><br>
            Acessos: <%=request.getAttribute("acesso")%>
            
        </form><br>
        
        <% String inicio = request.getParameter("ini"); 
           String fim = request.getParameter("fim");
           Integer s=0;
           Integer e=0;
           Integer sum=0;
            
            if (inicio != null && fim != null){
                s = Integer.parseInt(inicio);
                e = Integer.parseInt(fim);
                sum=0;
                for (int i = s; i <= e; i++){
                    sum = sum + i;
                } 
            }
        %>
        
        A soma de <%=s %> ate <%=e %> e igual a <%=sum %>
    
</html>
