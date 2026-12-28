<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">
    <div class="card-header">
        <h3 class="card-title">Form Edit Periode Pelaporan</h3>
    </div>

    <form action="<?= base_url('reporting-periods/update/' . $period['reporting_period_id']) ?>" method="post">
        <?= csrf_field() ?>

        <div class="card-body">

            <?php if (session()->getFlashdata('error')): ?>
                <div class="alert alert-danger">
                    <?= session()->getFlashdata('error') ?>
                </div>
            <?php endif; ?>

            <?php if (session()->getFlashdata('errors')): ?>
                <div class="alert alert-danger">
                    <?= validation_list_errors() ?>
                </div>
            <?php endif; ?>

            <div class="mb-3">
                <label class="form-label">Kode Periode</label>
                <input type="text"
                       name="period_code"
                       class="form-control"
                       value="<?= old('period_code', $period['period_code']) ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Tahun Kalender</label>
                <input type="number"
                       name="calendar_year"
                       class="form-control"
                       value="<?= old('calendar_year', $period['calendar_year']) ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Jenis Periode</label>
                <select name="period_type" class="form-select" required>
                    <option value="ANNUAL"
                        <?= old('period_type', $period['period_type']) === 'ANNUAL' ? 'selected' : '' ?>>
                        Tahunan
                    </option>

                    <option value="SEMESTER"
                        <?= old('period_type', $period['period_type']) === 'SEMESTER' ? 'selected' : '' ?>>
                        Semester
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Nomor Semester</label>
                <select name="semester_no" class="form-select">
                    <option value=""
                        <?= old('semester_no', $period['semester_no'] ?? '') === '' ? 'selected' : '' ?>>
                        Tidak Ada Semester
                    </option>

                    <option value="1"
                        <?= (string) old('semester_no', $period['semester_no'] ?? '') === '1' ? 'selected' : '' ?>>
                        Semester 1
                    </option>

                    <option value="2"
                        <?= (string) old('semester_no', $period['semester_no'] ?? '') === '2' ? 'selected' : '' ?>>
                        Semester 2
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Periode</label>
                <input type="text"
                       name="period_name"
                       class="form-control"
                       value="<?= old('period_name', $period['period_name']) ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Tanggal Mulai</label>
                <input type="date"
                       name="start_date"
                       class="form-control"
                       value="<?= old('start_date', $period['start_date']) ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Tanggal Selesai</label>
                <input type="date"
                       name="end_date"
                       class="form-control"
                       value="<?= old('end_date', $period['end_date']) ?>"
                       required>
            </div>

        </div>

        <div class="card-footer">
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save"></i> Simpan Perubahan
            </button>

            <a href="<?= base_url('reporting-periods') ?>" class="btn btn-secondary">
                Kembali
            </a>
        </div>
    </form>
</div>

<?= $this->endSection() ?>