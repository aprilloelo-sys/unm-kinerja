<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
$routes->get('/', function () {
    return view('pages/dashboard', [
        'title' => 'Dashboard | UNM Kinerja',
        'pageTitle' => 'Dashboard',
        'activeMenu' => 'dashboard'
    ]);
});

$routes->get('test-db', function () {
    $db = \Config\Database::connect();

    $query = $db->query("SHOW TABLES");

    $tables = $query->getResultArray();

    return "Koneksi database berhasil! Total tabel: "
        . count($tables);
});

// CRUD UNIT ORGANISASI
$routes->get('org-units', 'OrgUnit::index');
$routes->get('org-units/create', 'OrgUnit::create');
$routes->post('org-units/store', 'OrgUnit::store');
$routes->get('org-units/(:num)/edit', 'OrgUnit::edit/$1');
$routes->post('org-units/(:num)/update', 'OrgUnit::update/$1');
$routes->post('org-units/(:num)/delete', 'OrgUnit::delete/$1');

// CRUD PILAR KINERJA
$routes->get('pillars', 'Pillar::index');
$routes->get('pillars/create', 'Pillar::create');
$routes->post('pillars/store', 'Pillar::store');
$routes->get('pillars/(:num)/edit', 'Pillar::edit/$1');
$routes->post('pillars/(:num)/update', 'Pillar::update/$1');
$routes->post('pillars/(:num)/delete', 'Pillar::delete/$1');

// CRUD PEMETAAN PILAR
$routes->get('scope-pillars', 'ScopePillar::index');
$routes->get('scope-pillars/create', 'ScopePillar::create');
$routes->post('scope-pillars/store', 'ScopePillar::store');
$routes->get('scope-pillars/(:num)/edit', 'ScopePillar::edit/$1');
$routes->post('scope-pillars/(:num)/update', 'ScopePillar::update/$1');
$routes->post('scope-pillars/(:num)/delete', 'ScopePillar::delete/$1');

// CRUD INDIKATOR KINERJA
$routes->get('indicators', 'Indicator::index');
$routes->get('indicators/create', 'Indicator::create');
$routes->post('indicators/store', 'Indicator::store');
$routes->get('indicators/(:num)/edit', 'Indicator::edit/$1');
$routes->post('indicators/(:num)/update', 'Indicator::update/$1');
$routes->post('indicators/(:num)/delete', 'Indicator::delete/$1');

// CRUD PEMETAAN INDIKATOR
$routes->get('indicator-alignments', 'IndicatorAlignment::index');
$routes->get('indicator-alignments/create', 'IndicatorAlignment::create');
$routes->post('indicator-alignments/store', 'IndicatorAlignment::store');
$routes->get('indicator-alignments/(:num)/edit', 'IndicatorAlignment::edit/$1');
$routes->post('indicator-alignments/(:num)/update', 'IndicatorAlignment::update/$1');
$routes->post('indicator-alignments/(:num)/delete', 'IndicatorAlignment::delete/$1');

// CRUD PENANGGUNG JAWAB INDIKATOR
$routes->get(
    'indicator-responsibilities',
    'IndicatorResponsibility::index'
);

$routes->get(
    'indicator-responsibilities/create',
    'IndicatorResponsibility::create'
);

$routes->post(
    'indicator-responsibilities/store',
    'IndicatorResponsibility::store'
);

$routes->get(
    'indicator-responsibilities/(:num)/edit',
    'IndicatorResponsibility::edit/$1'
);

$routes->post(
    'indicator-responsibilities/(:num)/update',
    'IndicatorResponsibility::update/$1'
);

$routes->post(
    'indicator-responsibilities/(:num)/delete',
    'IndicatorResponsibility::delete/$1'
);

// CRUD PERIODE PELAPORAN
$routes->get('reporting-periods', 'ReportingPeriod::index');
$routes->get('reporting-periods/create', 'ReportingPeriod::create');
$routes->post('reporting-periods/store', 'ReportingPeriod::store');
$routes->get('reporting-periods/edit/(:num)', 'ReportingPeriod::edit/$1');
$routes->post('reporting-periods/update/(:num)', 'ReportingPeriod::update/$1');
$routes->post('reporting-periods/delete/(:num)', 'ReportingPeriod::delete/$1');

// CRUD TARGET INDIKATOR
$routes->get('indicator-targets', 'IndicatorTarget::index');
$routes->get('indicator-targets/create', 'IndicatorTarget::create');
$routes->post('indicator-targets/store', 'IndicatorTarget::store');
$routes->get('indicator-targets/edit/(:num)', 'IndicatorTarget::edit/$1');
$routes->post('indicator-targets/update/(:num)', 'IndicatorTarget::update/$1');
$routes->post('indicator-targets/delete/(:num)', 'IndicatorTarget::delete/$1');

// CRUD PENGUKURAN INDIKATOR
$routes->get('indicator-measurements', 'IndicatorMeasurement::index');
$routes->get(
    'indicator-measurements/create',
    'IndicatorMeasurement::create'
);
$routes->post(
    'indicator-measurements/store',
    'IndicatorMeasurement::store'
);
$routes->get(
    'indicator-measurements/edit/(:num)',
    'IndicatorMeasurement::edit/$1'
);
$routes->post(
    'indicator-measurements/update/(:num)',
    'IndicatorMeasurement::update/$1'
);
$routes->post(
    'indicator-measurements/delete/(:num)',
    'IndicatorMeasurement::delete/$1'
);

// CRUD BUKTI PENGUKURAN
$routes->get(
    'measurement-evidence',
    'MeasurementEvidence::index'
);
$routes->get(
    'measurement-evidence/create',
    'MeasurementEvidence::create'
);
$routes->post(
    'measurement-evidence/store',
    'MeasurementEvidence::store'
);
$routes->get(
    'measurement-evidence/edit/(:num)',
    'MeasurementEvidence::edit/$1'
);
$routes->post(
    'measurement-evidence/update/(:num)',
    'MeasurementEvidence::update/$1'
);
$routes->post(
    'measurement-evidence/delete/(:num)',
    'MeasurementEvidence::delete/$1'
);