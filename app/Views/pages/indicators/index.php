<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Indikator Kinerja</h3>

        <a href="<?= site_url('indicators/create') ?>" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Tambah Indikator
        </a>
    </div>

    <?php if (session()->getFlashdata('success')): ?>
        <div class="alert alert-success mx-3 mt-3">
            <?= esc(session()->getFlashdata('success')) ?>
        </div>
    <?php endif; ?>

    <?php if (session()->getFlashdata('error')): ?>
        <div class="alert alert-warning mx-3 mt-3">
            <?= esc(session()->getFlashdata('error')) ?>
        </div>
    <?php endif; ?>

    <div class="card-body table-responsive">

        <table class="table table-bordered table-striped">
            <thead>
                <tr>
                    <th>No</th>
                    <th>Kode Indikator</th>
                    <th>Nama Indikator</th>
                    <th>Unit Organisasi</th>
                    <th>Pilar</th>
                    <th>Satuan</th>
                    <th>Jenis Pengukuran</th>
                    <th>Agregasi Tahunan</th>
                    <th>Arah Penilaian</th>
                    <th>Status</th>
                    <th>Aksi</th>
                </tr>
            </thead>

            <tbody>

                <?php if (!empty($indicators)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($indicators as $indicator): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <span class="badge text-bg-primary">
                                    <?= esc($indicator['indicator_code']) ?>
                                </span>
                            </td>

                            <td>
                                <?= esc($indicator['indicator_name']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['unit_name']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['pillar_code']) ?>
                                -
                                <?= esc($indicator['pillar_name']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['unit_label']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['measurement_type']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['annual_aggregation']) ?>
                            </td>

                            <td>
                                <?= esc($indicator['direction']) ?>
                            </td>

                            <td>
                                <?php if ($indicator['is_active']): ?>
                                    <span class="badge text-bg-success">
                                        Aktif
                                    </span>
                                <?php else: ?>
                                    <span class="badge text-bg-secondary">
                                        Tidak Aktif
                                    </span>
                                <?php endif; ?>
                            </td>

                            <td>
                                <div class="d-flex gap-1">

                                    <!-- TOMBOL EDIT -->
                                    <a
                                        href="<?= site_url('indicators/' . $indicator['indicator_id'] . '/edit') ?>"
                                        class="btn btn-warning btn-sm"
                                    >
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>

                                    <!-- TOMBOL HAPUS -->
                                    <form
                                        action="<?= site_url('indicators/' . $indicator['indicator_id'] . '/delete') ?>"
                                        method="post"
                                        onsubmit="return confirm('Apakah kamu yakin ingin menghapus indikator ini?')"
                                    >

                                        <?= csrf_field() ?>

                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="bi bi-trash"></i>
                                            Hapus
                                        </button>

                                    </form>

                                </div>
                            </td>
                        </tr>

                    <?php endforeach; ?>

                <?php else: ?>

                    <tr>
                        <td colspan="11" class="text-center">
                            Belum ada data indikator kinerja.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>

<?= $this->endSection() ?>