<?php

namespace App\Controllers;

use Config\Database;

class IndicatorMeasurement extends BaseController
{
    public function index()
    {
        $db = Database::connect();

        $measurements = $db->table('indicator_measurements im')
            ->select([
                'im.measurement_id',
                'im.indicator_id',
                'im.reporting_period_id',
                'im.actual_value',
                'im.measurement_note',
                'im.report_status',
                'im.reported_by',
                'im.reported_at',
                'im.verified_by',
                'im.verified_at',
                'im.created_at',
                'im.updated_at',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'ou.unit_name',
                'p.pillar_code',
                'rp.period_code',
                'rp.period_name',
                'rp.calendar_year'
            ])
            ->join(
                'indicators i',
                'i.indicator_id = im.indicator_id'
            )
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
            ->join(
                'reporting_periods rp',
                'rp.reporting_period_id = im.reporting_period_id'
            )
            ->orderBy('rp.calendar_year', 'DESC')
            ->orderBy('rp.period_code', 'ASC')
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_measurements/index', [
            'title' => 'Realisasi Indikator | UNM Kinerja',
            'pageTitle' => 'Realisasi Indikator',
            'activeMenu' => 'indicator_measurements',
            'measurements' => $measurements
        ]);
    }
        public function create()
    {
        helper('form');

        $db = Database::connect();

        $indicators = $db->table('indicators i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'ou.unit_name',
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

        return view('pages/indicator_measurements/create', [
            'title' => 'Tambah Realisasi Indikator | UNM Kinerja',
            'pageTitle' => 'Tambah Realisasi Indikator',
            'activeMenu' => 'indicator_measurements',
            'indicators' => $indicators,
            'periods' => $periods
        ]);
    }
        public function store()
    {
        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'reporting_period_id' => 'required|is_natural_no_zero',
            'actual_value' => 'required|numeric',
            'measurement_note' => 'permit_empty'
        ];

        if (!$this->validate($rules)) {
            return redirect()->back()->withInput();
        }

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $periodId = (int) $this->request->getPost('reporting_period_id');

        $actualValue = trim(
            (string) $this->request->getPost('actual_value')
        );

        $measurementNote = trim(
            (string) $this->request->getPost('measurement_note')
        );

        // Validasi batas DECIMAL(18,4)
        if (!preg_match('/^-?\d{1,14}(\.\d{1,4})?$/', $actualValue)) {
            return redirect()->back()->withInput()
                ->with('error', 'Nilai realisasi maksimal 14 digit sebelum desimal dan 4 digit setelah desimal.');
        }

        $db = Database::connect();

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

        // Pastikan periode tersedia
        $period = $db->table('reporting_periods')
            ->where('reporting_period_id', $periodId)
            ->get()
            ->getRowArray();

        if (!$period) {
            return redirect()->back()->withInput()
                ->with('error', 'Periode pelaporan tidak ditemukan.');
        }

        // Cek duplikasi indikator dan periode
        $duplicate = $db->table('indicator_measurements')
            ->where('indicator_id', $indicatorId)
            ->where('reporting_period_id', $periodId)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Realisasi untuk indikator dan periode tersebut sudah tersedia.');
        }

        $measurementModel = new \App\Models\IndicatorMeasurementModel();

        $data = [
            'indicator_id' => $indicatorId,
            'reporting_period_id' => $periodId,
            'actual_value' => $actualValue,
            'measurement_note' => $measurementNote === ''
                ? null
                : $measurementNote,
            'report_status' => 'DRAFT'
        ];

        if ($measurementModel->insert($data)) {
            return redirect()->to('/indicator-measurements')
                ->with('success', 'Realisasi indikator berhasil ditambahkan.');
        }

        return redirect()->back()->withInput()
            ->with('error', 'Realisasi indikator gagal ditambahkan.');
    }
        public function edit($id)
    {
        helper('form');

        $measurementModel = new \App\Models\IndicatorMeasurementModel();

        $measurement = $measurementModel->find($id);

        if (!$measurement) {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Data realisasi indikator tidak ditemukan.');
        }

        // Data hanya bisa diedit ketika status masih DRAFT
        if ($measurement['report_status'] !== 'DRAFT') {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Realisasi hanya dapat diedit ketika status masih DRAFT.');
        }

        $db = Database::connect();

        $indicators = $db->table('indicators i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'i.is_active',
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
            ->groupStart()
                ->where('i.is_active', 1)
                ->orWhere('i.indicator_id', $measurement['indicator_id'])
            ->groupEnd()
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        $periods = $db->table('reporting_periods')
            ->orderBy('calendar_year', 'DESC')
            ->orderBy('period_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_measurements/edit', [
            'title' => 'Edit Realisasi Indikator | UNM Kinerja',
            'pageTitle' => 'Edit Realisasi Indikator',
            'activeMenu' => 'indicator_measurements',
            'measurement' => $measurement,
            'indicators' => $indicators,
            'periods' => $periods
        ]);
    }
        public function update($id)
    {
        $measurementModel = new \App\Models\IndicatorMeasurementModel();

        $measurement = $measurementModel->find($id);

        if (!$measurement) {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Data realisasi indikator tidak ditemukan.');
        }

        // Lindungi data yang sudah diproses
        if ($measurement['report_status'] !== 'DRAFT') {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Realisasi hanya dapat diubah ketika status masih DRAFT.');
        }

        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'reporting_period_id' => 'required|is_natural_no_zero',
            'actual_value' => 'required|numeric',
            'measurement_note' => 'permit_empty'
        ];

        if (!$this->validate($rules)) {
            return redirect()->back()->withInput();
        }

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $periodId = (int) $this->request->getPost('reporting_period_id');

        $actualValue = trim(
            (string) $this->request->getPost('actual_value')
        );

        $measurementNote = trim(
            (string) $this->request->getPost('measurement_note')
        );

        // Validasi batas DECIMAL(18,4)
        if (!preg_match('/^-?\d{1,14}(\.\d{1,4})?$/', $actualValue)) {
            return redirect()->back()->withInput()
                ->with('error', 'Nilai realisasi maksimal 14 digit sebelum desimal dan 4 digit setelah desimal.');
        }

        $db = Database::connect();

        // Pastikan indikator tersedia
        $indicator = $db->table('indicators')
            ->where('indicator_id', $indicatorId)
            ->get()
            ->getRowArray();

        if (
            !$indicator ||
            (
                (int) $indicator['is_active'] !== 1 &&
                $indicatorId !== (int) $measurement['indicator_id']
            )
        ) {
            return redirect()->back()->withInput()
                ->with('error', 'Indikator tidak ditemukan atau tidak aktif.');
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

        // Cek duplikasi selain data yang sedang diedit
        $duplicate = $db->table('indicator_measurements')
            ->where('indicator_id', $indicatorId)
            ->where('reporting_period_id', $periodId)
            ->where('measurement_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Realisasi untuk indikator dan periode tersebut sudah tersedia.');
        }

        $data = [
            'indicator_id' => $indicatorId,
            'reporting_period_id' => $periodId,
            'actual_value' => $actualValue,
            'measurement_note' => $measurementNote === ''
                ? null
                : $measurementNote
        ];

        if ($measurementModel->update($id, $data)) {
            return redirect()->to('/indicator-measurements')
                ->with('success', 'Realisasi indikator berhasil diperbarui.');
        }

        return redirect()->back()->withInput()
            ->with('error', 'Realisasi indikator gagal diperbarui.');
    }
        public function delete($id)
    {
        $measurementModel = new \App\Models\IndicatorMeasurementModel();

        $measurement = $measurementModel->find($id);

        if (!$measurement) {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Data realisasi indikator tidak ditemukan.');
        }

        // Hanya realisasi berstatus DRAFT yang boleh dihapus
        if ($measurement['report_status'] !== 'DRAFT') {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Realisasi tidak dapat dihapus karena sudah diproses.');
        }

        $db = Database::connect();

        // Periksa apakah realisasi sudah memiliki bukti
        $hasEvidence = $db->table('measurement_evidence')
            ->where('measurement_id', $id)
            ->countAllResults() > 0;

        if ($hasEvidence) {
            return redirect()->to('/indicator-measurements')
                ->with('error', 'Realisasi tidak dapat dihapus karena sudah memiliki bukti pengukuran.');
        }

        if ($measurementModel->delete($id)) {
            return redirect()->to('/indicator-measurements')
                ->with('success', 'Realisasi indikator berhasil dihapus.');
        }

        return redirect()->to('/indicator-measurements')
            ->with('error', 'Realisasi indikator gagal dihapus.');
    }
}