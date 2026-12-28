<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Pemetaan Indikator Induk dan Turunan</h3>

        <a
            href="<?= site_url('indicator-alignments/create') ?>"
            class="btn btn-primary"
        >
            <i class="bi bi-plus-circle"></i>
            Tambah Pemetaan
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
                    <th>Unit Induk</th>
                    <th>Indikator Induk</th>
                    <th>Pilar Induk</th>
                    <th>Unit Turunan</th>
                    <th>Indikator Turunan</th>
                    <th>Pilar Turunan</th>
                    <th>Bobot Kontribusi</th>
                    <th>Catatan</th>
                    <th>Aksi</th>
                </tr>
            </thead>

            <tbody>

                <?php if (!empty($alignments)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($alignments as $alignment): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <?= esc($alignment['parent_unit_code']) ?>
                                -
                                <?= esc($alignment['parent_unit_name']) ?>
                            </td>

                            <td>
                                <strong>
                                    <?= esc($alignment['parent_code']) ?>
                                </strong>
                                <br>
                                <?= esc($alignment['parent_name']) ?>
                            </td>

                            <td>
                                <?= esc($alignment['parent_pillar_code']) ?>
                                -
                                <?= esc($alignment['parent_pillar_name']) ?>
                            </td>

                            <td>
                                <?= esc($alignment['child_unit_code']) ?>
                                -
                                <?= esc($alignment['child_unit_name']) ?>
                            </td>

                            <td>
                                <strong>
                                    <?= esc($alignment['child_code']) ?>
                                </strong>
                                <br>
                                <?= esc($alignment['child_name']) ?>
                            </td>

                            <td>
                                <?= esc($alignment['child_pillar_code']) ?>
                                -
                                <?= esc($alignment['child_pillar_name']) ?>
                            </td>

                            <td>
                                <?php if ($alignment['contribution_weight'] !== null): ?>
                                    <?= number_format((float) $alignment['contribution_weight'], 2) ?>%
                                <?php else: ?>
                                    -
                                <?php endif; ?>
                            </td>

                            <td>
                                <?= esc($alignment['alignment_note'] ?? '-') ?>
                            </td>

                            <td>
                                <div class="d-flex gap-1">

                                    <!-- TOMBOL EDIT -->
                                    <a
                                        href="<?= site_url('indicator-alignments/' . $alignment['alignment_id'] . '/edit') ?>"
                                        class="btn btn-warning btn-sm"
                                    >
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>

                                    <!-- TOMBOL HAPUS -->
                                    <form
                                        action="<?= site_url('indicator-alignments/' . $alignment['alignment_id'] . '/delete') ?>"
                                        method="post"
                                        onsubmit="return confirm('Apakah kamu yakin ingin menghapus pemetaan indikator ini?')"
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
                        <td colspan="10" class="text-center">
                            Belum ada data pemetaan indikator.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>

<?= $this->endSection() ?>