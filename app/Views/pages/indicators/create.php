<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Tambah Indikator Kinerja</h3>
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

        <form action="<?= site_url('indicators/store') ?>" method="post">

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Pemetaan Unit dan Pilar</label>

                <select name="scope_pillar_id" class="form-select" required>
                    <option value="">-- Pilih Pemetaan --</option>

                    <?php foreach ($scopePillars as $scope): ?>
                        <option
                            value="<?= esc($scope['scope_pillar_id']) ?>"
                            <?= old('scope_pillar_id') == $scope['scope_pillar_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($scope['unit_code']) ?>
                            -
                            <?= esc($scope['unit_name']) ?>
                            |
                            <?= esc($scope['pillar_code']) ?>
                            -
                            <?= esc($scope['pillar_name']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Kode Indikator</label>

                <input
                    type="text"
                    name="indicator_code"
                    class="form-control"
                    value="<?= esc(old('indicator_code')) ?>"
                    maxlength="70"
                    placeholder="Contoh: UNM-P1-002"
                    required
                >

                <small class="text-muted">
                    Kode indikator tidak boleh sama dalam pemetaan yang sama.
                </small>
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Indikator</label>

                <input
                    type="text"
                    name="indicator_name"
                    class="form-control"
                    value="<?= esc(old('indicator_name')) ?>"
                    maxlength="255"
                    placeholder="Masukkan nama indikator"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Definisi Operasional</label>

                <textarea
                    name="operational_definition"
                    class="form-control"
                    rows="4"
                    placeholder="Jelaskan definisi operasional indikator"
                    required
                ><?= esc(old('operational_definition')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Rumus Perhitungan</label>

                <textarea
                    name="calculation_formula"
                    class="form-control"
                    rows="3"
                    placeholder="Masukkan rumus perhitungan (opsional)"
                ><?= esc(old('calculation_formula')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Satuan Indikator</label>

                <input
                    type="text"
                    name="unit_label"
                    class="form-control"
                    value="<?= esc(old('unit_label')) ?>"
                    maxlength="50"
                    placeholder="Contoh: %, luaran, kegiatan"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Jenis Pengukuran</label>

                <select name="measurement_type" class="form-select" required>
                    <option value="">-- Pilih Jenis Pengukuran --</option>

                    <option value="PERIODIC"
                        <?= old('measurement_type') === 'PERIODIC' ? 'selected' : '' ?>>
                        PERIODIC
                    </option>

                    <option value="CUMULATIVE"
                        <?= old('measurement_type') === 'CUMULATIVE' ? 'selected' : '' ?>>
                        CUMULATIVE
                    </option>

                    <option value="SNAPSHOT"
                        <?= old('measurement_type') === 'SNAPSHOT' ? 'selected' : '' ?>>
                        SNAPSHOT
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Agregasi Tahunan</label>

                <select name="annual_aggregation" class="form-select" required>
                    <option value="">-- Pilih Agregasi --</option>

                    <option value="SUM"
                        <?= old('annual_aggregation') === 'SUM' ? 'selected' : '' ?>>
                        SUM
                    </option>

                    <option value="LAST_VALUE"
                        <?= old('annual_aggregation') === 'LAST_VALUE' ? 'selected' : '' ?>>
                        LAST_VALUE
                    </option>

                    <option value="AVERAGE"
                        <?= old('annual_aggregation') === 'AVERAGE' ? 'selected' : '' ?>>
                        AVERAGE
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Arah Penilaian</label>

                <select name="direction" class="form-select" required>
                    <option value="">-- Pilih Arah Penilaian --</option>

                    <option value="HIGHER_BETTER"
                        <?= old('direction') === 'HIGHER_BETTER' ? 'selected' : '' ?>>
                        HIGHER_BETTER
                    </option>

                    <option value="LOWER_BETTER"
                        <?= old('direction') === 'LOWER_BETTER' ? 'selected' : '' ?>>
                        LOWER_BETTER
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Sumber Data</label>

                <input
                    type="text"
                    name="data_source"
                    class="form-control"
                    value="<?= esc(old('data_source')) ?>"
                    maxlength="255"
                    placeholder="Masukkan sumber data (opsional)"
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Status</label>

                <select name="is_active" class="form-select" required>
                    <option value="1"
                        <?= old('is_active', '1') == '1' ? 'selected' : '' ?>>
                        Aktif
                    </option>

                    <option value="0"
                        <?= old('is_active') == '0' ? 'selected' : '' ?>>
                        Tidak Aktif
                    </option>
                </select>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i>
                    Simpan
                </button>

                <a href="<?= site_url('indicators') ?>" class="btn btn-secondary">
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>