<?php

namespace App\Controllers;

use App\Models\ReportingPeriodModel;

class ReportingPeriod extends BaseController
{
    protected $reportingPeriodModel;

    public function __construct()
    {
        $this->reportingPeriodModel = new ReportingPeriodModel();
    }

    // MENAMPILKAN DAFTAR PERIODE PELAPORAN
    public function index()
    {
        $periods = $this->reportingPeriodModel
            ->orderBy('calendar_year', 'DESC')
            ->orderBy('start_date', 'ASC')
            ->findAll();

        return view('pages/reporting_periods/index', [
            'title'       => 'Periode Pelaporan | UNM Kinerja',
            'pageTitle'   => 'Periode Pelaporan',
            'activeMenu'  => 'reporting_periods',
            'periods'     => $periods
        ]);
    }

    // MENAMPILKAN FORM TAMBAH PERIODE
    public function create()
    {
        helper('form');

        return view('pages/reporting_periods/create', [
            'title'      => 'Tambah Periode Pelaporan | UNM Kinerja',
            'pageTitle'  => 'Tambah Periode Pelaporan',
            'activeMenu' => 'reporting_periods'
        ]);
    }

    // MENYIMPAN PERIODE PELAPORAN BARU
    public function store()
    {
        $rules = [
            'period_code' => 'required|max_length[20]',
            'calendar_year' => 'required|integer|greater_than_equal_to[1900]|less_than_equal_to[9999]',
            'period_type' => 'required|in_list[ANNUAL,SEMESTER]',
            'semester_no' => 'permit_empty|in_list[1,2]',
            'period_name' => 'required|max_length[100]',
            'start_date' => 'required|valid_date[Y-m-d]',
            'end_date' => 'required|valid_date[Y-m-d]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $periodCode = strtoupper(
            trim($this->request->getPost('period_code'))
        );

        $calendarYear = (int) $this->request->getPost('calendar_year');
        $periodType = $this->request->getPost('period_type');

        $semesterInput = trim(
            (string) $this->request->getPost('semester_no')
        );

        $startDate = $this->request->getPost('start_date');
        $endDate = $this->request->getPost('end_date');

        // Validasi semester berdasarkan jenis periode
        if ($periodType === 'ANNUAL' && $semesterInput !== '') {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Periode tahunan tidak boleh memiliki nomor semester.');
        }

        if ($periodType === 'SEMESTER' && !in_array($semesterInput, ['1', '2'], true)) {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Periode semester wajib memilih semester 1 atau 2.');
        }

        $semesterNo = $periodType === 'ANNUAL'
            ? null
            : (int) $semesterInput;

        // Memastikan tanggal selesai tidak mendahului tanggal mulai
        if ($endDate < $startDate) {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Tanggal selesai tidak boleh lebih awal dari tanggal mulai.');
        }

        // Memeriksa kode periode agar tidak duplikat
        $duplicateCode = $db->table('reporting_periods')
            ->where('period_code', $periodCode)
            ->countAllResults();

        if ($duplicateCode > 0) {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Kode periode sudah digunakan.');
        }

        // Memeriksa kombinasi tahun, jenis, dan semester
        $duplicatePeriod = $db->table('reporting_periods')
            ->where('calendar_year', $calendarYear)
            ->where('period_type', $periodType);

        if ($semesterNo === null) {
            $duplicatePeriod->where('semester_no', null);
        } else {
            $duplicatePeriod->where('semester_no', $semesterNo);
        }

        if ($duplicatePeriod->countAllResults() > 0) {
            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Kombinasi tahun dan jenis periode tersebut sudah tersedia.');
        }

        $data = [
            'period_code'   => $periodCode,
            'calendar_year' => $calendarYear,
            'period_type'   => $periodType,
            'semester_no'   => $semesterNo,
            'period_name'   => trim($this->request->getPost('period_name')),
            'start_date'    => $startDate,
            'end_date'      => $endDate
        ];

        try {
            $inserted = $this->reportingPeriodModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('reporting-periods/create'))
                    ->withInput()
                    ->with('custom_error', 'Periode pelaporan gagal disimpan.');
            }

