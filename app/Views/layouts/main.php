<?php

$enabledModulesConfig = (string) env('app.enabledModules', 'all');

$enabledModules = array_filter(
    array_map('trim', explode(',', $enabledModulesConfig))
);

$showModule = static function (string $module) use ($enabledModules): bool {
    return in_array('all', $enabledModules, true)
        || in_array($module, $enabledModules, true);
};

$showGroup = static function (array $modules) use ($enabledModules): bool {
    return in_array('all', $enabledModules, true)
        || count(array_intersect($modules, $enabledModules)) > 0;
};

?>

<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $title ?? 'UNM Kinerja' ?></title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.2/font/bootstrap-icons.min.css">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.17.1/styles/overlayscrollbars.min.css">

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
                    <a class="nav-link" data-lte-toggle="sidebar" href="#">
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

                    <!-- Dashboard -->
                    <li class="nav-item">
                        <a href="/"
                        class="nav-link <?= ($activeMenu ?? '') === 'dashboard' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-speedometer2"></i>
                            <p>Dashboard</p>

                        </a>
                    </li>


                    <!-- MASTER DATA -->
                    <?php if ($showGroup([
                        'org_units',
                        'pillars',
                        'scope_pillars',
                        'indicators',
                        'indicator_alignments',
                        'indicator_responsibilities',
                        'reporting_periods'
                    ])): ?>

                    <li class="nav-header">MASTER DATA</li>

                    <?php endif; ?>


                    <!-- 1. Unit Organisasi -->
                    <?php if ($showModule('org_units')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('org-units') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'org_units' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-diagram-3"></i>
                            <p>Unit Organisasi</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 2. Pilar Kinerja -->
                    <?php if ($showModule('pillars')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('pillars') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'pillars' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-flag"></i>
                            <p>Pilar Kinerja</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 3. Pemetaan Pilar -->
                    <?php if ($showModule('scope_pillars')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('scope-pillars') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'scope_pillars' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-diagram-2"></i>
                            <p>Pemetaan Pilar</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 4. Indikator Kinerja -->
                    <?php if ($showModule('indicators')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('indicators') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicators' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-speedometer2"></i>
                            <p>Indikator Kinerja</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 5. Pemetaan Indikator -->
                    <?php if ($showModule('indicator_alignments')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-alignments') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_alignments' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-diagram-3"></i>
                            <p>Pemetaan Indikator</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 6. Penanggung Jawab Indikator -->
                    <?php if ($showModule('indicator_responsibilities')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-responsibilities') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_responsibilities' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-person-check"></i>
                            <p>Penanggung Jawab Indikator</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 7. Periode Pelaporan -->
                    <?php if ($showModule('reporting_periods')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('reporting-periods') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'reporting_periods' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-calendar-range"></i>
                            <p>Periode Pelaporan</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- PENGELOLAAN KINERJA -->
                    <?php if ($showGroup([
                        'indicator_targets',
                        'indicator_measurements',
                        'measurement_evidence'
                    ])): ?>

                    <li class="nav-header">PENGELOLAAN KINERJA</li>

                    <?php endif; ?>


                    <!-- 8. Target Indikator -->
                    <?php if ($showModule('indicator_targets')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-targets') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_targets' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-bullseye"></i>
                            <p>Target Indikator</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 9. Realisasi Indikator -->
                    <?php if ($showModule('indicator_measurements')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-measurements') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_measurements' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-clipboard-data"></i>
                            <p>Realisasi Indikator</p>

                        </a>
                    </li>

                    <?php endif; ?>


                    <!-- 10. Bukti Pengukuran -->
                    <?php if ($showModule('measurement_evidence')): ?>

                    <li class="nav-item">
                        <a href="<?= base_url('measurement-evidence') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'measurement_evidence' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-file-earmark-check"></i>
                            <p>Bukti Pengukuran</p>

                        </a>
                    </li>

                    <?php endif; ?>

                    <li class="nav-header">MASTER DATA</li>

                    <!-- Unit Organisasi -->
                    <li class="nav-item">
                        <a href="<?= base_url('org-units') ?>"
                           class="nav-link <?= ($activeMenu ?? '') === 'org_units' ? 'active' : '' ?>">
                            <i class="nav-icon bi bi-diagram-3"></i>
                            <p>Unit Organisasi</p>
                        </a>
                    </li>


                    <!-- Pilar Kinerja -->
                    <li class="nav-item">
                        <a href="<?= base_url('pillars') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'pillars' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-flag"></i>
                            <p>Pilar Kinerja</p>

                        </a>
                    </li>

                    <!-- Pemetaan Pilar -->
                    <li class="nav-item">
                        <a href="<?= base_url('scope-pillars') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'scope_pillars' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-diagram-2"></i>
                            <p>Pemetaan Pilar</p>

                        </a>
                    </li>

                    <!-- Indikator Kinerja -->
                    <li class="nav-item">
                        <a href="<?= base_url('indicators') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicators' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-speedometer2"></i>
                            <p>Indikator Kinerja</p>

                        </a>
                    </li>

                    <!-- Pemetaan Indikator -->
                    <li class="nav-item">
                        <a href="<?= base_url('indicator-alignments') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_alignments' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-diagram-3"></i>
                            <p>Pemetaan Indikator</p>

                        </a>
                    </li>

                    <!-- Penanggung Jawab Indikator -->
                    <li class="nav-item">
                        <a href="<?= base_url('indicator-responsibilities') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_responsibilities' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-person-check"></i>
                            <p>Penanggung Jawab Indikator</p>

                        </a>
                    </li>

                    <!-- Periode Pelaporan -->
                    <li class="nav-item">
                        <a href="<?= base_url('reporting-periods') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'reporting_periods' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-calendar-range"></i>
                            <p>Periode Pelaporan</p>

                        </a>
                    </li>

                    <li class="nav-header">PENGELOLAAN KINERJA</li>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-targets') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_targets' ? 'active' : '' ?>">
                            <i class="nav-icon bi bi-bullseye"></i>
                            <p>Target Indikator</p>
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="<?= base_url('indicator-measurements') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'indicator_measurements' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-clipboard-data"></i>
                            <p>Realisasi Indikator</p>

                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="<?= base_url('measurement-evidence') ?>"
                        class="nav-link <?= ($activeMenu ?? '') === 'measurement_evidence' ? 'active' : '' ?>">

                            <i class="nav-icon bi bi-file-earmark-check"></i>
                            <p>Bukti Pengukuran</p>

                        </a>
                    </li>

                </ul>
            </nav>
        </div>
    </aside>

    <!-- Content -->
    <main class="app-main">

        <div class="app-content-header">
            <div class="container-fluid">
                <h3 class="mb-0"><?= $pageTitle ?? 'Dashboard' ?></h3>
                <p class="text-secondary mb-0">
                    Sistem Informasi Manajemen Kinerja Universitas
                </p>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <?= $this->renderSection('content') ?>

            </div>
        </div>

    </main>

    <!-- Footer -->
    <footer class="app-footer">
        <strong>UNM Kinerja</strong> - Sistem Manajemen Kinerja Universitas
    </footer>

</div>

<!-- JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.17.1/browser/overlayscrollbars.browser.es6.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@4.10.5/dist/js/adminlte.min.js"></script>

</body>
</html>