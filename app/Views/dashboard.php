<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>UNM Kinerja | Dashboard</title>

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.2/font/bootstrap-icons.min.css">

    <!-- OverlayScrollbars -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.17.1/styles/overlayscrollbars.min.css">

    <!-- AdminLTE 4 -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/admin-lte@4.10.5/dist/css/adminlte.min.css">
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

<div class="app-wrapper">

    <!-- Navbar -->
    <nav class="app-header navbar navbar-expand bg-body">
        <div class="container-fluid">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link" data-lte-toggle="sidebar" href="#" role="button">
                        <i class="bi bi-list"></i>
                    </a>
                </li>
                <li class="nav-item">
                    <span class="nav-link fw-bold">UNM Kinerja</span>
                </li>
            </ul>
        </div>
    </nav>

    <!-- Sidebar -->
    <aside class="app-sidebar bg-dark shadow" data-bs-theme="dark">

        <div class="sidebar-brand">
            <a href="/" class="brand-link">
                <span class="brand-text fw-light">UNM Kinerja</span>
            </a>
        </div>

        <div class="sidebar-wrapper">
            <nav class="mt-2">
                <ul class="nav sidebar-menu flex-column"
                    data-lte-toggle="treeview" role="menu">

                    <li class="nav-item">
                        <a href="/" class="nav-link active">
                            <i class="nav-icon bi bi-speedometer2"></i>
                            <p>Dashboard</p>
                        </a>
                    </li>

                    <li class="nav-header">MASTER DATA</li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-diagram-3"></i>
                            <p>Unit Organisasi</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-grid"></i>
                            <p>Pilar Kinerja</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-bullseye"></i>
                            <p>Indikator</p>
                        </a>
                    </li>

                    <li class="nav-header">PENGELOLAAN KINERJA</li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-calendar3"></i>
                            <p>Periode Pelaporan</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-flag"></i>
                            <p>Target Indikator</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-clipboard-data"></i>
                            <p>Pengukuran Kinerja</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="nav-icon bi bi-paperclip"></i>
                            <p>Bukti Pengukuran</p>
                        </a>
                    </li>

                </ul>
            </nav>
        </div>
    </aside>

    <!-- Main Content -->
    <main class="app-main">

        <div class="app-content-header">
            <div class="container-fluid">
                <h3 class="mb-0">Dashboard</h3>
                <p class="text-secondary mb-0">
                    Sistem Informasi Manajemen Kinerja Universitas
                </p>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="row">

                    <div class="col-lg-3 col-6">
                        <div class="small-box text-bg-primary">
                            <div class="inner">
                                <h3>10</h3>
                                <p>Total Tabel Database</p>
                            </div>
                            <div class="small-box-icon">
                                <i class="bi bi-database"></i>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-3 col-6">
                        <div class="small-box text-bg-success">
                            <div class="inner">
                                <h3>5</h3>
                                <p>Pilar Kinerja</p>
                            </div>
                            <div class="small-box-icon">
                                <i class="bi bi-grid"></i>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-3 col-6">
                        <div class="small-box text-bg-warning">
                            <div class="inner">
                                <h3>0</h3>
                                <p>Target Indikator</p>
                            </div>
                            <div class="small-box-icon">
                                <i class="bi bi-bullseye"></i>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-3 col-6">
                        <div class="small-box text-bg-danger">
                            <div class="inner">
                                <h3>0</h3>
                                <p>Pengukuran Kinerja</p>
                            </div>
                            <div class="small-box-icon">
                                <i class="bi bi-clipboard-data"></i>
                            </div>
                        </div>
                    </div>

                </div>

                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Selamat Datang</h3>
                    </div>

                    <div class="card-body">
                        <h5>UNM Kinerja Management System</h5>
                        <p class="mb-0">
                            Sistem ini digunakan untuk mengelola data organisasi,
                            pilar kinerja, indikator, target, dan hasil pengukuran
                            kinerja universitas.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="app-footer">
        <strong>UNM Kinerja</strong> - Sistem Manajemen Kinerja Universitas
    </footer>

</div>

<!-- JavaScript Dependencies -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.17.1/browser/overlayscrollbars.browser.es6.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@4.10.5/dist/js/adminlte.min.js"></script>

</body>
</html>