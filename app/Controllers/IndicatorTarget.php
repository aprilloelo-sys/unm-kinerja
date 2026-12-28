<?php

namespace App\Controllers;

use App\Models\IndicatorTargetModel;
use Config\Database;

class IndicatorTarget extends BaseController
{
    public function index()
    {
        $db = Database::connect();

        $targets = $db->table('indicator_targets it')
            ->select([
                'it.target_id',
                'it.indicator_id',
                'it.reporting_period_id',
                'it.target_value',
                'it.target_note',
                'i.indicator_code',
                'i.indicator_name',
                'rp.period_code',
                'rp.period_name',
                'rp.calendar_year'
            ])
            ->join(
                'indicators i',
                'i.indicator_id = it.indicator_id'
            )
            ->join(
                'reporting_periods rp',
                'rp.reporting_period_id = it.reporting_period_id'
            )
            ->orderBy('rp.calendar_year', 'DESC')
            ->orderBy('rp.period_code', 'ASC')
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_targets/index', [
            'title' => 'Target Indikator | UNM Kinerja',
            'pageTitle' => 'Target Indikator',
            'activeMenu' => 'indicator_targets',
            'targets' => $targets
        ]);
    }
        public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        $indicators = $db->table('indicators i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'p.pillar_code'
            ])
            ->join(
                'scope_pillars sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'org_units ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->join(
                'pillars p',
                'p.pillar_id = sp.pillar_id'
            )
            ->where('i.is_active', 1)
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        $periods = $db->table('reporting_periods')
            ->orderBy('calendar_year', 'DESC')
            ->orderBy('period_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_targets/create', [
            'title' => 'Tambah Target Indikator | UNM Kinerja',
            'pageTitle' => 'Tambah Target Indikator',
            'activeMenu' => 'indicator_targets',
            'indicators' => $indicators,
            'periods' => $periods
        ]);
    }


    public function store()
    {
        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'reporting_period_id' => 'required|is_natural_no_zero',
            'target_value' => 'required|numeric',
            'target_note' => 'permit_empty|max_length[500]'
        ];

        if (!$this->validate($rules)) {
            return redirect()->back()->withInput();
        }

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $periodId = (int) $this->request->getPost('reporting_period_id');
        $targetValue = trim($this->request->getPost('target_value'));
        $targetNote = trim($this->request->getPost('target_note'));

        // Validasi batas angka DECIMAL(18,4)
        if (!preg_match('/^-?\d{1,14}(\.\d{1,4})?$/', $targetValue)) {
            return redirect()->back()->withInput()
                ->with('error', 'Nilai target maksimal 14 digit sebelum desimal dan 4 digit setelah desimal.');
        }

        $db = \Config\Database::connect();

        // Pastikan indikator tersedia dan aktif
        $indicator = $db->table('indicators')
            ->where('indicator_id', $indicatorId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$indicator) {
            return redirect()->back()->withInput()
                ->with('error', 'Indikator tidak ditemukan atau tidak aktif.');
        }

        // Pastikan periode pelaporan tersedia
        $period = $db->table('reporting_periods')
            ->where('reporting_period_id', $periodId)
            ->get()
            ->getRowArray();

        if (!$period) {
            return redirect()->back()->withInput()
                ->with('error', 'Periode pelaporan tidak ditemukan.');
        }

        // Cek kombinasi indikator dan periode
        $duplicate = $db->table('indicator_targets')
            ->where('indicator_id', $indicatorId)
            ->where('reporting_period_id', $periodId)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Target untuk indikator dan periode tersebut sudah tersedia.');
        }

        $targetModel = new \App\Models\IndicatorTargetModel();

        $data = [
            'indicator_id' => $indicatorId,
            'reporting_period_id' => $periodId,
            'target_value' => $targetValue,
            'target_note' => $targetNote === '' ? null : $targetNote
        ];

        if ($targetModel->insert($data)) {
            return redirect()->to('/indicator-targets')
                ->with('success', 'Target indikator berhasil ditambahkan.');
        }

        return redirect()->back()->withInput()
            ->with('error', 'Target indikator gagal ditambahkan.');
    }
        public function edit($id)
    {
        helper('form');

        $targetModel = new \App\Models\IndicatorTargetModel();

        $target = $targetModel->find($id);

        if (!$target) {
            return redirect()->to('/indicator-targets')
                ->with('error', 'Data target indikator tidak ditemukan.');
        }

        $db = \Config\Database::connect();

        $indicators = $db->table('indicators i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'i.is_active',
                'ou.unit_code',
                'p.pillar_code'
            ])
            ->join('scope_pillars sp', 'sp.scope_pillar_id = i.scope_pillar_id')
            ->join('org_units ou', 'ou.org_unit_id = sp.org_unit_id')
            ->join('pillars p', 'p.pillar_id = sp.pillar_id')
            ->groupStart()
                ->where('i.is_active', 1)
                ->orWhere('i.indicator_id', $target['indicator_id'])
            ->groupEnd()
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        $periods = $db->table('reporting_periods')
            ->orderBy('calendar_year', 'DESC')
            ->orderBy('period_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_targets/edit', [
            'title' => 'Edit Target Indikator | UNM Kinerja',
            'pageTitle' => 'Edit Target Indikator',
            'activeMenu' => 'indicator_targets',
            'target' => $target,
            'indicators' => $indicators,
            'periods' => $periods
        ]);
    }
        public function update($id)
    {
        $targetModel = new \App\Models\IndicatorTargetModel();

        $target = $targetModel->find($id);

        if (!$target) {
            return redirect()->to('/indicator-targets')
                ->with('error', 'Data target indikator tidak ditemukan.');
        }

        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'reporting_period_id' => 'required|is_natural_no_zero',
            'target_value' => 'required|numeric',
            'target_note' => 'permit_empty|max_length[500]'
        ];

        if (!$this->validate($rules)) {
            return redirect()->back()->withInput();
        }

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $periodId = (int) $this->request->getPost('reporting_period_id');
        $targetValue = trim($this->request->getPost('target_value'));
        $targetNote = trim($this->request->getPost('target_note'));

        // Validasi batas DECIMAL(18,4)
        if (!preg_match('/^-?\d{1,14}(\.\d{1,4})?$/', $targetValue)) {
            return redirect()->back()->withInput()
                ->with('error', 'Nilai target maksimal 14 digit sebelum desimal dan 4 digit setelah desimal.');
        }

        $db = \Config\Database::connect();

        // Pastikan indikator tersedia
        $indicator = $db->table('indicators')
            ->where('indicator_id', $indicatorId)
            ->get()
            ->getRowArray();

        if (!$indicator) {
            return redirect()->back()->withInput()
                ->with('error', 'Indikator tidak ditemukan.');
        }

        // Pastikan periode tersedia
        $period = $db->table('reporting_periods')
            ->where('reporting_period_id', $periodId)
            ->get()
            ->getRowArray();

        if (!$period) {
            return redirect()->back()->withInput()
                ->with('error', 'Periode pelaporan tidak ditemukan.');
        }

        // Cegah duplikasi indikator dan periode
        $duplicate = $db->table('indicator_targets')
            ->where('indicator_id', $indicatorId)
            ->where('reporting_period_id', $periodId)
            ->where('target_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Target untuk indikator dan periode tersebut sudah tersedia.');
        }

        $data = [
            'indicator_id' => $indicatorId,
            'reporting_period_id' => $periodId,
            'target_value' => $targetValue,
            'target_note' => $targetNote === '' ? null : $targetNote
        ];

        if ($targetModel->update($id, $data)) {
            return redirect()->to('/indicator-targets')
                ->with('success', 'Target indikator berhasil diperbarui.');
        }

        return redirect()->back()->withInput()
            ->with('error', 'Target indikator gagal diperbarui.');
    }
        public function delete($id)
    {
        $targetModel = new \App\Models\IndicatorTargetModel();

        $target = $targetModel->find($id);

        if (!$target) {
            return redirect()->to('/indicator-targets')
                ->with('error', 'Data target indikator tidak ditemukan.');
        }

        if ($targetModel->delete($id)) {
            return redirect()->to('/indicator-targets')
                ->with('success', 'Target indikator berhasil dihapus.');
        }

        return redirect()->to('/indicator-targets')
            ->with('error', 'Target indikator gagal dihapus.');
    }
}