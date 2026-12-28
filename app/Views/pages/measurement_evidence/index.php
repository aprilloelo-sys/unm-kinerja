<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Data Bukti Pengukuran</h3>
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
                        <th>Judul Bukti</th>
                        <th>Jenis Bukti</th>
                        <th>Indikator</th>
                        <th>Unit</th>
                        <th>Periode</th>
                        <th>Status Realisasi</th>
                        <th>URL Bukti</th>
                        <th>Deskripsi</th>
                        <th>Waktu Unggah</th>
                        <th>Aksi</th>
                    </tr>
                </thead>

                <tbody>

                    <?php if (!empty($evidences)): ?>

                        <?php $no = 1; ?>

                        <?php foreach ($evidences as $evidence): ?>

                            <?php
                                $statusClass = match ($evidence['report_status']) {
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
                                    <?= esc($evidence['evidence_title']) ?>
                                </td>

                                <td>
                                    <?= esc($evidence['evidence_type'] ?? '-') ?>
                                </td>

                                <td>
                                    <strong>
                                        <?= esc($evidence['indicator_code']) ?>
                                    </strong>

                                    <br>

                                    <small class="text-muted">
                                        <?= esc($evidence['indicator_name']) ?>
                                    </small>
                                </td>

                                <td>
                                    <?= esc($evidence['unit_code']) ?>

                                    <br>

                                    <small class="text-muted">
                                        <?= esc($evidence['unit_name']) ?>
                                    </small>
                                </td>

                                <td>
                                    <?= esc($evidence['period_name']) ?>

                                    <br>

                                    <small class="text-muted">
                                        <?= esc($evidence['period_code']) ?>
                                    </small>
                                </td>

                                <td>
                                    <span class="badge <?= $statusClass ?>">
                                        <?= esc($evidence['report_status']) ?>
                                    </span>
                                </td>

                                <td>
                                    <a href="<?= esc($evidence['evidence_url']) ?>"
                                       target="_blank"
                                       rel="noopener noreferrer"
                                       class="btn btn-outline-primary btn-sm">

                                        <i class="bi bi-box-arrow-up-right"></i>
                                        Buka Bukti

                                    </a>
                                </td>

                                <td>
                                    <?= esc(
                                        $evidence['evidence_description'] ?? '-'
                                    ) ?>
                                </td>

                                <td>
                                    <?= date(
                                        'd-m-Y H:i',
                                        strtotime($evidence['uploaded_at'])
                                    ) ?>
                                </td>
                                <td class="text-nowrap">
                                    <a href="<?= base_url('measurement-evidence/edit/' . $evidence['evidence_id']) ?>"
                                    class="btn btn-warning btn-sm">
                                        <i class="bi bi-pencil-square"></i>
                                        Edit
                                    </a>
                                    <form action="<?= base_url('measurement-evidence/delete/' . $evidence['evidence_id']) ?>"
                                        method="post"
                                        class="d-inline"
                                        onsubmit="return confirm('Apakah Anda yakin ingin menghapus bukti pengukuran ini?')">
                                        <?= csrf_field() ?>
                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="bi bi-trash"></i>
                                            Hapus
                                        </button>
                                    </form>
                                </td>
                            </tr>

                        <?php endforeach; ?>

                    <?php else: ?>

                        <tr>
                            <td colspan="11" class="text-center">
                                Belum ada data bukti pengukuran.
                            </td>
                        </tr>

                    <?php endif; ?>

                </tbody>

            </table>

        </div>

    </div>

</div>

<?= $this->endSection() ?>