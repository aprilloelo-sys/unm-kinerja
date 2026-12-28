<?php

namespace App\Controllers;

use App\Models\PillarModel;

class Pillar extends BaseController
{
    protected $pillarModel;

    public function __construct()
    {
        $this->pillarModel = new PillarModel();
    }

    // MENAMPILKAN DAFTAR PILAR KINERJA
    public function index()
    {
        $pillars = $this->pillarModel
            ->orderBy('display_order', 'ASC')
            ->findAll();

        return view('pages/pillars/index', [
            'title'      => 'Pilar Kinerja | UNM Kinerja',
            'pageTitle'  => 'Pilar Kinerja',
            'activeMenu' => 'pillars',
            'pillars'    => $pillars
        ]);
    }


    // MENAMPILKAN FORM TAMBAH PILAR
    public function create()
    {
        helper('form');

        return view('pages/pillars/create', [
            'title'      => 'Tambah Pilar Kinerja | UNM Kinerja',
            'pageTitle'  => 'Tambah Pilar Kinerja',
            'activeMenu' => 'pillars'
        ]);
    }

    // MENYIMPAN PILAR BARU
    public function store()
    {
        $rules = [
            'pillar_code' => 'required|max_length[10]|is_unique[pillars.pillar_code]',
            'pillar_name' => 'required|max_length[200]',
            'pillar_description' => 'permit_empty',
            'display_order' => 'required|integer|greater_than_equal_to[1]|less_than_equal_to[255]|is_unique[pillars.display_order]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('pillars/create'))
                ->withInput();
        }

        $data = [
            'pillar_code' => strtoupper(trim($this->request->getPost('pillar_code'))),
            'pillar_name' => trim($this->request->getPost('pillar_name')),
            'pillar_description' => trim((string) $this->request->getPost('pillar_description')),
            'display_order' => (int) $this->request->getPost('display_order')
        ];

        try {
            $inserted = $this->pillarModel->insert($data);

            if ($inserted === false) {
                return redirect()
                    ->to(site_url('pillars/create'))
                    ->withInput()
                    ->with('custom_error', 'Data pilar gagal disimpan.');
            }

            return redirect()
                ->to(site_url('pillars'))
                ->with('success', 'Pilar kinerja berhasil ditambahkan.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menyimpan pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('pillars/create'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat menyimpan data pilar.');
        }
    }

    // MENAMPILKAN FORM EDIT PILAR
    public function edit($id)
    {
        helper('form');

        $pillar = $this->pillarModel->find($id);

        if (!$pillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pilar kinerja tidak ditemukan.'
            );
        }

        return view('pages/pillars/edit', [
            'title'      => 'Edit Pilar Kinerja | UNM Kinerja',
            'pageTitle'  => 'Edit Pilar Kinerja',
            'activeMenu' => 'pillars',
            'pillar'     => $pillar
        ]);
    }

    // MEMPERBARUI DATA PILAR
    public function update($id)
    {
        $pillar = $this->pillarModel->find($id);

        if (!$pillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pilar kinerja tidak ditemukan.'
            );
        }

        $rules = [
            'pillar_code' => 'required|max_length[10]',
            'pillar_name' => 'required|max_length[200]',
            'pillar_description' => 'permit_empty',
            'display_order' => 'required|integer|greater_than_equal_to[1]|less_than_equal_to[255]'
        ];

        if (!$this->validate($rules)) {
            return redirect()
                ->to(site_url('pillars/' . $id . '/edit'))
                ->withInput();
        }

        $db = \Config\Database::connect();

        $pillarCode = strtoupper(trim($this->request->getPost('pillar_code')));
        $displayOrder = (int) $this->request->getPost('display_order');

        // Memeriksa apakah kode digunakan oleh pilar lain
        $duplicateCode = $db->table('pillars')
            ->where('pillar_code', $pillarCode)
            ->where('pillar_id !=', $id)
            ->countAllResults();

        if ($duplicateCode > 0) {
            return redirect()
                ->to(site_url('pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Kode pilar sudah digunakan oleh pilar lain.');
        }

        // Memeriksa apakah urutan digunakan oleh pilar lain
        $duplicateOrder = $db->table('pillars')
            ->where('display_order', $displayOrder)
            ->where('pillar_id !=', $id)
            ->countAllResults();

        if ($duplicateOrder > 0) {
            return redirect()
                ->to(site_url('pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Urutan tampilan sudah digunakan oleh pilar lain.');
        }

        $data = [
            'pillar_code'        => $pillarCode,
            'pillar_name'        => trim($this->request->getPost('pillar_name')),
            'pillar_description' => trim((string) $this->request->getPost('pillar_description')),
            'display_order'      => $displayOrder
        ];

        try {
            $updated = $this->pillarModel->update($id, $data);

            if (!$updated) {
                return redirect()
                    ->to(site_url('pillars/' . $id . '/edit'))
                    ->withInput()
                    ->with('custom_error', 'Data pilar gagal diperbarui.');
            }

            return redirect()
                ->to(site_url('pillars'))
                ->with('success', 'Pilar kinerja berhasil diperbarui.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal memperbarui pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('pillars/' . $id . '/edit'))
                ->withInput()
                ->with('custom_error', 'Terjadi kesalahan saat memperbarui data pilar.');
        }
    }

    // MENGHAPUS PILAR KINERJA
    public function delete($id)
    {
        $pillar = $this->pillarModel->find($id);

        if (!$pillar) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound(
                'Data pilar kinerja tidak ditemukan.'
            );
        }

        $db = \Config\Database::connect();

        // Memeriksa apakah pilar masih digunakan oleh scope organisasi
        $scopeCount = $db->table('scope_pillars')
            ->where('pillar_id', $id)
            ->countAllResults();

        // Menolak penghapusan jika pilar masih digunakan
        if ($scopeCount > 0) {
            return redirect()
                ->to(site_url('pillars'))
                ->with(
                    'error',
                    'Pilar tidak dapat dihapus karena masih digunakan oleh unit organisasi.'
                );
        }

        try {
            $deleted = $this->pillarModel->delete($id);

            if (!$deleted) {
                return redirect()
                    ->to(site_url('pillars'))
                    ->with('error', 'Pilar kinerja gagal dihapus.');
            }

            return redirect()
                ->to(site_url('pillars'))
                ->with('success', 'Pilar kinerja berhasil dihapus.');

        } catch (\Throwable $e) {

            log_message(
                'error',
                'Gagal menghapus pilar: ' . $e->getMessage()
            );

            return redirect()
                ->to(site_url('pillars'))
                ->with(
                    'error',
                    'Pilar tidak dapat dihapus karena masih terhubung dengan data lain.'
                );
        }
    }
}