<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

        <div class="card-header">
        <h3 class="card-title">Data Target Indikator</h3>

        <div class="card-tools">
            <a href="<?= base_url('indicator-targets/create') ?>"
            class="btn btn-primary btn-sm">
                <i class="bi bi-plus-circle"></i> Tambah Target
            </a>
        </div>
</div>

    <div class="card-body">

        <?php if (session()->getFlashdata('success')): ?>
            <div class="alert alert-success">
                <?= session()->getFlashdata('success') ?>
            </div>
        <?php endif; ?>

        <?php if (session()->getFlashdata('error')): ?>
            <div class="alert alert-danger">
                <?= session()->getFlashdata('error') ?>
            </div>
        <?php endif; ?>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">
                <thead>
                    <tr>
                        <th>No.</th>
                        <th>Kode Indikator</th>
                        <th>Nama Indikator</th>
                        <th>Periode</th>
                        <th>Nilai Target</th>
                        <th>Catatan</th>
                        <th>Aksi</th>
                    </tr>
                </thead>

                <tbody>
                    <?php if (!empty($targets)): ?>

                        <?php $no = 1; ?>

                        <?php foreach ($targets as $target): ?>
                            <tr>
                                <td><?= $no++ ?></td>

                                <td>
                                    <?= esc($target['indicator_code']) ?>
                                </td>

                                <td>
                                    <?= esc($target['indicator_name']) ?>
                                </td>

                                <td>
                                    <?= esc($target['period_name']) ?>
                                    (<?= esc($target['period_code']) ?>)
                                </td>

                                <td>
                                    <?= number_format(
                                        (float) $target['target_value'],
                                        4,
                                        ',',
                                        '.'
                                    ) ?>
                                </td>

                                <td>
                                    <?= esc($target['target_note'] ?? '-') ?>
                                </td>
                                <td>
                                    <a href="<?= base_url('indicator-targets/edit/' . $target['target_id']) ?>"
                                    class="btn btn-warning btn-sm">
                                        <i class="bi bi-pencil"></i> Edit
                                    </a>

                                    <form action="<?= base_url('indicator-targets/delete/' . $target['target_id']) ?>"
                                        method="post"
                                        class="d-inline"
                                        onsubmit="return confirm('Yakin ingin menghapus target indikator ini?')">

                                        <?= csrf_field() ?>

                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="bi bi-trash"></i> Hapus
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; ?>

                    <?php else: ?>

                        <tr>
                            <td colspan="7" class="text-center">
                                Belum ada data target indikator.
                            </td>
                        </tr>

                    <?php endif; ?>
                </tbody>
            </table>
        </div>

    </div>
</div>

<?= $this->endSection() ?>