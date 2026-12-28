<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Edit Bukti Pengukuran</h3>
    </div>

    <form action="<?= base_url('measurement-evidence/update/' . $evidence['evidence_id']) ?>"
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
                <label class="form-label">ID Bukti</label>

                <input type="text"
                       class="form-control"
                       value="<?= esc($evidence['evidence_id']) ?>"
                       readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Data Realisasi Indikator</label>

                <select name="measurement_id"
                        class="form-select"
                        required>

                    <option value="">-- Pilih Data Realisasi --</option>

                    <?php foreach ($measurements as $measurement): ?>

                        <option
                            value="<?= esc($measurement['measurement_id']) ?>"
                            <?= old(
                                'measurement_id',
                                $evidence['measurement_id']
                            ) == $measurement['measurement_id'] ? 'selected' : '' ?>>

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
                <label class="form-label">Judul Bukti</label>

                <input type="text"
                       name="evidence_title"
                       class="form-control"
                       maxlength="255"
                       value="<?= esc(old('evidence_title', $evidence['evidence_title']), 'attr') ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Jenis Bukti</label>

                <input type="text"
                       name="evidence_type"
                       class="form-control"
                       maxlength="80"
                       value="<?= esc(old('evidence_type', $evidence['evidence_type'] ?? ''), 'attr') ?>"
                       placeholder="Contoh: PDF, XLSX, DOCX">
            </div>

            <div class="mb-3">
                <label class="form-label">URL Bukti</label>

                <input type="url"
                       name="evidence_url"
                       class="form-control"
                       maxlength="1000"
                       value="<?= esc(old('evidence_url', $evidence['evidence_url']), 'attr') ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Deskripsi Bukti</label>

                <textarea name="evidence_description"
                          class="form-control"
                          rows="4"><?= esc(old('evidence_description', $evidence['evidence_description'] ?? '')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Waktu Unggah</label>

                <input type="text"
                       class="form-control"
                       value="<?= esc($evidence['uploaded_at']) ?>"
                       readonly>

                <small class="text-muted">
                    Waktu unggah tidak berubah ketika data diedit.
                </small>
            </div>

        </div>

        <div class="card-footer">

            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save"></i>
                Simpan Perubahan
            </button>

            <a href="<?= base_url('measurement-evidence') ?>"
               class="btn btn-secondary">
                Kembali
            </a>

        </div>

    </form>

</div>

<?= $this->endSection() ?>