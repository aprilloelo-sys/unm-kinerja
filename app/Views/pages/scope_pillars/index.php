<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Pemetaan Pilar</h3>

        <a href="<?= site_url('scope-pillars/create') ?>" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Tambah Pemetaan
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
                    <th>Kode Unit</th>
                    <th>Nama Unit</th>
                    <th>Jenis Unit</th>
                    <th>Kode Pilar</th>
                    <th>Nama Pilar</th>
                    <th>Fokus Strategis</th>
                    <th>Aksi</th>
                </tr>
            </thead>

            <tbody>

                <?php if (!empty($scopePillars)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($scopePillars as $scope): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <?= esc($scope['unit_code']) ?>
                            </td>

                            <td>
                                <?= esc($scope['unit_name']) ?>
                            </td>

                            <td>
                                <?= esc($scope['unit_type']) ?>
                            </td>

                            <td>
                                <span class="badge text-bg-primary">
                                    <?= esc($scope['pillar_code']) ?>
                                </span>
                            </td>

                            <td>
                                <?= esc($scope['pillar_name']) ?>
                            </td>

                            <td>
                                <?= esc($scope['strategic_focus'] ?? '-') ?>
                            </td>

                            <td>
                                <div class="d-flex gap-1">

                                    <!-- TOMBOL EDIT -->
                                    <a
                                        href="<?= site_url('scope-pillars/' . $scope['scope_pillar_id'] . '/edit') ?>"
                                        class="btn btn-warning btn-sm"
                                    >
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>

                                    <!-- TOMBOL HAPUS -->
                                    <form
                                        action="<?= site_url('scope-pillars/' . $scope['scope_pillar_id'] . '/delete') ?>"
                                        method="post"
                                        onsubmit="return confirm('Apakah kamu yakin ingin menghapus pemetaan pilar ini?')"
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
                        <td colspan="8" class="text-center">
                            Belum ada data pemetaan pilar.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>

<?= $this->endSection() ?>