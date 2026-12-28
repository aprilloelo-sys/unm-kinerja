<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Data Periode Pelaporan</h3>

        <a href="<?= site_url('reporting-periods/create') ?>" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i>
            Tambah Periode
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
                    <th>Kode Periode</th>
                    <th>Tahun</th>
                    <th>Jenis Periode</th>
                    <th>Semester</th>
                    <th>Nama Periode</th>
                    <th>Tanggal Mulai</th>
                    <th>Tanggal Selesai</th>
                </tr>
            </thead>

            <tbody>

                <?php if (!empty($periods)): ?>

                    <?php $no = 1; ?>

                    <?php foreach ($periods as $period): ?>

                        <tr>
                            <td><?= $no++ ?></td>

                            <td>
                                <span class="badge text-bg-primary">
                                    <?= esc($period['period_code']) ?>
                                </span>
                            </td>

                            <td>
                                <?= esc($period['calendar_year']) ?>
                            </td>

                            <td>
                                <?php if ($period['period_type'] === 'ANNUAL'): ?>
                                    <span class="badge text-bg-info">
                                        Tahunan
                                    </span>
                                <?php else: ?>
                                    <span class="badge text-bg-success">
                                        Semester
                                    </span>
                                <?php endif; ?>
                            </td>

                            <td>
                                <?= $period['semester_no'] !== null
                                    ? 'Semester ' . esc($period['semester_no'])
                                    : '-' ?>
                            </td>

                            <td>
                                <?= esc($period['period_name']) ?>
                            </td>

                            <td>
                                <?= date('d-m-Y', strtotime($period['start_date'])) ?>
                            </td>

                            <td>
                                <?= date('d-m-Y', strtotime($period['end_date'])) ?>
                            </td>

                            <td>
                                <a href="<?= base_url('reporting-periods/edit/' . $period['reporting_period_id']) ?>"
                                class="btn btn-warning btn-sm">
                                    <i class="bi bi-pencil"></i> Edit
                                </a>

                                <form action="<?= base_url('reporting-periods/delete/' . $period['reporting_period_id']) ?>"
                                    method="post"
                                    class="d-inline"
                                    onsubmit="return confirm('Yakin ingin menghapus periode ini?')">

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
                        <td colspan="8" class="text-center">
                            Belum ada data periode pelaporan.
                        </td>
                    </tr>

                <?php endif; ?>

            </tbody>

        </table>

    </div>
</div>

<?= $this->endSection() ?>