<?php

namespace App\Models;

use CodeIgniter\Model;

class ReportingPeriodModel extends Model
{
    protected $table            = 'reporting_periods';
    protected $primaryKey       = 'reporting_period_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'period_code',
        'calendar_year',
        'period_type',
        'semester_no',
        'period_name',
        'start_date',
        'end_date'
    ];

    protected $useTimestamps = false;
}