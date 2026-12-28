<?php

namespace App\Models;

use CodeIgniter\Model;

class MeasurementEvidenceModel extends Model
{
    protected $table = 'measurement_evidence';
    protected $primaryKey = 'evidence_id';

    protected $useAutoIncrement = true;
    protected $returnType = 'array';

    protected $allowedFields = [
    'measurement_id',
    'evidence_title',
    'evidence_type',
    'evidence_url',
    'evidence_description'
    ];

    protected $useTimestamps = false;
}