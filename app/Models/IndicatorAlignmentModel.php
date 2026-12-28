<?php

namespace App\Models;

use CodeIgniter\Model;

class IndicatorAlignmentModel extends Model
{
    protected $table            = 'indicator_alignments';
    protected $primaryKey       = 'alignment_id';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'parent_indicator_id',
        'child_indicator_id',
        'alignment_note',
        'contribution_weight'
    ];

    protected $useTimestamps = false;
}