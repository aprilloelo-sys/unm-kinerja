<?php

namespace App\Controllers;

use App\Models\IndicatorResponsibilityModel;

class IndicatorResponsibility extends BaseController
{
    protected $responsibilityModel;

    public function __construct()
    {
        $this->responsibilityModel = new IndicatorResponsibilityModel();
    }

    // MENAMPILKAN DAFTAR PENANGGUNG JAWAB INDIKATOR
    public function index()
    {
        $db = \Config\Database::connect();

        $responsibilities = $db->table('indicator_responsibilities AS ir')
            ->select([
                'ir.responsibility_id',
                'ir.responsibility_role',
                'ir.responsibility_note',

                'i.indicator_code',
                'i.indicator_name',

                'ou.unit_code',
                'ou.unit_name',
                'ou.unit_type',

                'p.pillar_code',
                'p.pillar_name'
            ])
            ->join(
                'indicators AS i',
                'i.indicator_id = ir.indicator_id'
            )
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = ir.org_unit_id'
            )
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'pillars AS p',
                'p.pillar_id = sp.pillar_id'
            )
            ->orderBy('ir.responsibility_id', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_responsibilities/index', [
            'title'             => 'Penanggung Jawab Indikator | UNM Kinerja',
            'pageTitle'         => 'Penanggung Jawab Indikator',
            'activeMenu'        => 'indicator_responsibilities',
            'responsibilities'  => $responsibilities
        ]);
    }

    // MENAMPILKAN FORM TAMBAH PENANGGUNG JAWAB
    public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        // Mengambil indikator yang masih aktif
        $indicators = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_name',
                'ou.unit_code',
                'p.pillar_code'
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
            ->where('i.is_active', 1)
            ->where('ou.is_active', 1)
            ->orderBy('ou.org_unit_id', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->get()
            ->getResultArray();

        // Mengambil seluruh unit organisasi yang aktif
        $orgUnits = $db->table('org_units')
            ->where('is_active', 1)
            ->orderBy('unit_name', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_responsibilities/create', [
            'title'       => 'Tambah Penanggung Jawab | UNM Kinerja',
            'pageTitle'   => 'Tambah Penanggung Jawab Indikator',
            'activeMenu'  => 'indicator_responsibilities',
            'indicators'  => $indicators,
            'orgUnits'    => $orgUnits
        ]);
    }

    // MENYIMPAN PENANGGUNG JAWAB INDIKATOR
    public function store()
    {
        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'org_unit_id' => 'required|is_natural_no_zero',
            'responsibility_role' => 'required|in_list[OWNER,SUPPORT,DATA_PROVIDER,VERIFIER]',
            'responsibility_note' => 'permit_empty|max_length[500]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicator-responsibilities/create'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $orgUnitId = (int) $this->request->getPost('org_unit_id');
        $role = $this->request->getPost('responsibility_role');

        // Memastikan indikator tersedia dan aktif
        $indicator = $db->table('indicators')
            ->where('indicator_id', $indicatorId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$indicator) {
            return redirect()
                ->to(site_url('indicator-responsibilities/create'))
                ->withInput()
                ->with('custom_error', 'Indikator tidak ditemukan atau tidak aktif.');
        }

        // Memastikan unit organisasi tersedia dan aktif
        $orgUnit = $db->table('org_units')
            ->where('org_unit_id', $orgUnitId)
            ->where('is_active', 1)
            ->get()
            ->getRowArray();

        if (!$orgUnit) {
            return redirect()
                ->to(site_url('indicator-responsibilities/create'))
                ->withInput()
                ->with('custom_error', 'Unit organisasi tidak ditemukan atau tidak aktif.');
        }

        // Memeriksa kombinasi indikator, unit, dan peran
        $duplicate = $db->table('indicator_responsibilities')
            ->where('indicator_id', $indicatorId)
            ->where('org_unit_id', $orgUnitId)
            ->where('responsibility_role', $role)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicator-responsibilities/create'))
                ->withInput()
                ->with('custom_error', 'Penanggung jawab dengan indikator, unit, dan peran tersebut sudah terdaftar.');
        }

        $data = [
            'indicator_id'       => $indicatorId,
            'org_unit_id'        => $orgUnitId,
            'responsibility_role' => $role,
            'responsibility_note' => trim(
                (string) $this->request->getPost('responsibility_note')
            )
        ];

        try {
            $inserted = $this->responsibilityModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('indicator-responsibilities/create'))
                    ->withInput()
                    ->with('custom_error', 'Data penanggung jawab gagal disimpan.');
            }

            return redirect()
                ->to(site_url('indicator-responsibilities'))
                ->with('success', 'Penanggung jawab indikator berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan penanggung jawab indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-responsibilities/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan data.');
        }
    }

    // MENAMPILKAN FORM EDIT PENANGGUNG JAWAB
    public function edit($id)
    {
        helper('form');

        $responsibility = $this->responsibilityModel->find($id);

        if (!$responsibility) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data penanggung jawab indikator tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Mengambil indikator aktif dan tetap menyertakan indikator lama
        $indicators = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'ou.unit_code',
                'ou.unit_name',
                'p.pillar_code'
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
            ->groupStart()
                ->groupStart()
                    ->where('i.is_active', 1)
                    ->where('ou.is_active', 1)
                ->groupEnd()
                ->orWhere('i.indicator_id', $responsibility['indicator_id'])
            ->groupEnd()
            ->orderBy('ou.unit_name', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->get()
            ->getResultArray();

        // Mengambil unit aktif dan tetap menyertakan unit lama
        $orgUnits = $db->table('org_units')
            ->groupStart()
                ->where('is_active', 1)
                ->orWhere('org_unit_id', $responsibility['org_unit_id'])
            ->groupEnd()
            ->orderBy('unit_name', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_responsibilities/edit', [
            'title'          => 'Edit Penanggung Jawab | UNM Kinerja',
            'pageTitle'      => 'Edit Penanggung Jawab Indikator',
            'activeMenu'     => 'indicator_responsibilities',
            'responsibility' => $responsibility,
            'indicators'     => $indicators,
            'orgUnits'       => $orgUnits
        ]);
    }

    // MEMPERBARUI PENANGGUNG JAWAB INDIKATOR
    public function update($id)
    {
        $responsibility = $this->responsibilityModel->find($id);

        if (!$responsibility) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data penanggung jawab indikator tidak ditemukan.'
            );
        }

        $rules = [
            'indicator_id' => 'required|is_natural_no_zero',
            'org_unit_id' => 'required|is_natural_no_zero',
            'responsibility_role' => 'required|in_list[OWNER,SUPPORT,DATA_PROVIDER,VERIFIER]',
            'responsibility_note' => 'permit_empty|max_length[500]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $indicatorId = (int) $this->request->getPost('indicator_id');
        $orgUnitId = (int) $this->request->getPost('org_unit_id');
        $role = $this->request->getPost('responsibility_role');

        // Memeriksa indikator yang dipilih
        $indicator = $db->table('indicators')
            ->where('indicator_id', $indicatorId)
            ->get()
            ->getRowArray();

        if (!$indicator) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator tidak ditemukan.');
        }

        // Memeriksa unit organisasi yang dipilih
        $orgUnit = $db->table('org_units')
            ->where('org_unit_id', $orgUnitId)
            ->get()
            ->getRowArray();

        if (!$orgUnit) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit organisasi tidak ditemukan.');
        }

        // Indikator dan unit baru harus aktif.
        // Data lama tetap boleh dipertahankan jika sudah tidak aktif.
        if (
            !$indicator['is_active'] &&
            $indicatorId !== (int) $responsibility['indicator_id']
        ) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator baru harus dalam status aktif.');
        }

        if (
            !$orgUnit['is_active'] &&
            $orgUnitId !== (int) $responsibility['org_unit_id']
        ) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit organisasi baru harus dalam status aktif.');
        }

        // Memeriksa kombinasi indikator, unit, dan peran
        $duplicate = $db->table('indicator_responsibilities')
            ->where('indicator_id', $indicatorId)
            ->where('org_unit_id', $orgUnitId)
            ->where('responsibility_role', $role)
            ->where('responsibility_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Kombinasi indikator, unit, dan peran tersebut sudah terdaftar.');
        }

        $data = [
            'indicator_id'        => $indicatorId,
            'org_unit_id'         => $orgUnitId,
            'responsibility_role' => $role,
            'responsibility_note' => trim(
                (string) $this->request->getPost('responsibility_note')
            )
        ];

        try {
            $updated = $this->responsibilityModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Data penanggung jawab gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('indicator-responsibilities'))
                ->with('success', 'Penanggung jawab indikator berhasil diperbarui.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal memperbarui penanggung jawab indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-responsibilities/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui data.');
        }
    }

    // MENGHAPUS PENANGGUNG JAWAB INDIKATOR
    public function delete($id)
    {
        $responsibility = $this->responsibilityModel->find($id);

        if (!$responsibility) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data penanggung jawab indikator tidak ditemukan.'
            );
        }

        try {
            $deleted = $this->responsibilityModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('indicator-responsibilities'))
                    ->with('error', 'Data penanggung jawab gagal dihapus.');
            }

            return redirect()
                ->to(site_url('indicator-responsibilities'))
                ->with('success', 'Penanggung jawab indikator berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus penanggung jawab indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-responsibilities'))
                ->with(
                    'error',
                    'Terjadi kesalahan saat menghapus penanggung jawab indikator.'
                );
        }
    }
}