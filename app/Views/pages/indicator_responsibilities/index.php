<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Penanggung Jawab Indikator</h3>

        <a
            href="<?= site_url('indicator-responsibilities/create') ?>"
            class="btn btn-primary"
        >
            <i class="bi bi-plus-circle"></i>
            Tambah Penanggung Jawab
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
                        <th>Pilar</th>
                        <th>Kode Unit</th>
                        <th>Nama Unit</th>
                        <th>Jenis Unit</th>
                        <th>Peran</th>
                        <th>Catatan</th>
                        <th>Aksi</th>
                    </tr>
                </thead>

            <tbody>

                <?php if (!empty($responsibilities)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($responsibilities as $responsibility): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <span class="badge text-bg-primary">
                                    <?= esc($responsibility['indicator_code']) ?>
                                </span>
                            </td>

                            <td>
                                <?= esc($responsibility['indicator_name']) ?>
                            </td>

                            <td>
                                <?= esc($responsibility['pillar_code']) ?>
                                -
                                <?= esc($responsibility['pillar_name']) ?>
                            </td>

                            <td>
                                <?= esc($responsibility['unit_code']) ?>
                            </td>

                            <td>
                                <?= esc($responsibility['unit_name']) ?>
                            </td>

                            <td>
                                <?= esc($responsibility['unit_type']) ?>
                            </td>

                            <td>

                                <?php
                                $role = $responsibility['responsibility_role'];

                                $roleClass = match ($role) {
                                    'OWNER' => 'text-bg-primary',
                                    'SUPPORT' => 'text-bg-info',
                                    'DATA_PROVIDER' => 'text-bg-success',
                                    'VERIFIER' => 'text-bg-warning',
                                    default => 'text-bg-secondary'
                                };
                                ?>

                                <span class="badge <?= $roleClass ?>">
                                    <?= esc($role) ?>
                                </span>

                            </td>

                            <td>
                                <?= esc($responsibility['responsibility_note'] ?? '-') ?>
                            </td>

                            <td>
                                <div class="d-flex gap-1">

                                    <!-- TOMBOL EDIT -->
                                    <a
                                        href="<?= site_url('indicator-responsibilities/' . $responsibility['responsibility_id'] . '/edit') ?>"
                                        class="btn btn-warning btn-sm"
                                    >
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>

                                    <!-- TOMBOL HAPUS -->
                                    <form
                                        action="<?= site_url('indicator-responsibilities/' . $responsibility['responsibility_id'] . '/delete') ?>"
                                        method="post"
                                        onsubmit="return confirm('Apakah kamu yakin ingin menghapus penanggung jawab ini?')"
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
                            Belum ada data penanggung jawab indikator.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>

<?= $this->endSection() ?>