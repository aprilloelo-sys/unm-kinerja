<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Edit Penanggung Jawab Indikator</h3>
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
            action="<?= site_url('indicator-responsibilities/' . $responsibility['responsibility_id'] . '/update') ?>"
            method="post"
        >

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Indikator Kinerja</label>

                <select name="indicator_id" class="form-select" required>

                    <option value="">-- Pilih Indikator --</option>

                    <?php foreach ($indicators as $indicator): ?>
                        <option
                            value="<?= esc($indicator['indicator_id']) ?>"
                            <?= old('indicator_id', $responsibility['indicator_id']) == $indicator['indicator_id'] ? 'selected' : '' ?>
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
                <label class="form-label">Unit Organisasi</label>

                <select name="org_unit_id" class="form-select" required>

                    <option value="">-- Pilih Unit Organisasi --</option>

                    <?php foreach ($orgUnits as $unit): ?>
                        <option
                            value="<?= esc($unit['org_unit_id']) ?>"
                            <?= old('org_unit_id', $responsibility['org_unit_id']) == $unit['org_unit_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($unit['unit_code']) ?>
                            -
                            <?= esc($unit['unit_name']) ?>
                            (<?= esc($unit['unit_type']) ?>)
                        </option>
                    <?php endforeach; ?>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Peran Tanggung Jawab</label>

                <select name="responsibility_role" class="form-select" required>

                    <option value="OWNER"
                        <?= old('responsibility_role', $responsibility['responsibility_role']) === 'OWNER' ? 'selected' : '' ?>>
                        OWNER - Pemilik Indikator
                    </option>

                    <option value="SUPPORT"
                        <?= old('responsibility_role', $responsibility['responsibility_role']) === 'SUPPORT' ? 'selected' : '' ?>>
                        SUPPORT - Unit Pendukung
                    </option>

                    <option value="DATA_PROVIDER"
                        <?= old('responsibility_role', $responsibility['responsibility_role']) === 'DATA_PROVIDER' ? 'selected' : '' ?>>
                        DATA_PROVIDER - Penyedia Data
                    </option>

                    <option value="VERIFIER"
                        <?= old('responsibility_role', $responsibility['responsibility_role']) === 'VERIFIER' ? 'selected' : '' ?>>
                        VERIFIER - Verifikator
                    </option>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Catatan Tanggung Jawab</label>

                <textarea
                    name="responsibility_note"
                    class="form-control"
                    rows="4"
                    maxlength="500"
                ><?= esc(old('responsibility_note', $responsibility['responsibility_note'])) ?></textarea>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i>
                    Simpan Perubahan
                </button>

                <a
                    href="<?= site_url('indicator-responsibilities') ?>"
                    class="btn btn-secondary"
                >
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>