            return redirect()
                ->to(site_url('reporting-periods'))
                ->with('success', 'Periode pelaporan berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan periode pelaporan: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('reporting-periods/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan periode pelaporan.');
        }
    }
        public function edit($id)
    {
        helper('form');

        $periodModel = new \App\Models\ReportingPeriodModel();

        $period = $periodModel->find($id);

        if (!$period) {
            return redirect()->to('/reporting-periods')
                ->with('error', 'Data periode pelaporan tidak ditemukan.');
        }

        return view('pages/reporting_periods/edit', [
            'title' => 'Edit Periode Pelaporan | UNM Kinerja',
            'pageTitle' => 'Edit Periode Pelaporan',
            'activeMenu' => 'reporting_periods',
            'period' => $period
        ]);
    }


    public function update($id)
    {
        $periodModel = new \App\Models\ReportingPeriodModel();

        $period = $periodModel->find($id);

        if (!$period) {
            return redirect()->to('/reporting-periods')
                ->with('error', 'Data periode pelaporan tidak ditemukan.');
        }

        $rules = [
            'period_code' => 'required|max_length[20]',
            'calendar_year' => 'required|integer|greater_than_equal_to[1900]|less_than_equal_to[9999]',
            'period_type' => 'required|in_list[ANNUAL,SEMESTER]',
            'semester_no' => 'permit_empty|in_list[1,2]',
            'period_name' => 'required|max_length[100]',
            'start_date' => 'required|valid_date[Y-m-d]',
            'end_date' => 'required|valid_date[Y-m-d]'
        ];

        if (!$this->validate($rules)) {
            return redirect()->back()->withInput();
        }

        $periodCode = strtoupper(trim($this->request->getPost('period_code')));
        $calendarYear = (int) $this->request->getPost('calendar_year');
        $periodType = $this->request->getPost('period_type');
        $semesterInput = $this->request->getPost('semester_no');
        $periodName = trim($this->request->getPost('period_name'));
        $startDate = $this->request->getPost('start_date');
        $endDate = $this->request->getPost('end_date');

        // Validasi jenis periode dan semester
        if ($periodType === 'ANNUAL' && $semesterInput !== '') {
            return redirect()->back()->withInput()
                ->with('error', 'Periode tahunan tidak boleh memiliki nomor semester.');
        }

        if ($periodType === 'SEMESTER' && !in_array($semesterInput, ['1', '2'], true)) {
            return redirect()->back()->withInput()
                ->with('error', 'Periode semester harus memiliki nomor semester 1 atau 2.');
        }

        $semesterNo = $periodType === 'ANNUAL'
            ? null
            : (int) $semesterInput;

        // Validasi tanggal
        if ($endDate < $startDate) {
            return redirect()->back()->withInput()
                ->with('error', 'Tanggal akhir tidak boleh lebih awal dari tanggal mulai.');
        }

        $db = \Config\Database::connect();

        // Cek kode periode duplikat selain data yang sedang diedit
        $duplicateCode = $db->table('reporting_periods')
            ->where('period_code', $periodCode)
            ->where('reporting_period_id !=', $id)
            ->countAllResults();

        if ($duplicateCode > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Kode periode sudah digunakan.');
        }

        // Cek kombinasi tahun, jenis periode, dan semester
        $builder = $db->table('reporting_periods')
            ->where('calendar_year', $calendarYear)
            ->where('period_type', $periodType)
            ->where('reporting_period_id !=', $id);

        if ($semesterNo === null) {
            $builder->where('semester_no', null);
        } else {
            $builder->where('semester_no', $semesterNo);
        }

        if ($builder->countAllResults() > 0) {
            return redirect()->back()->withInput()
                ->with('error', 'Kombinasi tahun dan periode tersebut sudah digunakan.');
        }

        // Periksa apakah periode sudah digunakan oleh target atau pengukuran
        $hasTargets = $db->table('indicator_targets')
            ->where('reporting_period_id', $id)
            ->countAllResults() > 0;

        $hasMeasurements = $db->table('indicator_measurements')
            ->where('reporting_period_id', $id)
            ->countAllResults() > 0;

        $hasRelations = $hasTargets || $hasMeasurements;

        // Identitas periode tidak boleh diubah jika sudah memiliki data terkait
        if ($hasRelations) {
            $identityChanged =
                $periodCode !== $period['period_code'] ||
                $calendarYear !== (int) $period['calendar_year'] ||
                $periodType !== $period['period_type'] ||
                $semesterNo !== ($period['semester_no'] === null
                    ? null
                    : (int) $period['semester_no']);

            if ($identityChanged) {
                return redirect()->back()->withInput()
                    ->with('error', 'Kode, tahun, jenis, dan semester tidak dapat diubah karena periode sudah digunakan.');
            }
        }

        $data = [
            'period_code' => $periodCode,
            'calendar_year' => $calendarYear,
            'period_type' => $periodType,
            'semester_no' => $semesterNo,
            'period_name' => $periodName,
            'start_date' => $startDate,
            'end_date' => $endDate
        ];

        if ($periodModel->update($id, $data)) {
            return redirect()->to('/reporting-periods')
                ->with('success', 'Data periode pelaporan berhasil diperbarui.');
        }

        return redirect()->back()->withInput()
            ->with('error', 'Data periode pelaporan gagal diperbarui.');
    }
        public function delete($id)
    {
        $periodModel = new \App\Models\ReportingPeriodModel();

        $period = $periodModel->find($id);

        if (!$period) {
            return redirect()->to('/reporting-periods')
                ->with('error', 'Data periode pelaporan tidak ditemukan.');
        }

        $db = \Config\Database::connect();

        $hasTargets = $db->table('indicator_targets')
            ->where('reporting_period_id', $id)
            ->countAllResults() > 0;

        $hasMeasurements = $db->table('indicator_measurements')
            ->where('reporting_period_id', $id)
            ->countAllResults() > 0;

        if ($hasTargets || $hasMeasurements) {
            return redirect()->to('/reporting-periods')
                ->with('error', 'Periode tidak dapat dihapus karena sudah digunakan oleh data target atau pengukuran.');
        }

        if ($periodModel->delete($id)) {
            return redirect()->to('/reporting-periods')
                ->with('success', 'Data periode pelaporan berhasil dihapus.');
        }

        return redirect()->to('/reporting-periods')
            ->with('error', 'Data periode pelaporan gagal dihapus.');
    }
}