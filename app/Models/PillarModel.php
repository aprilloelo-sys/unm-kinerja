<?php

namespace App\Models;

use CodeIgniter\Model;

class PillarModel extends Model
{
    protected $table            = 'pillars';
    protected $primaryKey       = 'pillar_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'pillar_code',
        'pillar_name',
        'pillar_description',
        'display_order'
    ];

    protected $useTimestamps = false;
}