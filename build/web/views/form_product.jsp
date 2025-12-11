<%@ page import="models.Product" %>
    <jsp:useBean id="product" class="models.Product" scope="request" />
    <% String base=request.getContextPath(); %>
        <% boolean editing=(product !=null && product.getId()> 0);
            String error = (String) request.getAttribute("error"); // tampilkan error validasi dari servlet
            %>
            <%@page contentType="text/html" pageEncoding="UTF-8" %>
                <!DOCTYPE html>
                <html lang="id">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>
                        <%= editing ? "Edit" : "Tambah" %> Produk
                    </title>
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
                            max-width: 600px;
                            margin: 0 auto;
                        }

                        .card {
                            background: rgba(255, 255, 255, 0.95);
                            padding: 40px;
                            border-radius: 16px;
                            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                        }

                        h1 {
                            color: #2f356d;
                            font-size: 2em;
                            margin-bottom: 10px;
                            text-align: center;
                        }

                        .form-subtitle {
                            text-align: center;
                            color: #3f51b5;
                            margin-bottom: 30px;
                            font-size: 1.1em;
                        }

                        .error {
                            background: #ffebee;
                            color: #c62828;
                            padding: 12px 20px;
                            border-radius: 8px;
                            margin-bottom: 20px;
                            border-left: 4px solid #c62828;
                        }

                        .form-group {
                            margin-bottom: 20px;
                        }

                        label {
                            display: block;
                            margin-bottom: 8px;
                            color: #2f356d;
                            font-weight: 500;
                        }

                        input,
                        textarea {
                            width: 100%;
                            padding: 14px 16px;
                            border: 2px solid #e8eaf6;
                            border-radius: 8px;
                            font-size: 1em;
                            font-family: inherit;
                            transition: all 0.3s ease;
                        }

                        input:focus,
                        textarea:focus {
                            outline: none;
                            border-color: #2f356d;
                            box-shadow: 0 0 0 3px rgba(26, 35, 126, 0.1);
                        }

                        textarea {
                            resize: vertical;
                            min-height: 100px;
                        }

                        .button-group {
                            margin-top: 30px;
                            display: flex;
                            gap: 12px;
                        }

                        button {
                            flex: 1;
                            padding: 14px 24px;
                            background: #2f356d;
                            color: white;
                            border: none;
                            border-radius: 8px;
                            font-size: 1em;
                            font-weight: 500;
                            cursor: pointer;
                            transition: all 0.3s ease;
                        }

                        button:hover {
                            background: #283593;
                        }

                        .nav-links {
                            margin-top: 20px;
                            text-align: center;
                            padding-top: 20px;
                            border-top: 1px solid #e8eaf6;
                        }

                        .nav-link {
                            color: #3f51b5;
                            text-decoration: none;
                            margin: 0 10px;
                            transition: all 0.2s ease;
                        }

                        .nav-link:hover {
                            color: #2f356d;
                            text-decoration: underline;
                        }
                    </style>
                </head>

                <body>
                    <div class="container">
                        <div class="card">
                            <h1>
                                <%= editing ? "Edit" : "Tambah" %> Produk
                            </h1>
                            <p class="form-subtitle">
                                <%= editing ? "Update informasi produk" : "Tambahkan produk baru ke katalog" %>
                            </p>

                            <% if (error !=null) { %>
                                <div class="error">
                                    <%= error %>
                                </div>
                                <% } %>

                                    <form method="post" action="<%= base %>/product">
                                        <input type="hidden" name="menu" value="<%= editing ? " edit" : "add" %>"/>
                                        <% if (editing) { %>
                                            <input type="hidden" name="id" value="<%= product.getId() %>" />
                                            <% } %>

                                                <div class="form-group">
                                                    <label>Nama Produk</label>
                                                    <input type="text" name="name"
                                                        value="<%= editing && product.getName()!=null ? product.getName() : "" %>"
                                                        placeholder="Masukkan nama produk" required />
                                                </div>

                                                <div class="form-group">
                                                    <label>Kategori</label>
                                                    <input type="text" name="category"
                                                        value="<%= editing && product.getCategory()!=null ? product.getCategory() : "" %>"
                                                        placeholder="Masukkan kategori produk" required />
                                                </div>

                                                <div class="form-group">
                                                    <label>Harga (Rp)</label>
                                                    <input type="number" step="0.01" name="price"
                                                        value="<%= editing ? product.getPrice() : "" %>"
                                                        placeholder="Masukkan harga" required />
                                                </div>

                                                <div class="form-group">
                                                    <label>Stock</label>
                                                    <input type="number" name="stock"
                                                        value="<%= editing ? product.getStock() : "" %>"
                                                        placeholder="Masukkan jumlah stock" required />
                                                </div>

                                                <div class="form-group">
                                                    <label>Deskripsi</label>
                                                    <textarea name="description"
                                                        placeholder="Masukkan deskripsi produk"><%= editing && product.getDescription()!=null ? product.getDescription() : "" %></textarea>
                                                </div>

                                                <div class="button-group">
                                                    <button type="submit">
                                                        <%= editing ? "Simpan Perubahan" : "Tambah Produk" %>
                                                    </button>
                                                </div>
                                    </form>

                                    <div class="nav-links">
                                        <a href="<%= base %>/product?menu=list" class="nav-link">Kembali ke List</a>
                                        <span style="color: #e8eaf6;">|</span>
                                        <a href="<%= base %>/home" class="nav-link">Home</a>
                                    </div>
                        </div>
                    </div>
                </body>

                </html>