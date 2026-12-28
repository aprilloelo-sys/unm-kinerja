<?php

namespace App\Models;

use CodeIgniter\Model;

class IndicatorModel extends Model
{
    protected $table            = 'indicators';
    protected $primaryKey       = 'indicator_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'scope_pillar_id',
        'indicator_code',
        'indicator_name',
        'operational_definition',
        'calculation_formula',
        'unit_label',
        'measurement_type',
        'annual_aggregation',
        'direction',
        'data_source',
        'is_active'
    ];

    protected $useTimestamps = false;
}