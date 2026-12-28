<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Tambah Pemetaan Indikator</h3>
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
            action="<?= site_url('indicator-alignments/store') ?>"
            method="post"
        >

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Indikator Induk</label>

                <select
                    name="parent_indicator_id"
                    class="form-select"
                    required
                >
                    <option value="">-- Pilih Indikator Induk --</option>

                    <?php foreach ($indicators as $indicator): ?>
                        <option
                            value="<?= esc($indicator['indicator_id']) ?>"
                            <?= old('parent_indicator_id') == $indicator['indicator_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($indicator['indicator_code']) ?>
                            -
                            <?= esc($indicator['indicator_name']) ?>
                            |
                            <?= esc($indicator['unit_code']) ?>
                            |
                            <?= esc($indicator['pillar_code']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Indikator Turunan</label>

                <select
                    name="child_indicator_id"
                    class="form-select"
                    required
                >
                    <option value="">-- Pilih Indikator Turunan --</option>

                    <?php foreach ($indicators as $indicator): ?>
                        <option
                            value="<?= esc($indicator['indicator_id']) ?>"
                            <?= old('child_indicator_id') == $indicator['indicator_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($indicator['indicator_code']) ?>
                            -
                            <?= esc($indicator['indicator_name']) ?>
                            |
                            <?= esc($indicator['unit_code']) ?>
                            |
                            <?= esc($indicator['pillar_code']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>

                <small class="text-muted">
                    Unit indikator turunan harus berada tepat di bawah unit
                    indikator induk dan berasal dari pilar yang sama.
                </small>
            </div>

            <div class="mb-3">
                <label class="form-label">Catatan Pemetaan</label>

                <textarea
                    name="alignment_note"
                    class="form-control"
                    rows="4"
                    maxlength="500"
                    placeholder="Masukkan catatan hubungan indikator (opsional)"
                ><?= esc(old('alignment_note')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Bobot Kontribusi (%)</label>

                <input
                    type="number"
                    name="contribution_weight"
                    class="form-control"
                    value="<?= esc(old('contribution_weight')) ?>"
                    min="0"
                    max="100"
                    step="0.01"
                    placeholder="Contoh: 100.00"
                >

                <small class="text-muted">
                    Masukkan angka 0 sampai 100. Kosongkan apabila bobot
                    belum ditentukan.
                </small>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i>
                    Simpan
                </button>

                <a
                    href="<?= site_url('indicator-alignments') ?>"
                    class="btn btn-secondary"
                >
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>