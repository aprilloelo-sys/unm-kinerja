<?php

namespace App\Controllers;

use App\Models\IndicatorAlignmentModel;

class IndicatorAlignment extends BaseController
{
    protected $alignmentModel;

    public function __construct()
    {
        $this->alignmentModel = new IndicatorAlignmentModel();
    }

    // MENAMPILKAN DAFTAR PEMETAAN INDIKATOR
    public function index()
    {
        $db = \Config\Database::connect();

        $alignments = $db->table('indicator_alignments AS ia')
            ->select([
                'ia.alignment_id',
                'ia.parent_indicator_id',
                'ia.child_indicator_id',
                'ia.alignment_note',
                'ia.contribution_weight',

                'parent_i.indicator_code AS parent_code',
                'parent_i.indicator_name AS parent_name',

                'child_i.indicator_code AS child_code',
                'child_i.indicator_name AS child_name',

                'parent_ou.unit_code AS parent_unit_code',
                'parent_ou.unit_name AS parent_unit_name',

                'child_ou.unit_code AS child_unit_code',
                'child_ou.unit_name AS child_unit_name',

                'parent_p.pillar_code AS parent_pillar_code',
                'parent_p.pillar_name AS parent_pillar_name',

                'child_p.pillar_code AS child_pillar_code',
                'child_p.pillar_name AS child_pillar_name'
            ])
            ->join(
                'indicators AS parent_i',
                'parent_i.indicator_id = ia.parent_indicator_id'
            )
            ->join(
                'indicators AS child_i',
                'child_i.indicator_id = ia.child_indicator_id'
            )
            ->join(
                'scope_pillars AS parent_sp',
                'parent_sp.scope_pillar_id = parent_i.scope_pillar_id'
            )
            ->join(
                'scope_pillars AS child_sp',
                'child_sp.scope_pillar_id = child_i.scope_pillar_id'
            )
            ->join(
                'org_units AS parent_ou',
                'parent_ou.org_unit_id = parent_sp.org_unit_id'
            )
            ->join(
                'org_units AS child_ou',
                'child_ou.org_unit_id = child_sp.org_unit_id'
            )
            ->join(
                'pillars AS parent_p',
                'parent_p.pillar_id = parent_sp.pillar_id'
            )
            ->join(
                'pillars AS child_p',
                'child_p.pillar_id = child_sp.pillar_id'
            )
            ->orderBy('parent_ou.org_unit_id', 'ASC')
            ->orderBy('parent_p.display_order', 'ASC')
            ->orderBy('child_ou.org_unit_id', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_alignments/index', [
            'title'      => 'Pemetaan Indikator | UNM Kinerja',
            'pageTitle'  => 'Pemetaan Indikator',
            'activeMenu' => 'indicator_alignments',
            'alignments' => $alignments
        ]);
    }

    // MENAMPILKAN FORM TAMBAH PEMETAAN INDIKATOR
    public function create()
    {
        helper('form');

        $db = \Config\Database::connect();

        // Mengambil indikator aktif beserta informasi unit dan pilarnya
        $indicators = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'sp.org_unit_id',
                'sp.pillar_id',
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
            ->where('i.is_active', 1)
            ->where('ou.is_active', 1)
            ->orderBy('ou.org_unit_id', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_alignments/create', [
            'title'       => 'Tambah Pemetaan Indikator | UNM Kinerja',
            'pageTitle'   => 'Tambah Pemetaan Indikator',
            'activeMenu'  => 'indicator_alignments',
            'indicators'  => $indicators
        ]);
    }

    // MENYIMPAN PEMETAAN INDIKATOR BARU
    public function store()
    {
        $rules = [
            'parent_indicator_id' => 'required|is_natural_no_zero',
            'child_indicator_id' => 'required|is_natural_no_zero',
            'alignment_note' => 'permit_empty|max_length[500]',
            'contribution_weight' => 'permit_empty|numeric|greater_than_equal_to[0]|less_than_equal_to[100]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $parentId = (int) $this->request->getPost('parent_indicator_id');
        $childId = (int) $this->request->getPost('child_indicator_id');

        // Indikator induk dan turunan tidak boleh sama
        if ($parentId === $childId) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Indikator induk dan turunan tidak boleh sama.');
        }

        // Mengambil data indikator induk
        $parent = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.is_active',
                'sp.org_unit_id',
                'sp.pillar_id',
                'ou.unit_name',
                'ou.unit_code'
            ])
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('i.indicator_id', $parentId)
            ->get()
            ->getRowArray();

        // Mengambil data indikator turunan
        $child = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.is_active',
                'sp.org_unit_id',
                'sp.pillar_id',
                'ou.parent_org_unit_id',
                'ou.unit_name',
                'ou.unit_code'
            ])
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('i.indicator_id', $childId)
            ->get()
            ->getRowArray();

        // Memastikan kedua indikator tersedia dan aktif
        if (
            !$parent ||
            !$child ||
            !$parent['is_active'] ||
            !$child['is_active']
        ) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Indikator induk atau turunan tidak ditemukan atau tidak aktif.');
        }

        // Memastikan indikator berasal dari pilar yang sama
        if ((int) $parent['pillar_id'] !== (int) $child['pillar_id']) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Indikator induk dan turunan harus berasal dari pilar yang sama.');
        }

        // Memastikan unit turunan berada langsung di bawah unit induk
        if ((int) $child['parent_org_unit_id'] !== (int) $parent['org_unit_id']) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Unit indikator turunan harus berada tepat di bawah unit indikator induk.');
        }

        // Memeriksa pasangan indikator agar tidak duplikat
        $duplicate = $db->table('indicator_alignments')
            ->where('parent_indicator_id', $parentId)
            ->where('child_indicator_id', $childId)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Pemetaan indikator tersebut sudah tersedia.');
        }

        $weight = trim((string) $this->request->getPost('contribution_weight'));

        $data = [
            'parent_indicator_id'  => $parentId,
            'child_indicator_id'   => $childId,
            'alignment_note'       => trim((string) $this->request->getPost('alignment_note')),
            'contribution_weight'  => $weight === '' ? null : $weight
        ];

        try {
            $inserted = $this->alignmentModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('indicator-alignments/create'))
                    ->withInput()
                    ->with('custom_error', 'Pemetaan indikator gagal disimpan.');
            }

            return redirect()
                ->to(site_url('indicator-alignments'))
                ->with('success', 'Pemetaan indikator berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan pemetaan indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-alignments/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan pemetaan indikator.');
        }
    }

    // MENAMPILKAN FORM EDIT PEMETAAN INDIKATOR
    public function edit($id)
    {
        helper('form');

        $alignment = $this->alignmentModel->find($id);

        if (!$alignment) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan indikator tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Mengambil indikator aktif beserta indikator yang sedang digunakan
        $indicators = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.indicator_code',
                'i.indicator_name',
                'i.is_active AS indicator_active',
                'sp.org_unit_id',
                'sp.pillar_id',
                'ou.unit_code',
                'ou.unit_name',
                'ou.unit_type',
                'ou.is_active AS unit_active',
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
            ->groupStart()
                ->groupStart()
                    ->where('i.is_active', 1)
                    ->where('ou.is_active', 1)
                ->groupEnd()
                ->orWhereIn('i.indicator_id', [
                    $alignment['parent_indicator_id'],
                    $alignment['child_indicator_id']
                ])
            ->groupEnd()
            ->orderBy('ou.org_unit_id', 'ASC')
            ->orderBy('p.display_order', 'ASC')
            ->orderBy('i.indicator_code', 'ASC')
            ->get()
            ->getResultArray();

        return view('pages/indicator_alignments/edit', [
            'title'       => 'Edit Pemetaan Indikator | UNM Kinerja',
            'pageTitle'   => 'Edit Pemetaan Indikator',
            'activeMenu'  => 'indicator_alignments',
            'alignment'   => $alignment,
            'indicators'  => $indicators
        ]);
    }

    // MEMPERBARUI PEMETAAN INDIKATOR
    public function update($id)
    {
        $alignment = $this->alignmentModel->find($id);

        if (!$alignment) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan indikator tidak ditemukan.'
            );
        }

        $rules = [
            'parent_indicator_id' => 'required|is_natural_no_zero',
            'child_indicator_id' => 'required|is_natural_no_zero',
            'alignment_note' => 'permit_empty|max_length[500]',
            'contribution_weight' => 'permit_empty|numeric|greater_than_equal_to[0]|less_than_equal_to[100]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $parentId = (int) $this->request->getPost('parent_indicator_id');
        $childId = (int) $this->request->getPost('child_indicator_id');

        // Indikator induk dan turunan tidak boleh sama
        if ($parentId === $childId) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator induk dan turunan tidak boleh sama.');
        }

        // Mengambil data indikator induk
        $parent = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.is_active AS indicator_active',
                'sp.org_unit_id',
                'sp.pillar_id',
                'ou.is_active AS unit_active'
            ])
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('i.indicator_id', $parentId)
            ->get()
            ->getRowArray();

        // Mengambil data indikator turunan
        $child = $db->table('indicators AS i')
            ->select([
                'i.indicator_id',
                'i.is_active AS indicator_active',
                'sp.org_unit_id',
                'sp.pillar_id',
                'ou.parent_org_unit_id',
                'ou.is_active AS unit_active'
            ])
            ->join(
                'scope_pillars AS sp',
                'sp.scope_pillar_id = i.scope_pillar_id'
            )
            ->join(
                'org_units AS ou',
                'ou.org_unit_id = sp.org_unit_id'
            )
            ->where('i.indicator_id', $childId)
            ->get()
            ->getRowArray();

        if (!$parent || !$child) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator induk atau turunan tidak ditemukan.');
        }

        // Indikator yang sudah digunakan boleh tetap dipertahankan
        $parentIsCurrent =
            $parentId === (int) $alignment['parent_indicator_id'];

        $childIsCurrent =
            $childId === (int) $alignment['child_indicator_id'];

        if (
            (!$parent['indicator_active'] || !$parent['unit_active'])
            && !$parentIsCurrent
        ) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator induk baru harus aktif.');
        }

        if (
            (!$child['indicator_active'] || !$child['unit_active'])
            && !$childIsCurrent
        ) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator turunan baru harus aktif.');
        }

        // Memastikan kedua indikator berasal dari pilar yang sama
        if ((int) $parent['pillar_id'] !== (int) $child['pillar_id']) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Indikator induk dan turunan harus berasal dari pilar yang sama.');
        }

        // Memastikan unit turunan berada langsung di bawah unit induk
        if ((int) $child['parent_org_unit_id'] !== (int) $parent['org_unit_id']) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Unit indikator turunan harus berada tepat di bawah unit indikator induk.');
        }

        // Memeriksa pasangan yang sama pada data lain
        $duplicate = $db->table('indicator_alignments')
            ->where('parent_indicator_id', $parentId)
            ->where('child_indicator_id', $childId)
            ->where('alignment_id !=', $id)
            ->countAllResults();

        if ($duplicate > 0) {
            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Pemetaan indikator tersebut sudah digunakan.');
        }

        $weight = trim(
            (string) $this->request->getPost('contribution_weight')
        );

        $data = [
            'parent_indicator_id' => $parentId,
            'child_indicator_id'  => $childId,
            'alignment_note'      => trim(
                (string) $this->request->getPost('alignment_note')
            ),
            'contribution_weight' => $weight === '' ? null : $weight
        ];

        try {
            $updated = $this->alignmentModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('indicator-alignments/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Pemetaan indikator gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('indicator-alignments'))
                ->with('success', 'Pemetaan indikator berhasil diperbarui.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal memperbarui pemetaan indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-alignments/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui pemetaan indikator.');
        }
    }

    // MENGHAPUS PEMETAAN INDIKATOR
    public function delete($id)
    {
        $alignment = $this->alignmentModel->find($id);

        if (!$alignment) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pemetaan indikator tidak ditemukan.'
            );
        }

        try {
            $deleted = $this->alignmentModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('indicator-alignments'))
                    ->with('error', 'Pemetaan indikator gagal dihapus.');
            }

            return redirect()
                ->to(site_url('indicator-alignments'))
                ->with('success', 'Pemetaan indikator berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus pemetaan indikator: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('indicator-alignments'))
                ->with(
                    'error',
                    'Terjadi kesalahan saat menghapus pemetaan indikator.'
                );
        }
    }
}