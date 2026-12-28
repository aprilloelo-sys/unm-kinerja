<?php

namespace App\Controllers;

use App\Models\OrgUnitModel;

class OrgUnit extends BaseController
{
    protected $orgUnitModel;

    public function __construct()
    {
        $this->orgUnitModel = new OrgUnitModel();
    }

    // MENAMPILKAN DAFTAR UNIT ORGANISASI
    public function index()
    {
        $db = \Config\Database::connect();

        $orgUnits = $db->table('org_units AS child')
            ->select('child.*, parent.unit_name AS parent_name')
            ->join(
                'org_units AS parent',
                'parent.org_unit_id = child.parent_org_unit_id',
                'left'
            )
            ->orderBy('child.org_unit_id', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/org_units/index', [
            'title'      => 'Unit Organisasi | UNM Kinerja',
            'pageTitle'  => 'Unit Organisasi',
            'activeMenu' => 'org_units',
            'orgUnits'   => $orgUnits
        ]);
    }

    // MENAMPILKAN FORM TAMBAH UNIT
    public function create()
    {
        helper('form');

        $parents = $this->orgUnitModel
            ->where('is_active', 1)
            ->orderBy('unit_name', 'ASC')
            ->findAll();

        return view('pages/org_units/create', [
            'title'      => 'Tambah Unit Organisasi | UNM Kinerja',
            'pageTitle'  => 'Tambah Unit Organisasi',
            'activeMenu' => 'org_units',
            'parents'    => $parents
        ]);
    }

    // MENYIMPAN UNIT BARU
    public function store()
    {
        $rules = [
            'unit_type' => 'required|in_list[FACULTY,STUDY_PROGRAM,SUPPORT_UNIT]',
            'unit_code' => 'required|max_length[40]|is_unique[org_units.unit_code]',
            'unit_name' => 'required|max_length[200]',
            'description' => 'permit_empty',
            'is_active' => 'required|in_list[0,1]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput();
        }

        $unitType = $this->request->getPost('unit_type');
        $parentId = trim((string) $this->request->getPost('parent_org_unit_id'));

        if ($parentId === '' || !ctype_digit($parentId)) {
            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput()
                ->with('custom_error', 'Silakan pilih unit induk yang valid.');
        }

        $db = \Config\Database::connect();

        $parent = $db->table('org_units')
            ->where('org_unit_id', (int) $parentId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$parent) {
            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput()
                ->with('custom_error', 'Unit induk tidak ditemukan atau tidak aktif.');
        }

        if (
            $unitType === 'FACULTY' &&
            $parent['unit_type'] !== 'UNIVERSITY'
        ) {
            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput()
                ->with('custom_error', 'Unit induk fakultas harus berupa universitas.');
        }

        if (
            $unitType === 'STUDY_PROGRAM' &&
            $parent['unit_type'] !== 'FACULTY'
        ) {
            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput()
                ->with('custom_error', 'Unit induk program studi harus berupa fakultas.');
        }

        $data = [
            'parent_org_unit_id' => (int) $parentId,
            'unit_type'          => $unitType,
            'unit_code'          => strtoupper(trim($this->request->getPost('unit_code'))),
            'unit_name'          => trim($this->request->getPost('unit_name')),
            'description'        => trim((string) $this->request->getPost('description')),
            'is_active'          => (int) $this->request->getPost('is_active')
        ];

        try {
            $this->orgUnitModel->insert($data);

            return redirect()
                ->to(site_url('org-units'))
                ->with('success', 'Unit organisasi berhasil ditambahkan.');

        } catch (\Throwable $e) {
            log_message('error', 'Gagal menyimpan unit organisasi: ' . $e->getMessage());

            return redirect()
                ->to(site_url('org-units/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan data.');
        }
    }

    // MENAMPILKAN FORM EDIT
    public function edit($id)
    {
        helper('form');

        $unit = $this->orgUnitModel->find($id);

        if (!$unit || $unit['unit_type'] === 'UNIVERSITY') {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Unit organisasi tidak ditemukan atau tidak dapat diedit.'
            );
        }

        $parents = $this->orgUnitModel
            ->where('is_active', 1)
            ->where('org_unit_id !=', $id)
            ->orderBy('unit_name', 'ASC')
            ->findAll();

        return view('pages/org_units/edit', [
            'title'      => 'Edit Unit Organisasi | UNM Kinerja',
            'pageTitle'  => 'Edit Unit Organisasi',
            'activeMenu' => 'org_units',
            'unit'       => $unit,
            'parents'    => $parents
        ]);
    }

    // MEMPERBARUI DATA UNIT
    public function update($id)
    {
        $unit = $this->orgUnitModel->find($id);

        if (!$unit || $unit['unit_type'] === 'UNIVERSITY') {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Unit organisasi tidak ditemukan atau tidak dapat diedit.'
            );
        }

        $rules = [
            'unit_type' => 'required|in_list[FACULTY,STUDY_PROGRAM,SUPPORT_UNIT]',
            'unit_code' => 'required|max_length[40]',
            'unit_name' => 'required|max_length[200]',
            'description' => 'permit_empty',
            'is_active' => 'required|in_list[0,1]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $unitType = $this->request->getPost('unit_type');
        $unitCode = strtoupper(trim($this->request->getPost('unit_code')));
        $parentId = trim((string) $this->request->getPost('parent_org_unit_id'));

        // Memeriksa kode agar tidak digunakan unit lain
        $duplicate = $db->table('org_units')
            ->where('unit_code', $unitCode)
            ->where('org_unit_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Kode unit sudah digunakan oleh unit lain.');
        }

        if ($parentId === '' || !ctype_digit($parentId)) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Silakan pilih unit induk yang valid.');
        }

        if ((int) $parentId === (int) $id) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit tidak boleh menjadi induk bagi dirinya sendiri.');
        }

        $parent = $db->table('org_units')
            ->where('org_unit_id', (int) $parentId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$parent) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit induk tidak ditemukan atau tidak aktif.');
        }

        if (
            $unitType === 'FACULTY' &&
            $parent['unit_type'] !== 'UNIVERSITY'
        ) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit induk fakultas harus berupa universitas.');
        }

        if (
            $unitType === 'STUDY_PROGRAM' &&
            $parent['unit_type'] !== 'FACULTY'
        ) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit induk program studi harus berupa fakultas.');
        }

        // Unit yang memiliki anak tidak boleh diubah jenisnya
        $childrenCount = $db->table('org_units')
            ->where('parent_org_unit_id', $id)
            ->countAllResults();

        if ($childrenCount > 0 && $unitType !== $unit['unit_type']) {
            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Jenis unit tidak dapat diubah karena masih memiliki unit turunan.');
        }

        $data = [
            'parent_org_unit_id' => (int) $parentId,
            'unit_type'          => $unitType,
            'unit_code'          => $unitCode,
            'unit_name'          => trim($this->request->getPost('unit_name')),
            'description'        => trim((string) $this->request->getPost('description')),
            'is_active'          => (int) $this->request->getPost('is_active')
        ];

        try {
            $updated = $this->orgUnitModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('org-units/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Data gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('org-units'))
                ->with('success', 'Unit organisasi berhasil diperbarui.');

        } catch (\Throwable $e) {
            log_message('error', 'Gagal memperbarui unit organisasi: ' . $e->getMessage());

            return redirect()
                ->to(site_url('org-units/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui data.');
        }
    }


    // MENGHAPUS UNIT ORGANISASI
    public function delete($id)
    {
        $unit = $this->orgUnitModel->find($id);

        if (!$unit) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Unit organisasi tidak ditemukan.'
            );
        }

        // Universitas utama tidak boleh dihapus
        if ($unit['unit_type'] === 'UNIVERSITY') {
            return redirect()
                ->to(site_url('org-units'))
                ->with('error', 'Universitas utama tidak dapat dihapus.');
        }

        $db = \Config\Database::connect();

        // Memeriksa apakah unit masih memiliki unit turunan
        $childrenCount = $db->table('org_units')
            ->where('parent_org_unit_id', $id)
            ->countAllResults();

        // Memeriksa hubungan dengan pemetaan pilar
        $scopeCount = $db->table('scope_pillars')
            ->where('org_unit_id', $id)
            ->countAllResults();

        // Memeriksa hubungan dengan tanggung jawab indikator
        $responsibilityCount = $db->table('indicator_responsibilities')
            ->where('org_unit_id', $id)
            ->countAllResults();

        // Menolak penghapusan jika masih memiliki hubungan
        if (
            $childrenCount > 0 ||
            $scopeCount > 0 ||
            $responsibilityCount > 0
        ) {
            return redirect()
                ->to(site_url('org-units'))
                ->with(
                    'error',
                    'Unit tidak dapat dihapus karena masih memiliki unit turunan atau digunakan oleh data kinerja.'
                );
        }

        try {
            $deleted = $this->orgUnitModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('org-units'))
                    ->with('error', 'Unit organisasi gagal dihapus.');
            }

            return redirect()
                ->to(site_url('org-units'))
                ->with('success', 'Unit organisasi berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus unit organisasi: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('org-units'))
                ->with(
                    'error',
                    'Unit tidak dapat dihapus karena masih terhubung dengan data lain.'
                );
        }
    }
}