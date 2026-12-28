<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Tambah Unit Organisasi</h3>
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

        <form action="<?= site_url('org-units/store') ?>" method="post">

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Jenis Unit</label>

                <select name="unit_type" class="form-select" required>
                    <option value="">-- Pilih Jenis Unit --</option>

                    <option value="FACULTY"
                        <?= old('unit_type') === 'FACULTY' ? 'selected' : '' ?>>
                        Fakultas
                    </option>

                    <option value="STUDY_PROGRAM"
                        <?= old('unit_type') === 'STUDY_PROGRAM' ? 'selected' : '' ?>>
                        Program Studi
                    </option>

                    <option value="SUPPORT_UNIT"
                        <?= old('unit_type') === 'SUPPORT_UNIT' ? 'selected' : '' ?>>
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
                    value="<?= esc(old('unit_code')) ?>"
                    maxlength="40"
                    placeholder="Contoh: FIK"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Unit</label>

                <input
                    type="text"
                    name="unit_name"
                    class="form-control"
                    value="<?= esc(old('unit_name')) ?>"
                    maxlength="200"
                    placeholder="Masukkan nama unit"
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
                            <?= old('parent_org_unit_id') == $parent['org_unit_id'] ? 'selected' : '' ?>
                        >
                            <?= esc($parent['unit_type']) ?>
                            -
                            <?= esc($parent['unit_name']) ?>
                        </option>
                    <?php endforeach; ?>

                </select>

                <small class="text-muted">
                    Fakultas harus memiliki induk universitas.
                    Program studi harus memiliki induk fakultas.
                </small>
            </div>

            <div class="mb-3">
                <label class="form-label">Deskripsi</label>

                <textarea
                    name="description"
                    class="form-control"
                    rows="3"
                    placeholder="Masukkan deskripsi unit (opsional)"
                ><?= esc(old('description')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Status</label>

                <select name="is_active" class="form-select" required>
                    <option value="1" <?= old('is_active', '1') == '1' ? 'selected' : '' ?>>
                        Aktif
                    </option>

                    <option value="0" <?= old('is_active') == '0' ? 'selected' : '' ?>>
                        Tidak Aktif
                    </option>
                </select>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Simpan
                </button>

                <a href="<?= site_url('org-units') ?>" class="btn btn-secondary">
                    Kembali
                </a>
            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>