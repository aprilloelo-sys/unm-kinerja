<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Edit Unit Organisasi</h3>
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
            action="<?= site_url('org-units/' . $unit['org_unit_id'] . '/update') ?>"
            method="post"
        >

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Jenis Unit</label>

                <select name="unit_type" class="form-select" required>
                    <option value="">-- Pilih Jenis Unit --</option>

                    <option value="FACULTY"
                        <?= old('unit_type', $unit['unit_type']) === 'FACULTY' ? 'selected' : '' ?>>
                        Fakultas
                    </option>

                    <option value="STUDY_PROGRAM"
                        <?= old('unit_type', $unit['unit_type']) === 'STUDY_PROGRAM' ? 'selected' : '' ?>>
                        Program Studi
                    </option>

                    <option value="SUPPORT_UNIT"
                        <?= old('unit_type', $unit['unit_type']) === 'SUPPORT_UNIT' ? 'selected' : '' ?>>
                        Unit Pendukung
                    </option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Kode Unit</label>

                <input
                    type="text"
                    name="unit_code"
                    class="form-control"
                    value="<?= esc(old('unit_code', $unit['unit_code'])) ?>"
                    maxlength="40"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Unit</label>

                <input
                    type="text"
                    name="unit_name"
                    class="form-control"
                    value="<?= esc(old('unit_name', $unit['unit_name'])) ?>"
                    maxlength="200"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Unit Induk</label>

                <select name="parent_org_unit_id" class="form-select" required>
                    <option value="">-- Pilih Unit Induk --</option>

                    <?php foreach ($parents as $parent): ?>
                        <option
                            value="<?= esc($parent['org_unit_id']) ?>"
                            <?= old('parent_org_unit_id', $unit['parent_org_unit_id']) == $parent['org_unit_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($parent['unit_type']) ?>
                            -
                            <?= esc($parent['unit_name']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Deskripsi</label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="3"
                ><?= esc(old('description', $unit['description'])) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Status</label>

                <select name="is_active" class="form-select" required>
                    <option value="1"
                        <?= old('is_active', $unit['is_active']) == '1' ? 'selected' : '' ?>>
                        Aktif
                    </option>

                    <option value="0"
                        <?= old('is_active', $unit['is_active']) == '0' ? 'selected' : '' ?>>
                        Tidak Aktif
                    </option>
                </select>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Simpan Perubahan
                </button>

                <a href="<?= site_url('org-units') ?>" class="btn btn-secondary">
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>