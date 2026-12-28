<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Edit Realisasi Indikator</h3>
    </div>

    <form action="<?= base_url('indicator-measurements/update/' . $measurement['measurement_id']) ?>"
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
                    <?= validation_list_errors() ?>
                </div>
            <?php endif; ?>

            <div class="mb-3">
                <label class="form-label">Indikator</label>

                <select name="indicator_id"
                        class="form-select"
                        required>

                    <?php foreach ($indicators as $indicator): ?>

                        <option
                            value="<?= $indicator['indicator_id'] ?>"
                            <?= old('indicator_id', $measurement['indicator_id']) == $indicator['indicator_id'] ? 'selected' : '' ?>>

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

                <select name="reporting_period_id"
                        class="form-select"
                        required>

                    <?php foreach ($periods as $period): ?>

                        <option
                            value="<?= $period['reporting_period_id'] ?>"
                            <?= old('reporting_period_id', $measurement['reporting_period_id']) == $period['reporting_period_id'] ? 'selected' : '' ?>>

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
                <label class="form-label">Nilai Realisasi</label>

                <input type="number"
                       name="actual_value"
                       class="form-control"
                       step="0.0001"
                       value="<?= esc(old('actual_value', $measurement['actual_value'])) ?>"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Catatan Pengukuran</label>

                <textarea name="measurement_note"
                          class="form-control"
                          rows="4"><?= esc(old('measurement_note', $measurement['measurement_note'] ?? '')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Status Laporan</label>

                <input type="text"
                       class="form-control"
                       value="<?= esc($measurement['report_status']) ?>"
                       readonly>

                <small class="text-muted">
                    Status tidak dapat diubah melalui form edit ini.
                </small>
            </div>

        </div>

        <div class="card-footer">

            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save"></i>
                Simpan Perubahan
            </button>

            <a href="<?= base_url('indicator-measurements') ?>"
               class="btn btn-secondary">

                Kembali

            </a>

        </div>

    </form>

</div>

<?= $this->endSection() ?>