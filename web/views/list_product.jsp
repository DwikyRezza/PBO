<%@ page import="java.util.List" %>
    <%@ page import="models.Product" %>
        <% String base=request.getContextPath(); %>
            <% List<Product> products = (List<Product>) request.getAttribute("products");
                    String message = (String) request.getAttribute("message");
                    String keyword = (String) request.getAttribute("keyword");
                    %>
                    <%@page contentType="text/html" pageEncoding="UTF-8" %>
                        <!DOCTYPE html>
                        <html lang="id">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Daftar Produk</title>
                            <style>
                                * {
                                    margin: 0;
                                    padding: 0;
                                    box-sizing: border-box;
                                }

                                body {
                                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                                    background: linear-gradient(135deg, #2f356d 0%, #283593 100%);
                                    min-height: 100vh;
                                    padding: 40px 20px;
                                }

                                .container {
                                    max-width: 1200px;
                                    margin: 0 auto;
                                }

                                .header {
                                    background: rgba(255, 255, 255, 0.95);
                                    padding: 30px;
                                    border-radius: 16px;
                                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                                    margin-bottom: 30px;
                                }

                                h1 {
                                    color: #2f356d;
                                    font-size: 2em;
                                    margin-bottom: 15px;
                                }

                                .message {
                                    background: #e3f2fd;
                                    color: #2f356d;
                                    padding: 12px 20px;
                                    border-radius: 8px;
                                    margin-bottom: 20px;
                                    border-left: 4px solid #2f356d;
                                }

                                .toolbar {
                                    display: flex;
                                    gap: 12px;
                                    align-items: center;
                                    flex-wrap: wrap;
                                }

                                .search-form {
                                    display: flex;
                                    gap: 8px;
                                    flex: 1;
                                    min-width: 300px;
                                }

                                .search-input {
                                    flex: 1;
                                    padding: 12px 16px;
                                    border: 2px solid #e8eaf6;
                                    border-radius: 8px;
                                    font-size: 0.95em;
                                }

                                .search-input:focus {
                                    outline: none;
                                    border-color: #2f356d;
                                }

                                .button {
                                    padding: 12px 24px;
                                    background: #2f356d;
                                    color: white;
                                    text-decoration: none;
                                    border: none;
                                    border-radius: 8px;
                                    font-weight: 500;
                                    cursor: pointer;
                                    transition: all 0.3s ease;
                                    display: inline-block;
                                    font-size: 0.95em;
                                }

                                .button:hover {
                                    background: #283593;
                                }

                                .button-secondary {
                                    background: #3f51b5;
                                }

                                .button-secondary:hover {
                                    background: #5c6bc0;
                                }

                                .table-container {
                                    background: rgba(255, 255, 255, 0.95);
                                    padding: 30px;
                                    border-radius: 16px;
                                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                                    overflow-x: auto;
                                }

                                table {
                                    width: 100%;
                                    border-collapse: collapse;
                                }

                                th {
                                    background: #2f356d;
                                    color: white;
                                    padding: 16px;
                                    text-align: left;
                                    font-weight: 600;
                                    text-transform: uppercase;
                                    font-size: 0.85em;
                                    letter-spacing: 0.5px;
                                }

                                td {
                                    padding: 16px;
                                    border-bottom: 1px solid #e8eaf6;
                                }

                                tr:hover {
                                    background: #f5f5f5;
                                }

                                .actions {
                                    display: flex;
                                    gap: 8px;
                                }

                                .action-link {
                                    padding: 8px 16px;
                                    background: #3f51b5;
                                    color: white;
                                    text-decoration: none;
                                    border-radius: 6px;
                                    font-size: 0.9em;
                                    transition: all 0.2s ease;
                                }

                                .action-link:hover {
                                    background: #5c6bc0;
                                }

                                .delete-btn {
                                    padding: 8px 16px;
                                    background: #2f356d;
                                    color: white;
                                    border: none;
                                    border-radius: 6px;
                                    cursor: pointer;
                                    font-size: 0.9em;
                                    transition: all 0.2s ease;
                                }

                                .delete-btn:hover {
                                    background: #000051;
                                }
                            </style>
                        </head>

                        <body>
                            <div class="container">
                                <div class="header">
                                    <h1>Daftar Produk</h1>
                                    <% if (message !=null) { %>
                                        <p class="message">
                                            <%= message %>
                                        </p>
                                        <% } %>

                                            <div class="toolbar">
                                                <form method="get" action="<%= base %>/product" class="search-form">
                                                    <input type="hidden" name="menu" value="search" />
                                                    <input type="text" name="keyword" class="search-input"
                                                        value="<%= keyword != null ? keyword : "" %>"
                                                        placeholder="Cari nama atau kategori produk..." />
                                                    <button type="submit" class="button">Cari</button>
                                                </form>

                                                <a class="button" href="<%= base %>/product?menu=add">Tambah Produk</a>
                                                <a class="button button-secondary" href="<%= base %>/home">Home</a>
                                            </div>
                                </div>

                                <div class="table-container">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Nama</th>
                                                <th>Kategori</th>
                                                <th>Harga</th>
                                                <th>Stock</th>
                                                <th>Deskripsi</th>
                                                <th></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (products !=null && !products.isEmpty()) { for (Product pr : products)
                                                { %>
                                                <tr>
                                                    <td>
                                                        <%= pr.getId() %>
                                                    </td>
                                                    <td>
                                                        <%= pr.getName() %>
                                                    </td>
                                                    <td>
                                                        <%= pr.getCategory() %>
                                                    </td>
                                                    <td>Rp <%= String.format("%,.0f", pr.getPrice()) %>
                                                    </td>
                                                    <td>
                                                        <%= pr.getStock() %>
                                                    </td>
                                                    <td>
                                                        <%= pr.getDescription() %>
                                                    </td>
                                                    <td>
                                                        <div class="actions">
                                                            <a href="<%= base %>/product?menu=edit&id=<%= pr.getId() %>"
                                                                class="action-link">Edit</a>
                                                            <form method="post" action="<%= base %>/product"
                                                                style="display:inline;"
                                                                onsubmit="return confirm('Hapus produk ini?')">
                                                                <input type="hidden" name="menu" value="delete" />
                                                                <input type="hidden" name="id"
                                                                    value="<%= pr.getId() %>" />
                                                                <button class="delete-btn" type="submit">Hapus</button>
                                                            </form>
                                                        </div>
                                                    </td>
                                                </tr>
                                                <% } } else { %>
                                                    <tr>
                                                        <td colspan="7"
                                                            style="text-align: center; padding: 40px; color: #666;">
                                                            Tidak ada data produk
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </body>

                        </html>