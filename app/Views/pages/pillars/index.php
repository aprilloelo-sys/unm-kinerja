<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

        <div class="card-header d-flex justify-content-between align-items-center">
            <h3 class="card-title">Data Pilar Kinerja</h3>

            <a href="<?= site_url('pillars/create') ?>" class="btn btn-primary">
                <i class="bi bi-plus-circle"></i> Tambah Pilar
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
                    <th>Kode Pilar</th>
                    <th>Nama Pilar</th>
                    <th>Deskripsi</th>
                    <th>Urutan</th>
                    <th>Aksi</th>
                </tr>
            </thead>

            <tbody>

                <?php if (!empty($pillars)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($pillars as $pillar): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <span class="badge text-bg-primary">
                                    <?= esc($pillar['pillar_code']) ?>
                                </span>
                            </td>

                            <td>
                                <?= esc($pillar['pillar_name']) ?>
                            </td>

                            <td>
                                <?= esc($pillar['pillar_description'] ?? '-') ?>
                            </td>

                            <td>
                                <?= esc($pillar['display_order']) ?>
                            </td>

                            <td>
                                <div class="d-flex gap-1">

                                    <!-- TOMBOL EDIT -->
                                    <a
                                        href="<?= site_url('pillars/' . $pillar['pillar_id'] . '/edit') ?>"
                                        class="btn btn-warning btn-sm"
                                    >
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>

                                    <!-- TOMBOL HAPUS -->
                                    <form
                                        action="<?= site_url('pillars/' . $pillar['pillar_id'] . '/delete') ?>"
                                        method="post"
                                        onsubmit="return confirm('Apakah kamu yakin ingin menghapus pilar ini?')"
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
                        <td colspan="6" class="text-center">
                            Belum ada data pilar kinerja.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>
<?= $this->endSection() ?>