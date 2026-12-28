<?php

namespace App\Models;

use CodeIgniter\Model;

class IndicatorTargetModel extends Model
{
    protected $table = 'indicator_targets';
    protected $primaryKey = 'target_id';

    protected $useAutoIncrement = true;
    protected $returnType = 'array';

    protected $allowedFields = [
        'indicator_id',
        'reporting_period_id',
        'target_value',
        'target_note'
    ];

    protected $useTimestamps = false;
}