<?php

namespace App\Controllers;

use App\Models\IndicatorModel;

class Indicator extends BaseController
{
    protected $indicatorModel;

    public function __construct()
    {
        $this->indicatorModel = new IndicatorModel();
    }

    // MENAMPILKAN DAFTAR INDIKATOR KINERJA
    public function index()
    {
        $db = \Config\Database::connect();

        $indicators = $db->table('indicators AS i')
            ->select([
                'i.*',
                'sp.scope_pillar_id',
                'ou.unit_code',
                'ou.unit_name',
                'ou.unit_type',
                'p.pillar_code',
                'p.pillar_name'
            ])
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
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
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicators/index', [
            'title'       => 'Indikator Kinerja | UNM Kinerja',
            'pageTitle'   => 'Indikator Kinerja',
            'activeMenu'  => 'indicators',
            'indicators'  => $indicators
        ]);
    }

    // MENAMPILKAN FORM TAMBAH INDIKATOR
    public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        $scopePillars = $db->table('scope_pillars AS sp')
            ->select([
                'sp.scope_pillar_id',
                'ou.unit_code',
                'ou.unit_name',
                'p.pillar_code',
                'p.pillar_name'
            ])
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->join(
                'pillars AS p',
                'p.pillar_id = sp.pillar_id'
            )
            ->where('ou.is_active', 1)
            ->orderBy('ou.unit_name', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicators/create', [
            'title'        => 'Tambah Indikator Kinerja | UNM Kinerja',
            'pageTitle'    => 'Tambah Indikator Kinerja',
            'activeMenu'   => 'indicators',
            'scopePillars' => $scopePillars
        ]);
    }

    // MENYIMPAN INDIKATOR BARU
    public function store()
    {
        $rules = [
            'scope_pillar_id' => 'required|is_natural_no_zero',
            'indicator_code' => 'required|max_length[70]',
            'indicator_name' => 'required|max_length[255]',
            'operational_definition' => 'required',
            'calculation_formula' => 'permit_empty',
            'unit_label' => 'required|max_length[50]',
            'measurement_type' => 'required|in_list[PERIODIC,CUMULATIVE,SNAPSHOT]',
            'annual_aggregation' => 'required|in_list[SUM,LAST_VALUE,AVERAGE]',
            'direction' => 'required|in_list[HIGHER_BETTER,LOWER_BETTER]',
            'data_source' => 'permit_empty|max_length[255]',
            'is_active' => 'required|in_list[0,1]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicators/create'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $scopePillarId = (int) $this->request->getPost('scope_pillar_id');

        $indicatorCode = strtoupper(
            trim($this->request->getPost('indicator_code'))
        );

        // Memastikan pemetaan pilar tersedia dan unitnya aktif
        $scopePillar = $db->table('scope_pillars AS sp')
            ->select('sp.scope_pillar_id')
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('sp.scope_pillar_id', $scopePillarId)
            ->where('ou.is_active', 1)
            ->get()
            ->getRowArray();

        if (!$scopePillar) {
            return redirect()
                ->to(site_url('indicators/create'))
                ->withInput()
                ->with('custom_error', 'Pemetaan pilar tidak ditemukan atau unit organisasi tidak aktif.');
        }

        // Memeriksa duplikasi kode pada pemetaan yang sama
        $duplicate = $db->table('indicators')
            ->where('scope_pillar_id', $scopePillarId)
            ->where('indicator_code', $indicatorCode)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicators/create'))
                ->withInput()
                ->with('custom_error', 'Kode indikator sudah digunakan pada pemetaan pilar tersebut.');
        }

        $data = [
            'scope_pillar_id'       => $scopePillarId,
            'indicator_code'        => $indicatorCode,
            'indicator_name'        => trim($this->request->getPost('indicator_name')),
            'operational_definition' => trim($this->request->getPost('operational_definition')),
            'calculation_formula'   => trim((string) $this->request->getPost('calculation_formula')),
            'unit_label'            => trim($this->request->getPost('unit_label')),
            'measurement_type'      => $this->request->getPost('measurement_type'),
            'annual_aggregation'    => $this->request->getPost('annual_aggregation'),
            'direction'             => $this->request->getPost('direction'),
            'data_source'           => trim((string) $this->request->getPost('data_source')),
            'is_active'             => (int) $this->request->getPost('is_active')
        ];

        try {
            $inserted = $this->indicatorModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('indicators/create'))
                    ->withInput()
                    ->with('custom_error', 'Indikator gagal disimpan.');
            }

            return redirect()
                ->to(site_url('indicators'))
                ->with('success', 'Indikator kinerja berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicators/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan indikator.');
        }
    }

    // MENAMPILKAN FORM EDIT INDIKATOR
    public function edit($id)
    {
        helper('form');

        $indicator = $this->indicatorModel->find($id);

        if (!$indicator) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data indikator kinerja tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Mengambil daftar pemetaan pilar yang unitnya aktif.
        // Pemetaan yang sedang digunakan tetap disertakan.
        $scopePillars = $db->table('scope_pillars AS sp')
            ->select([
                'sp.scope_pillar_id',
                'ou.unit_code',
                'ou.unit_name',
                'ou.is_active',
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
            ->groupStart()
                ->where('ou.is_active', 1)
                ->orWhere('sp.scope_pillar_id', $indicator['scope_pillar_id'])
            ->groupEnd()
            ->orderBy('ou.unit_name', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicators/edit', [
            'title'        => 'Edit Indikator Kinerja | UNM Kinerja',
            'pageTitle'    => 'Edit Indikator Kinerja',
            'activeMenu'   => 'indicators',
            'indicator'    => $indicator,
            'scopePillars' => $scopePillars
        ]);
    }

    // MEMPERBARUI DATA INDIKATOR
    public function update($id)
    {
        $indicator = $this->indicatorModel->find($id);

        if (!$indicator) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data indikator kinerja tidak ditemukan.'
            );
        }

        $rules = [
            'scope_pillar_id' => 'required|is_natural_no_zero',
            'indicator_code' => 'required|max_length[70]',
            'indicator_name' => 'required|max_length[255]',
            'operational_definition' => 'required',
            'calculation_formula' => 'permit_empty',
            'unit_label' => 'required|max_length[50]',
            'measurement_type' => 'required|in_list[PERIODIC,CUMULATIVE,SNAPSHOT]',
            'annual_aggregation' => 'required|in_list[SUM,LAST_VALUE,AVERAGE]',
            'direction' => 'required|in_list[HIGHER_BETTER,LOWER_BETTER]',
            'data_source' => 'permit_empty|max_length[255]',
            'is_active' => 'required|in_list[0,1]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $scopePillarId = (int) $this->request->getPost('scope_pillar_id');

        $indicatorCode = strtoupper(
            trim($this->request->getPost('indicator_code'))
        );

        // Memastikan pemetaan pilar tersedia
        $scopePillar = $db->table('scope_pillars AS sp')
            ->select([
                'sp.scope_pillar_id',
                'ou.is_active'
            ])
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('sp.scope_pillar_id', $scopePillarId)
            ->get()
            ->getRowArray();

        if (!$scopePillar) {
            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Pemetaan unit dan pilar tidak ditemukan.');
        }

        // Pemetaan lama tetap boleh digunakan jika unit sudah tidak aktif
        if (
            !$scopePillar['is_active'] &&
            $scopePillarId !== (int) $indicator['scope_pillar_id']
        ) {
            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Pemetaan baru harus menggunakan unit organisasi yang aktif.');
        }

        // Memeriksa duplikasi kode pada pemetaan yang sama
        $duplicate = $db->table('indicators')
            ->where('scope_pillar_id', $scopePillarId)
            ->where('indicator_code', $indicatorCode)
            ->where('indicator_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Kode indikator sudah digunakan pada pemetaan tersebut.');
        }

        // Memeriksa apakah indikator sudah memiliki relasi
        $alignmentCount = $db->table('indicator_alignments')
            ->groupStart()
                ->where('parent_indicator_id', $id)
                ->orWhere('child_indicator_id', $id)
            ->groupEnd()
            ->countAllResults();

        $responsibilityCount = $db->table('indicator_responsibilities')
            ->where('indicator_id', $id)
            ->countAllResults();

        $targetCount = $db->table('indicator_targets')
            ->where('indicator_id', $id)
            ->countAllResults();

        $measurementCount = $db->table('indicator_measurements')
            ->where('indicator_id', $id)
            ->countAllResults();

        $hasRelations =
            $alignmentCount > 0 ||
            $responsibilityCount > 0 ||
            $targetCount > 0 ||
            $measurementCount > 0;

        // Mencegah pemindahan indikator yang sudah digunakan
        if (
            $hasRelations &&
            $scopePillarId !== (int) $indicator['scope_pillar_id']
        ) {
            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput()
                ->with(
                    'custom_error',
                    'Pemetaan indikator tidak dapat diubah karena sudah digunakan oleh data kinerja lainnya.'
                );
        }

        $data = [
            'scope_pillar_id'        => $scopePillarId,
            'indicator_code'         => $indicatorCode,
            'indicator_name'         => trim($this->request->getPost('indicator_name')),
            'operational_definition' => trim($this->request->getPost('operational_definition')),
            'calculation_formula'    => trim((string) $this->request->getPost('calculation_formula')),
            'unit_label'             => trim($this->request->getPost('unit_label')),
            'measurement_type'       => $this->request->getPost('measurement_type'),
            'annual_aggregation'     => $this->request->getPost('annual_aggregation'),
            'direction'              => $this->request->getPost('direction'),
            'data_source'            => trim((string) $this->request->getPost('data_source')),
            'is_active'              => (int) $this->request->getPost('is_active')
        ];

        try {
            $updated = $this->indicatorModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('indicators/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Indikator gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('indicators'))
                ->with('success', 'Indikator kinerja berhasil diperbarui.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal memperbarui indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicators/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui indikator.');
        }
    }

    // MENGHAPUS INDIKATOR KINERJA
    public function delete($id)
    {
        $indicator = $this->indicatorModel->find($id);

        if (!$indicator) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data indikator kinerja tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Memeriksa relasi indikator induk maupun indikator turunan
        $alignmentCount = $db->table('indicator_alignments')
            ->groupStart()
                ->where('parent_indicator_id', $id)
                ->orWhere('child_indicator_id', $id)
            ->groupEnd()
            ->countAllResults();

        // Memeriksa tanggung jawab indikator
        $responsibilityCount = $db->table('indicator_responsibilities')
            ->where('indicator_id', $id)
            ->countAllResults();

        // Memeriksa target indikator
        $targetCount = $db->table('indicator_targets')
            ->where('indicator_id', $id)
            ->countAllResults();

        // Memeriksa realisasi pengukuran indikator
        $measurementCount = $db->table('indicator_measurements')
            ->where('indicator_id', $id)
            ->countAllResults();

        // Menolak penghapusan jika masih memiliki relasi
        if (
            $alignmentCount > 0 ||
            $responsibilityCount > 0 ||
            $targetCount > 0 ||
            $measurementCount > 0
        ) {
            return redirect()
                ->to(site_url('indicators'))
                ->with(
                    'error',
                    'Indikator tidak dapat dihapus karena masih digunakan oleh data kinerja lainnya.'
                );
        }

        try {
            $deleted = $this->indicatorModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('indicators'))
                    ->with('error', 'Indikator kinerja gagal dihapus.');
            }

            return redirect()
                ->to(site_url('indicators'))
                ->with('success', 'Indikator kinerja berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicators'))
                ->with(
                    'error',
                    'Indikator tidak dapat dihapus karena masih terhubung dengan data lain.'
                );
        }
    }
}