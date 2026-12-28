<?php

namespace App\Models;

use CodeIgniter\Model;

class OrgUnitModel extends Model
{
    protected $table            = 'org_units';
    protected $primaryKey       = 'org_unit_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'parent_org_unit_id',
        'unit_type',
        'unit_code',
        'unit_name',
        'description',
        'is_active'
    ];

    protected $useTimestamps = false;
}