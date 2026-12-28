<?= $this->extend('layouts/main') ?>

<?= $this->section('content') ?>

<div class="card">

    <div class="card-header">
        <h3 class="card-title">Form Tambah Pilar Kinerja</h3>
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

        <form action="<?= site_url('pillars/store') ?>" method="post">

            <?= csrf_field() ?>

            <div class="mb-3">
                <label class="form-label">Kode Pilar</label>

                <input
                    type="text"
                    name="pillar_code"
                    class="form-control"
                    value="<?= esc(old('pillar_code')) ?>"
                    maxlength="10"
                    placeholder="Contoh: P6"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Nama Pilar</label>

                <input
                    type="text"
                    name="pillar_name"
                    class="form-control"
                    value="<?= esc(old('pillar_name')) ?>"
                    maxlength="200"
                    placeholder="Masukkan nama pilar"
                    required
                >
            </div>

            <div class="mb-3">
                <label class="form-label">Deskripsi Pilar</label>

                <textarea
                    name="pillar_description"
                    class="form-control"
                    rows="4"
                    placeholder="Masukkan deskripsi pilar"
                ><?= esc(old('pillar_description')) ?></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Urutan Tampilan</label>

                <input
                    type="number"
                    name="display_order"
                    class="form-control"
                    value="<?= esc(old('display_order')) ?>"
                    min="1"
                    max="255"
                    placeholder="Contoh: 6"
                    required
                >

                <small class="text-muted">
                    Urutan tampilan harus berbeda dari pilar lainnya.
                </small>
            </div>

            <div class="d-flex gap-2">

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-save"></i> Simpan
                </button>

                <a href="<?= site_url('pillars') ?>" class="btn btn-secondary">
                    Kembali
                </a>

            </div>

        </form>

    </div>
</div>

<?= $this->endSection() ?>