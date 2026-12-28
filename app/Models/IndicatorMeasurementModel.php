<?php

namespace App\Models;

use CodeIgniter\Model;

class IndicatorMeasurementModel extends Model
{
    protected $table = 'indicator_measurements';
    protected $primaryKey = 'measurement_id';

    protected $useAutoIncrement = true;
    protected $returnType = 'array';

    protected $allowedFields = [
        'indicator_id',
        'reporting_period_id',
        'actual_value',
        'measurement_note',
        'report_status',
        'reported_by',
        'reported_at',
        'verified_by',
        'verified_at'
    ];

    protected $useTimestamps = false;
}