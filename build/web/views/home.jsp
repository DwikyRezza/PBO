<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% String base=request.getContextPath(); %>
        <!DOCTYPE html>
        <html lang="id">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Home - MVC Product App</title>
            <style>
                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                    background: #2f356d;
                    min-height: 100vh;
                    padding: 40px 20px;
                }

                .container {
                    max-width: 800px;
                    margin: 0 auto;
                }

                .header {
                    background: rgba(255, 255, 255, 0.95);
                    padding: 40px;
                    border-radius: 16px;
                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                    margin-bottom: 30px;
                    text-align: center;
                }

                h1 {
                    color: #2f356d;
                    font-size: 2.5em;
                    margin-bottom: 10px;
                }

                .subtitle {
                    color: #3f51b5;
                    font-size: 1.1em;
                }

                .menu-section {
                    background: rgba(255, 255, 255, 0.95);
                    padding: 30px;
                    border-radius: 16px;
                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                    margin-bottom: 30px;
                }

                .menu-section h2 {
                    color: #2f356d;
                    margin-bottom: 20px;
                    font-size: 1.5em;
                }

                .menu-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                    gap: 15px;
                    margin-bottom: 0;
                }

                .menu-item {
                    background: #2f356d;
                    color: white;
                    padding: 16px 20px;
                    border-radius: 8px;
                    text-decoration: none;
                    display: block;
                    transition: background 0.2s ease;
                    text-align: left;
                    font-weight: 500;
                }

                .menu-item:hover {
                    background: #283593;
                }

                .search-section {
                    background: rgba(255, 255, 255, 0.95);
                    padding: 30px;
                    border-radius: 16px;
                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                }

                .search-section h2 {
                    color: #2f356d;
                    margin-bottom: 20px;
                    font-size: 1.5em;
                }

                .search-form {
                    display: flex;
                    gap: 10px;
                }

                .search-input {
                    flex: 1;
                    padding: 14px 20px;
                    border: 2px solid #e8eaf6;
                    border-radius: 8px;
                    font-size: 1em;
                    transition: all 0.3s ease;
                }

                .search-input:focus {
                    outline: none;
                    border-color: #2f356d;
                }

                .search-button {
                    padding: 14px 24px;
                    background: #2f356d;
                    color: white;
                    border: none;
                    border-radius: 8px;
                    font-size: 0.95em;
                    font-weight: 500;
                    cursor: pointer;
                    transition: all 0.3s ease;
                }

                .search-button:hover {
                    background: #283593;
                }
            </style>
        </head>

        <body>
            <div class="container">
                <div class="header">
                    <h1>Product Management System</h1>
                    <p class="subtitle">Kelola produk Anda dengan mudah</p>
                </div>

                <div class="menu-section">
                    <h2>Menu Utama</h2>
                    <div class="menu-grid">
                        <a href="<%= base %>/product?menu=list" class="menu-item">
                            Lihat Daftar Produk
                        </a>
                        <a href="<%= base %>/product?menu=add" class="menu-item">
                            Tambah Produk
                        </a>

                    </div>
                </div>

                <div class="search-section">
                    <h2>Cari Product</h2>
                    <form method="get" action="<%= base %>/product" class="search-form">
                        <input type="hidden" name="menu" value="search" />
                        <input type="text" name="keyword" placeholder="Cari nama atau kategori produk..."
                            class="search-input" />
                        <button type="submit" class="search-button">Cari</button>
                    </form>
                </div>
            </div>
        </body>

        </html>