<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("usuario") == null){
        response.sendRedirect("index.html");
        return;
    }
    String usuario = (String) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <title>Panel de Usuario</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;700&display=swap"
      rel="stylesheet"
    />
    <script src="https://cdn.tailwindcss.com?plugins=forms,typography"></script>
    <style>
      body {
        font-family: 'Manrope', sans-serif;
      }
    </style>
  </head>
  <body class="bg-slate-100 min-h-screen flex items-center justify-center">
    <div class="bg-white p-8 rounded-xl shadow-md w-full max-w-2xl text-center">
      <h1 class="text-2xl font-bold text-[#0d141c] mb-4">Bienvenido, <%= usuario %> 👋</h1>
      <p class="text-gray-700 mb-6">Has iniciado sesión correctamente.</p>

      <table class="min-w-full divide-y divide-gray-200 mt-4">
        <thead class="bg-gray-100">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tipo</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Nombre</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr>
            <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900">Usuario</td>
            <td class="px-6 py-4 whitespace-nowrap"><%= usuario %></td>
          </tr>
        </tbody>
      </table>

      <div class="mt-6 flex flex-col sm:flex-row justify-center gap-4">
        <a href="panelcontrolindex.html" class="inline-block bg-[#0b79ee] text-white font-bold py-2 px-6 rounded-full hover:bg-blue-700 transition">
          Continuar al Panel de Control
        </a>
        <a href="index.html" class="inline-block bg-[#0b79ee] text-white font-bold py-2 px-6 rounded-full hover:bg-blue-700 transition">
          Cerrar sesión
        </a>
      </div>
    </div>
  </body>
</html>


