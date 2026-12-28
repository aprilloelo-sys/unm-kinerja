<?php

namespace App\Models;

use CodeIgniter\Model;

class IndicatorResponsibilityModel extends Model
{
    protected $table            = 'indicator_responsibilities';
    protected $primaryKey       = 'responsibility_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'indicator_id',
        'org_unit_id',
        'responsibility_role',
        'responsibility_note'
    ];

    protected $useTimestamps = false;
}