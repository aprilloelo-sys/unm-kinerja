<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Tambah Periode Pelaporan</h3>
    </div>

    <div class="card-body">

        <?php if (session()->getFlashdata('custom_error')): ?>
            <div class="alert alert-danger">
                <?= esc(session()->getFlashdata('custom_error')) ?>
            </div>
        <?php endif; ?>

        <?php if (validation_list_errors()): ?>
            <div class="alert alert-danger">
                <?= validation_list_errors() ?>
            </div>
        <?php endif; ?>

        <form
            action="<?= site_url('reporting-periods/store') ?>"
            method="post"
        >

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Kode Periode</label>

                <input
                    type="text"
                    name="period_code"
                    class="form-control"
                    value="<?= esc(old('period_code')) ?>"
                    maxlength="20"
                    placeholder="Contoh: 2028 atau 2028-S1"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Tahun Kalender</label>

                <input
                    type="number"
                    name="calendar_year"
                    class="form-control"
                    value="<?= esc(old('calendar_year')) ?>"
                    min="1900"
                    max="9999"
                    placeholder="Contoh: 2028"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Jenis Periode</label>

                <select name="period_type" class="form-select" required>

                    <option value="">-- Pilih Jenis Periode --</option>

                    <option value="ANNUAL"
                        <?= old('period_type') === 'ANNUAL' ? 'selected' : '' ?>>
                        ANNUAL - Tahunan
                    </option>

                    <option value="SEMESTER"
                        <?= old('period_type') === 'SEMESTER' ? 'selected' : '' ?>>
                        SEMESTER - Semester
                    </option>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Nomor Semester</label>

                <select name="semester_no" class="form-select">

                    <option value="">
                        -- Kosongkan untuk periode tahunan --
                    </option>

                    <option value="1"
                        <?= old('semester_no') === '1' ? 'selected' : '' ?>>
                        Semester 1
                    </option>

                    <option value="2"
                        <?= old('semester_no') === '2' ? 'selected' : '' ?>>
                        Semester 2
                    </option>

                </select>

                <small class="text-muted">
                    Isi nomor semester jika jenis periode adalah SEMESTER.
                    Untuk ANNUAL, biarkan kosong.
                </small>
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Periode</label>

                <input
                    type="text"
                    name="period_name"
                    class="form-control"
                    value="<?= esc(old('period_name')) ?>"
                    maxlength="100"
                    placeholder="Contoh: Tahun 2028"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Tanggal Mulai</label>

                <input
                    type="date"
                    name="start_date"
                    class="form-control"
                    value="<?= esc(old('start_date')) ?>"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Tanggal Selesai</label>

                <input
                    type="date"
                    name="end_date"
                    class="form-control"
                    value="<?= esc(old('end_date')) ?>"
                    required
                >
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i>
                    Simpan
                </button>

                <a
                    href="<?= site_url('reporting-periods') ?>"
                    class="btn btn-secondary"
                >
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>