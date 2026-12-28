<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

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
        <p>
            Sistem ini digunakan untuk mengelola data organisasi,
            pilar kinerja, indikator, target, dan hasil pengukuran
            kinerja universitas.
        </p>
    </div>
</div>

<?= $this->endSection() ?>