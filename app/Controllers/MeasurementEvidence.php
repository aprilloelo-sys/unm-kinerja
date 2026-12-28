<?php

namespace App\Controllers;

use Config\Database;

class MeasurementEvidence extends BaseController
{
    public function index()
    {
        $db = Database::connect();

        $evidences = $db->table('measurement_evidence me')
            ->select([
                'me.evidence_id',
                'me.measurement_id',
                'me.evidence_title',
                'me.evidence_type',
                'me.evidence_url',
                'me.evidence_description',
                'me.uploaded_at',

                'im.indicator_id',
                'im.reporting_period_id',
                'im.actual_value',
                'im.report_status',

                'i.indicator_code',
                'i.indicator_name',

                'ou.unit_code',
                'ou.unit_name',

                'rp.period_code',
                'rp.period_name',
                'rp.calendar_year'
            ])
            ->join(
                'indicator_measurements im',
                'im.measurement_id = me.measurement_id'
            )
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
                'reporting_periods rp',
                'rp.reporting_period_id = im.reporting_period_id'
            )
            ->orderBy('me.uploaded_at', 'DESC')
            ->orderBy('me.evidence_id', 'DESC')
            ->get()
            ->getResultArray();

        return view('pages/measurement_evidence/index', [
            'title' => 'Bukti Pengukuran | UNM Kinerja',
            'pageTitle' => 'Bukti Pengukuran',
            'activeMenu' => 'measurement_evidence',
            'evidences' => $evidences
        ]);
    }
        public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        $measurements = $db->table('indicator_measurements im')
            ->select([
                'im.measurement_id',
                'im.actual_value',
                'im.report_status',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'rp.period_name'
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
                'reporting_periods rp',
                'rp.reporting_period_id = im.reporting_period_id'
            )
            ->orderBy('im.measurement_id', 'DESC')
            ->get()
            ->getResultArray();

        return view('pages/measurement_evidence/create', [
            'title' => 'Tambah Bukti Pengukuran | UNM Kinerja',
            'pageTitle' => 'Tambah Bukti Pengukuran',
            'activeMenu' => 'measurement_evidence',
            'measurements' => $measurements
        ]);
    }
        public function store()
    {
        $rules = [
            'measurement_id' => [
                'label' => 'Data Realisasi',
                'rules' => 'required|integer'
            ],
            'evidence_title' => [
                'label' => 'Judul Bukti',
                'rules' => 'required|max_length[255]'
            ],
            'evidence_type' => [
                'label' => 'Jenis Bukti',
                'rules' => 'permit_empty|max_length[80]'
            ],
            'evidence_url' => [
                'label' => 'URL Bukti',
                'rules' => 'required|valid_url|max_length[1000]'
            ],
            'evidence_description' => [
                'label' => 'Deskripsi Bukti',
                'rules' => 'permit_empty'
            ]
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->back()
                ->withInput()
                ->with('errors', $this->validator->getErrors());
        }

        $db = \Config\Database::connect();

        // Pastikan measurement_id benar-benar tersedia.
        $measurement = $db->table('indicator_measurements')
            ->where('measurement_id', $this->request->getPost('measurement_id'))
            ->get()
            ->getRowArray();

        if (!$measurement) {
            return redirect()
                ->back()
                ->withInput()
                ->with('error', 'Data realisasi indikator tidak ditemukan.');
        }

        $url = trim($this->request->getPost('evidence_url'));

        // Batasi tautan hanya menggunakan protokol HTTP atau HTTPS.
        if (!preg_match('/^https?:\/\//i', $url)) {
            return redirect()
                ->back()
                ->withInput()
                ->with('error', 'URL bukti harus menggunakan HTTP atau HTTPS.');
        }

        $model = new \App\Models\MeasurementEvidenceModel();

        $data = [
            'measurement_id' => $measurement['measurement_id'],
            'evidence_title' => trim($this->request->getPost('evidence_title')),
            'evidence_type' => $this->request->getPost('evidence_type')
                ? trim($this->request->getPost('evidence_type'))
                : null,
            'evidence_url' => $url,
            'evidence_description' => $this->request->getPost('evidence_description')
                ? trim($this->request->getPost('evidence_description'))
                : null
        ];

        if ($model->insert($data)) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('success', 'Bukti pengukuran berhasil ditambahkan.');
        }

        return redirect()
            ->back()
            ->withInput()
            ->with('error', 'Bukti pengukuran gagal ditambahkan.');
    }
        public function edit($id = null)
    {
        $db = \Config\Database::connect();

        // Ambil data bukti berdasarkan ID.
        $evidence = $db->table('measurement_evidence')
            ->where('evidence_id', $id)
            ->get()
            ->getRowArray();

        if (!$evidence) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('error', 'Data bukti pengukuran tidak ditemukan.');
        }

        // Ambil daftar realisasi untuk pilihan dropdown.
        $measurements = $db->table('indicator_measurements im')
            ->select([
                'im.measurement_id',
                'im.actual_value',
                'im.report_status',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'rp.period_name'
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
                'reporting_periods rp',
                'rp.reporting_period_id = im.reporting_period_id'
            )
            ->orderBy('im.measurement_id', 'DESC')
            ->get()
            ->getResultArray();

        return view('pages/measurement_evidence/edit', [
            'title' => 'Edit Bukti Pengukuran | UNM Kinerja',
            'pageTitle' => 'Edit Bukti Pengukuran',
            'activeMenu' => 'measurement_evidence',
            'evidence' => $evidence,
            'measurements' => $measurements
        ]);
    }
        public function update($id = null)
    {
        $model = new \App\Models\MeasurementEvidenceModel();

        // Pastikan data bukti tersedia.
        $evidence = $model->find($id);

        if (!$evidence) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('error', 'Data bukti pengukuran tidak ditemukan.');
        }

        // Validasi input.
        $rules = [
            'measurement_id' => [
                'label' => 'Data Realisasi',
                'rules' => 'required|integer'
            ],
            'evidence_title' => [
                'label' => 'Judul Bukti',
                'rules' => 'required|max_length[255]'
            ],
            'evidence_type' => [
                'label' => 'Jenis Bukti',
                'rules' => 'permit_empty|max_length[80]'
            ],
            'evidence_url' => [
                'label' => 'URL Bukti',
                'rules' => 'required|valid_url|max_length[1000]'
            ],
            'evidence_description' => [
                'label' => 'Deskripsi Bukti',
                'rules' => 'permit_empty'
            ]
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->back()
                ->withInput()
                ->with('errors', $this->validator->getErrors());
        }

        $db = \Config\Database::connect();

        // Pastikan data realisasi yang dipilih tersedia.
        $measurementId = $this->request->getPost('measurement_id');

        $measurement = $db->table('indicator_measurements')
            ->where('measurement_id', $measurementId)
            ->get()
            ->getRowArray();

        if (!$measurement) {
            return redirect()
                ->back()
                ->withInput()
                ->with('error', 'Data realisasi indikator tidak ditemukan.');
        }

        // Batasi URL hanya untuk HTTP dan HTTPS.
        $url = trim($this->request->getPost('evidence_url'));

        if (!preg_match('/^https?:\/\//i', $url)) {
            return redirect()
                ->back()
                ->withInput()
                ->with('error', 'URL bukti harus menggunakan HTTP atau HTTPS.');
        }

        $evidenceType = trim((string) $this->request->getPost('evidence_type'));
        $description = trim((string) $this->request->getPost('evidence_description'));

        $data = [
            'measurement_id' => $measurementId,
            'evidence_title' => trim($this->request->getPost('evidence_title')),
            'evidence_type' => $evidenceType !== '' ? $evidenceType : null,
            'evidence_url' => $url,
            'evidence_description' => $description !== '' ? $description : null
        ];

        if ($model->update($id, $data)) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('success', 'Bukti pengukuran berhasil diperbarui.');
        }

        return redirect()
            ->back()
            ->withInput()
            ->with('error', 'Bukti pengukuran gagal diperbarui.');
    }
        public function delete($id = null)
    {
        $model = new \App\Models\MeasurementEvidenceModel();

        // Periksa apakah data bukti tersedia.
        $evidence = $model->find($id);

        if (!$evidence) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('error', 'Data bukti pengukuran tidak ditemukan.');
        }

        // Hapus hanya data bukti pengukuran.
        if ($model->delete($id)) {
            return redirect()
                ->to(base_url('measurement-evidence'))
                ->with('success', 'Bukti pengukuran berhasil dihapus.');
        }

        return redirect()
            ->to(base_url('measurement-evidence'))
            ->with('error', 'Bukti pengukuran gagal dihapus.');
    }
}