<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">
            Data Bukti Pengukuran
        </h3>
        <a href="<?= base_url('measurement-evidence/create') ?>"
        class="btn btn-primary btn-sm">

            <i class="bi bi-plus-circle"></i>
            Tambah Bukti
        </a>
    </div>

    <form action="<?= base_url('measurement-evidence/store') ?>"
          method="post">

        <?= csrf_field() ?>

        <div class="card-body">

            <?php if (session()->getFlashdata('error')): ?>
                <div class="alert alert-danger">
                    <?= esc(session()->getFlashdata('error')) ?>
                </div>
            <?php endif; ?>

            <?php if (session()->getFlashdata('errors')): ?>
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        <?php foreach (session()->getFlashdata('errors') as $error): ?>
                            <li><?= esc($error) ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>

            <div class="mb-3">

                <label class="form-label">
                    Data Realisasi Indikator
                </label>

                <select name="measurement_id"
                        class="form-select"
                        required>

                    <option value="">-- Pilih Data Realisasi --</option>

                    <?php foreach ($measurements as $measurement): ?>

                        <option value="<?= esc($measurement['measurement_id']) ?>"
                            <?= old('measurement_id') == $measurement['measurement_id'] ? 'selected' : '' ?>>

                            <?= esc($measurement['indicator_code']) ?>
                            -
                            <?= esc($measurement['unit_code']) ?>
                            -
                            <?= esc($measurement['period_name']) ?>
                            (ID: <?= esc($measurement['measurement_id']) ?>)

                        </option>

                    <?php endforeach; ?>

                </select>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Judul Bukti
                </label>

                <input type="text"
                       name="evidence_title"
                       class="form-control"
                       maxlength="255"
                       value="<?= old('evidence_title') ?>"
                       required>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Jenis Bukti
                </label>

                <input type="text"
                       name="evidence_type"
                       class="form-control"
                       maxlength="80"
                       value="<?= old('evidence_type') ?>"
                       placeholder="Contoh: PDF, XLSX, DOCX">

            </div>

            <div class="mb-3">

                <label class="form-label">
                    URL Bukti
                </label>

                <input type="url"
                       name="evidence_url"
                       class="form-control"
                       maxlength="1000"
                       value="<?= old('evidence_url') ?>"
                       placeholder="https://example.com/dokumen.pdf"
                       required>

                <small class="text-muted">
                    Masukkan tautan dokumen yang dapat diakses.
                </small>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Deskripsi Bukti
                </label>

                <textarea name="evidence_description"
                          class="form-control"
                          rows="4"><?= old('evidence_description') ?></textarea>

            </div>

        </div>

        <div class="card-footer">

            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save"></i>
                Simpan
            </button>

            <a href="<?= base_url('measurement-evidence') ?>"
               class="btn btn-secondary">

                Kembali

            </a>

        </div>

    </form>

</div>

<?= $this->endSection() ?>