<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Unit Organisasi</h3>

        <a href="<?= site_url('org-units/create') ?>" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Tambah Unit
        </a>
    </div>

    <!-- NOTIFIKASI BERHASIL -->
    <?php if (session()->getFlashdata('success')): ?>
        <div class="alert alert-success mx-3 mt-3">
            <?= esc(session()->getFlashdata('success')) ?>
        </div>
    <?php endif; ?>

    <!-- NOTIFIKASI GAGAL -->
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
                    <th>Kode</th>
                    <th>Nama Unit</th>
                    <th>Jenis Unit</th>
                    <th>Unit Induk</th>
                    <th>Status</th>
                    <th>Aksi</th>
                </tr>
            </thead>

            <tbody>
                <?php if (!empty($orgUnits)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($orgUnits as $unit): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <?= esc($unit['unit_code']) ?>
                            </td>

                            <td>
                                <?= esc($unit['unit_name']) ?>
                            </td>

                            <td>
                                <?= esc($unit['unit_type']) ?>
                            </td>

                            <td>
                                <?= esc($unit['parent_name'] ?? '-') ?>
                            </td>

                            <td>
                                <?php if ($unit['is_active']): ?>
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
                                <?php if ($unit['unit_type'] !== 'UNIVERSITY'): ?>

                                    <div class="d-flex gap-1">

                                        <!-- TOMBOL EDIT -->
                                        <a
                                            href="<?= site_url('org-units/' . $unit['org_unit_id'] . '/edit') ?>"
                                            class="btn btn-warning btn-sm"
                                        >
                                            <i class="bi bi-pencil-square"></i>
                                            Edit
                                        </a>

                                        <!-- TOMBOL HAPUS -->
                                        <form
                                            action="<?= site_url('org-units/' . $unit['org_unit_id'] . '/delete') ?>"
                                            method="post"
                                            onsubmit="return confirm('Apakah kamu yakin ingin menghapus unit ini?')"
                                        >

                                            <?= csrf_field() ?>

                                            <button type="submit" class="btn btn-danger btn-sm">
                                                <i class="bi bi-trash"></i>
                                                Hapus
                                            </button>

                                        </form>

                                    </div>

                                <?php else: ?>

                                    <span class="text-muted">-</span>

                                <?php endif; ?>
                            </td>
                        </tr>

                    <?php endforeach; ?>

                <?php else: ?>

                    <tr>
                        <td colspan="7" class="text-center">
                            Belum ada data unit organisasi.
                        </td>
                    </tr>

                <?php endif; ?>
            </tbody>

        </table>
    </div>
</div>
<?= $this->endSection() ?>