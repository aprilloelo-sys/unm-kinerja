<?php

namespace App\Models;

use CodeIgniter\Model;

class ScopePillarModel extends Model
{
    protected $table            = 'scope_pillars';
    protected $primaryKey       = 'scope_pillar_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'org_unit_id',
        'pillar_id',
        'strategic_focus'
    ];

    protected $useTimestamps = false;
}