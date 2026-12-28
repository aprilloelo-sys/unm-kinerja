<?php

namespace App\Controllers;

use App\Models\ScopePillarModel;

class ScopePillar extends BaseController
{
    protected $scopePillarModel;

    public function __construct()
    {
        $this->scopePillarModel = new ScopePillarModel();
    }

    // MENAMPILKAN DAFTAR PEMETAAN PILAR
    public function index()
    {
        $db = \Config\Database::connect();

        $scopePillars = $db->table('scope_pillars AS sp')
            ->select([
                'sp.scope_pillar_id',
                'sp.strategic_focus',
                'ou.unit_code',
                'ou.unit_name',
                'ou.unit_type',
                'p.pillar_code',
                'p.pillar_name',
                'p.display_order'
            ])
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->join(
                'pillars AS p',
                'p.pillar_id = sp.pillar_id'
            )
            ->orderBy('ou.org_unit_id', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/scope_pillars/index', [
            'title'        => 'Pemetaan Pilar | UNM Kinerja',
            'pageTitle'    => 'Pemetaan Pilar',
            'activeMenu'   => 'scope_pillars',
            'scopePillars' => $scopePillars
        ]);
    }

    // MENAMPILKAN FORM TAMBAH PEMETAAN PILAR
    public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        // Mengambil unit akademik yang masih aktif
        $orgUnits = $db->table('org_units')
            ->whereIn('unit_type', [
                'UNIVERSITY',
                'FACULTY',
                'STUDY_PROGRAM'
            ])
            ->where('is_active', 1)
            ->orderBy('unit_name', 'ASC')
            ->get()
            ->getResultArray();

        // Mengambil seluruh pilar
        $pillars = $db->table('pillars')
            ->orderBy('display_order', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/scope_pillars/create', [
            'title'      => 'Tambah Pemetaan Pilar | UNM Kinerja',
            'pageTitle'  => 'Tambah Pemetaan Pilar',
            'activeMenu' => 'scope_pillars',
            'orgUnits'   => $orgUnits,
            'pillars'    => $pillars
        ]);
    }

    // MENYIMPAN PEMETAAN PILAR BARU
    public function store()
    {
        $rules = [
            'org_unit_id' => 'required|integer',
            'pillar_id' => 'required|integer',
            'strategic_focus' => 'permit_empty'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('scope-pillars/create'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $orgUnitId = (int) $this->request->getPost('org_unit_id');
        $pillarId = (int) $this->request->getPost('pillar_id');

        // Memastikan unit organisasi tersedia dan sesuai kategori
        $orgUnit = $db->table('org_units')
            ->where('org_unit_id', $orgUnitId)
            ->whereIn('unit_type', [
                'UNIVERSITY',
                'FACULTY',
                'STUDY_PROGRAM'
            ])
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$orgUnit) {
            return redirect()
                ->to(site_url('scope-pillars/create'))
                ->withInput()
                ->with('custom_error', 'Unit organisasi tidak ditemukan, tidak aktif, atau bukan unit akademik.');
        }

        // Memastikan pilar tersedia
        $pillar = $db->table('pillars')
            ->where('pillar_id', $pillarId)
            ->get()
            ->getRowArray();

        if (!$pillar) {
            return redirect()
                ->to(site_url('scope-pillars/create'))
                ->withInput()
                ->with('custom_error', 'Pilar kinerja tidak ditemukan.');
        }

        // Memeriksa kombinasi unit dan pilar agar tidak duplikat
        $duplicate = $db->table('scope_pillars')
            ->where('org_unit_id', $orgUnitId)
            ->where('pillar_id', $pillarId)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('scope-pillars/create'))
                ->withInput()
                ->with('custom_error', 'Pemetaan unit organisasi dengan pilar tersebut sudah tersedia.');
        }

        $data = [
            'org_unit_id'    => $orgUnitId,
            'pillar_id'      => $pillarId,
            'strategic_focus' => trim(
                (string) $this->request->getPost('strategic_focus')
            )
        ];

        try {
            $inserted = $this->scopePillarModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('scope-pillars/create'))
                    ->withInput()
                    ->with('custom_error', 'Pemetaan pilar gagal disimpan.');
            }

            return redirect()
                ->to(site_url('scope-pillars'))
                ->with('success', 'Pemetaan pilar berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan pemetaan pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('scope-pillars/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan pemetaan pilar.');
        }
    }

    // MENAMPILKAN FORM EDIT PEMETAAN PILAR
    public function edit($id)
    {
        helper('form');

        $scopePillar = $this->scopePillarModel->find($id);

        if (!$scopePillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan pilar tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Mengambil unit akademik yang aktif,
        // serta tetap menyertakan unit yang sedang digunakan
        $orgUnits = $db->table('org_units')
            ->whereIn('unit_type', [
                'UNIVERSITY',
                'FACULTY',
                'STUDY_PROGRAM'
            ])
            ->groupStart()
                ->where('is_active', 1)
                ->orWhere('org_unit_id', $scopePillar['org_unit_id'])
            ->groupEnd()
            ->orderBy('unit_name', 'ASC')
            ->get()
            ->getResultArray();

        // Mengambil daftar pilar
        $pillars = $db->table('pillars')
            ->orderBy('display_order', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/scope_pillars/edit', [
            'title'        => 'Edit Pemetaan Pilar | UNM Kinerja',
            'pageTitle'    => 'Edit Pemetaan Pilar',
            'activeMenu'   => 'scope_pillars',
            'scopePillar'  => $scopePillar,
            'orgUnits'     => $orgUnits,
            'pillars'      => $pillars
        ]);
    }

    // MEMPERBARUI DATA PEMETAAN PILAR
    public function update($id)
    {
        $scopePillar = $this->scopePillarModel->find($id);

        if (!$scopePillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan pilar tidak ditemukan.'
            );
        }

        $rules = [
            'org_unit_id' => 'required|is_natural_no_zero',
            'pillar_id' => 'required|is_natural_no_zero',
            'strategic_focus' => 'permit_empty'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $orgUnitId = (int) $this->request->getPost('org_unit_id');
        $pillarId = (int) $this->request->getPost('pillar_id');

        // Memastikan unit organisasi tersedia dan termasuk unit akademik
        $orgUnit = $db->table('org_units')
            ->where('org_unit_id', $orgUnitId)
            ->whereIn('unit_type', [
                'UNIVERSITY',
                'FACULTY',
                'STUDY_PROGRAM'
            ])
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        // Unit lama tetap boleh digunakan walaupun statusnya tidak aktif
        if (
            !$orgUnit &&
            $orgUnitId !== (int) $scopePillar['org_unit_id']
        ) {
            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit organisasi tidak ditemukan atau tidak aktif.');
        }

        // Memastikan pilar tersedia
        $pillar = $db->table('pillars')
            ->where('pillar_id', $pillarId)
            ->get()
            ->getRowArray();

        if (!$pillar) {
            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Pilar kinerja tidak ditemukan.');
        }

        // Memeriksa apakah kombinasi unit dan pilar sudah digunakan
        $duplicate = $db->table('scope_pillars')
            ->where('org_unit_id', $orgUnitId)
            ->where('pillar_id', $pillarId)
            ->where('scope_pillar_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Kombinasi unit dan pilar tersebut sudah tersedia.');
        }

        // Memeriksa apakah pemetaan sudah digunakan oleh indikator
        $indicatorsCount = $db->table('indicators')
            ->where('scope_pillar_id', $id)
            ->countAllResults();

        $relationChanged =
            $orgUnitId !== (int) $scopePillar['org_unit_id'] ||
            $pillarId !== (int) $scopePillar['pillar_id'];

        if ($indicatorsCount > 0 && $relationChanged) {
            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput()
                ->with(
                    'custom_error',
                    'Unit atau pilar tidak dapat diubah karena pemetaan sudah digunakan oleh indikator. Kamu masih bisa mengubah fokus strategis.'
                );
        }

        $data = [
            'org_unit_id'    => $orgUnitId,
            'pillar_id'      => $pillarId,
            'strategic_focus' => trim(
                (string) $this->request->getPost('strategic_focus')
            )
        ];

        try {
            $updated = $this->scopePillarModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('scope-pillars/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Pemetaan pilar gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('scope-pillars'))
                ->with('success', 'Pemetaan pilar berhasil diperbarui.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal memperbarui pemetaan pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('scope-pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui pemetaan pilar.');
        }
    }

    // MENGHAPUS PEMETAAN PILAR
    public function delete($id)
    {
        $scopePillar = $this->scopePillarModel->find($id);

        if (!$scopePillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan pilar tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Memeriksa apakah pemetaan sudah digunakan oleh indikator
        $indicatorsCount = $db->table('indicators')
            ->where('scope_pillar_id', $id)
            ->countAllResults();

        if ($indicatorsCount > 0) {
            return redirect()
                ->to(site_url('scope-pillars'))
                ->with(
                    'error',
                    'Pemetaan tidak dapat dihapus karena masih digunakan oleh indikator kinerja.'
                );
        }

        try {
            $deleted = $this->scopePillarModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('scope-pillars'))
                    ->with('error', 'Pemetaan pilar gagal dihapus.');
            }

            return redirect()
                ->to(site_url('scope-pillars'))
                ->with('success', 'Pemetaan pilar berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus pemetaan pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('scope-pillars'))
                ->with(
                    'error',
                    'Pemetaan tidak dapat dihapus karena masih terhubung dengan data lain.'
                );
        }
    }
}