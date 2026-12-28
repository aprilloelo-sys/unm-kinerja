<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Edit Pemetaan Pilar</h3>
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
            action="<?= site_url('scope-pillars/' . $scopePillar['scope_pillar_id'] . '/update') ?>"
            method="post"
        >

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Unit Organisasi</label>

                <select name="org_unit_id" class="form-select" required>

                    <option value="">-- Pilih Unit Organisasi --</option>

                    <?php foreach ($orgUnits as $unit): ?>
                        <option
                            value="<?= esc($unit['org_unit_id']) ?>"
                            <?= old('org_unit_id', $scopePillar['org_unit_id']) == $unit['org_unit_id'] ? 'selected' : '' ?>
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
                <label class="form-label">Pilar Kinerja</label>

                <select name="pillar_id" class="form-select" required>

                    <option value="">-- Pilih Pilar Kinerja --</option>

                    <?php foreach ($pillars as $pillar): ?>
                        <option
                            value="<?= esc($pillar['pillar_id']) ?>"
                            <?= old('pillar_id', $scopePillar['pillar_id']) == $pillar['pillar_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($pillar['pillar_code']) ?>
                            -
                            <?= esc($pillar['pillar_name']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Fokus Strategis</label>

                <textarea
                    name="strategic_focus"
                    class="form-control"
                    rows="4"
                    placeholder="Masukkan fokus strategis"
                ><?= esc(old('strategic_focus', $scopePillar['strategic_focus'])) ?></textarea>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i>
                    Simpan Perubahan
                </button>

                <a href="<?= site_url('scope-pillars') ?>" class="btn btn-secondary">
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>