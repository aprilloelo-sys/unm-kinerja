<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">
    <div class="card-header">
        <h3 class="card-title">Data Realisasi Indikator</h3>
        <div class="card-tools">
            <a href="<?= base_url('indicator-measurements/create') ?>"
            class="btn btn-primary btn-sm">
                <i class="bi bi-plus-circle"></i>
                Tambah Realisasi
            </a>
        </div>
    </div>
    <div class="card-body">

        <?php if (session()->getFlashdata('success')): ?>
            <div class="alert alert-success">
                <?= esc(session()->getFlashdata('success')) ?>
            </div>
        <?php endif; ?>

        <?php if (session()->getFlashdata('error')): ?>
            <div class="alert alert-danger">
                <?= esc(session()->getFlashdata('error')) ?>
            </div>
        <?php endif; ?>

        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">
                <thead>
                    <tr>
                        <th>No.</th>
                        <th>Kode Indikator</th>
                        <th>Nama Indikator</th>
                        <th>Unit</th>
                        <th>Periode</th>
                        <th>Nilai Realisasi</th>
                        <th>Status</th>
                        <th>Pelapor</th>
                        <th>Waktu Pelaporan</th>
                        <th>Aksi</th>
                    </tr>
                </thead>

                <tbody>

                    <?php if (!empty($measurements)): ?>

                        <?php $no = 1; ?>

                        <?php foreach ($measurements as $measurement): ?>

                            <?php
                                $statusClass = match ($measurement['report_status']) {
                                    'DRAFT' => 'bg-secondary',
                                    'SUBMITTED' => 'bg-info',
                                    'VERIFIED' => 'bg-success',
                                    'RETURNED' => 'bg-danger',
                                    default => 'bg-secondary'
                                };
                            ?>

                            <tr>
                                <td><?= $no++ ?></td>

                                <td>
                                    <?= esc($measurement['indicator_code']) ?>
                                </td>

                                <td>
                                    <?= esc($measurement['indicator_name']) ?>
                                </td>

                                <td>
                                    <?= esc($measurement['unit_code']) ?>
                                    <br>
                                    <small class="text-muted">
                                        <?= esc($measurement['unit_name']) ?>
                                    </small>
                                </td>

                                <td>
                                    <?= esc($measurement['period_name']) ?>
                                    <br>
                                    <small class="text-muted">
                                        <?= esc($measurement['period_code']) ?>
                                    </small>
                                </td>

                                <td>
                                    <?= number_format(
                                        (float) $measurement['actual_value'],
                                        4,
                                        ',',
                                        '.'
                                    ) ?>
                                </td>

                                <td>
                                    <span class="badge <?= $statusClass ?>">
                                        <?= esc($measurement['report_status']) ?>
                                    </span>
                                </td>

                                <td>
                                    <?= esc($measurement['reported_by'] ?? '-') ?>
                                </td>
                                <td>
                                    <?php if ($measurement['report_status'] === 'DRAFT'): ?>
                                        <a href="<?= base_url('indicator-measurements/edit/' . $measurement['measurement_id']) ?>"
                                        class="btn btn-warning btn-sm">
                                            <i class="bi bi-pencil"></i> Edit
                                        </a>
                                        <form action="<?= base_url('indicator-measurements/delete/' . $measurement['measurement_id']) ?>"
                                            method="post"
                                            class="d-inline"
                                            onsubmit="return confirm('Yakin ingin menghapus realisasi indikator ini?')">
                                            <?= csrf_field() ?>
                                            <button type="submit" class="btn btn-danger btn-sm">
                                                <i class="bi bi-trash"></i> Hapus
                                            </button>
                                        </form>
                                    <?php else: ?>
                                        <span class="text-muted">
                                            Data terkunci
                                        </span>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <?php if (!empty($measurement['reported_at'])): ?>
                                        <?= date(
                                            'd-m-Y H:i',
                                            strtotime($measurement['reported_at'])
                                        ) ?>
                                    <?php else: ?>
                                        -
                                    <?php endif; ?>
                                </td>
                            </tr>

                        <?php endforeach; ?>

                    <?php else: ?>

                        <tr>
                            <td colspan="10" class="text-center">
                                Belum ada data realisasi indikator.
                            </td>
                        </tr>

                    <?php endif; ?>

                </tbody>
            </table>
        </div>

    </div>
</div>

<?= $this->endSection() ?>