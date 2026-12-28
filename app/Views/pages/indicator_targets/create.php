<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">
    <div class="card-header">
        <h3 class="card-title">Form Tambah Target Indikator</h3>
    </div>

    <form action="<?= base_url('indicator-targets/store') ?>" method="post">
        <?= csrf_field() ?>

        <div class="card-body">

            <?php if (session()->getFlashdata('error')): ?>
                <div class="alert alert-danger">
                    <?= esc(session()->getFlashdata('error')) ?>
                </div>
            <?php endif; ?>

            <?php if (session()->getFlashdata('errors')): ?>
                <div class="alert alert-danger">
                    <?= validation_list_errors() ?>
                </div>
            <?php endif; ?>

            <div class="mb-3">
                <label class="form-label">Indikator</label>

                <select name="indicator_id" class="form-select" required>
                    <option value="">-- Pilih Indikator --</option>

                    <?php foreach ($indicators as $indicator): ?>
                        <option
                            value="<?= $indicator['indicator_id'] ?>"
                            <?= old('indicator_id') == $indicator['indicator_id'] ? 'selected' : '' ?>>

                            <?= esc(
                                $indicator['indicator_code']
                                . ' - '
                                . $indicator['indicator_name']
                                . ' | '
                                . $indicator['unit_code']
                                . ' | '
                                . $indicator['pillar_code']
                            ) ?>

                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Periode Pelaporan</label>

                <select name="reporting_period_id" class="form-select" required>
                    <option value="">-- Pilih Periode --</option>

                    <?php foreach ($periods as $period): ?>
                        <option
                            value="<?= $period['reporting_period_id'] ?>"
                            <?= old('reporting_period_id') == $period['reporting_period_id'] ? 'selected' : '' ?>>

                            <?= esc(
                                $period['period_name']
                                . ' ('
                                . $period['period_code']
                                . ')'
                            ) ?>

                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Nilai Target</label>

                <input type="number"
                       name="target_value"
                       class="form-control"
                       step="0.0001"
                       value="<?= esc(old('target_value')) ?>"
                       placeholder="Contoh: 90 atau 85.5000"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Catatan Target</label>

                <textarea name="target_note"
                          class="form-control"
                          rows="4"
                          maxlength="500"
                          placeholder="Masukkan catatan target (opsional)"><?= esc(old('target_note')) ?></textarea>
            </div>

        </div>

        <div class="card-footer">
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save"></i> Simpan Target
            </button>

            <a href="<?= base_url('indicator-targets') ?>"
               class="btn btn-secondary">
                Kembali
            </a>
        </div>
    </form>
</div>

<?= $this->endSection() ?>