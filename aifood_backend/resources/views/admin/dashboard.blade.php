@extends('layouts.admin')

@section('title', 'Dashboard - AIFood Admin')

@section('content')
    <div class="d-flex flex-column flex-md-row align-items-start align-items-md-center justify-content-between gap-3 mb-4">
        <div>
            <h2 class="mb-1">Welcome Back,</h2>
            <h1 class="fw-bold">{{ Auth::user()->name }}</h1>
            <p class="text-muted">Today's overview of users, foods, and prediction activity.</p>
        </div>
        <div class="d-flex gap-2">
            <button class="btn btn-soft">
                <i class="bi bi-plus-lg me-2"></i> Add Food
            </button>
            <button class="btn btn-soft">
                <i class="bi bi-gear-fill me-2"></i> Settings
            </button>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-lg-3 col-sm-6">
            <div class="card card-soft p-4 h-100 border-0">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="badge bg-gradient-primary rounded-pill py-2 px-3">👥</div>
                    <i class="bi bi-people-fill fs-3 text-primary"></i>
                </div>
                <h6 class="text-muted">Total Users</h6>
                <div class="d-flex align-items-end justify-content-between mt-4">
                    <h2 class="mb-0">{{ $totalUsers }}</h2>
                    <span class="badge rounded-pill bg-primary bg-opacity-15 text-primary">+8.3%</span>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="card card-soft p-4 h-100 border-0">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="badge bg-gradient-success rounded-pill py-2 px-3">🍽</div>
                    <i class="bi bi-basket3-fill fs-3 text-success"></i>
                </div>
                <h6 class="text-muted">Total Foods</h6>
                <div class="d-flex align-items-end justify-content-between mt-4">
                    <h2 class="mb-0">{{ $totalFoods }}</h2>
                    <span class="badge rounded-pill bg-success bg-opacity-15 text-success">+5.4%</span>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="card card-soft p-4 h-100 border-0">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="badge bg-gradient-warning rounded-pill py-2 px-3">📈</div>
                    <i class="bi bi-clock-history fs-3 text-warning"></i>
                </div>
                <h6 class="text-muted">Prediction History</h6>
                <div class="d-flex align-items-end justify-content-between mt-4">
                    <h2 class="mb-0">{{ $totalHistories }}</h2>
                    <span class="badge rounded-pill bg-warning bg-opacity-15 text-warning">+12.1%</span>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="card card-soft p-4 h-100 border-0">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div class="badge bg-gradient-danger rounded-pill py-2 px-3">🔥</div>
                    <i class="bi bi-lightning-charge-fill fs-3 text-danger"></i>
                </div>
                <h6 class="text-muted">Today's Prediction</h6>
                <div class="d-flex align-items-end justify-content-between mt-4">
                    <h2 class="mb-0">35</h2>
                    <span class="badge rounded-pill bg-danger bg-opacity-15 text-danger">+3.8%</span>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-xl-8">
            <div class="card card-soft p-4 mb-4 border-0">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h5 class="mb-1">Prediction Statistics</h5>
                        <p class="text-muted mb-0">Monthly trend for predicted calories and user activity.</p>
                    </div>
                    <div class="btn-group" role="group">
                        <button type="button" class="btn btn-sm btn-outline-secondary">Overview</button>
                        <button type="button" class="btn btn-sm btn-outline-secondary active">6M</button>
                    </div>
                </div>
                <canvas id="predictionChart" height="220"></canvas>
            </div>

            <div class="card card-soft p-4 border-0">
                <div class="d-flex align-items-center justify-content-between mb-4">
                    <div>
                        <h5 class="mb-0">Recent Users</h5>
                    </div>
                    <span class="text-muted">Updated just now</span>
                </div>
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Avatar</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Joined</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($latestUsers as $user)
                                @php
                                    $role = $user->roles()->latest()->first()?->role ?? 'user';
                                @endphp
                                <tr>
                                    <td>
                                        <div class="table-avatar bg-primary bg-opacity-15 text-primary">{{ strtoupper(substr($user->name, 0, 1)) }}</div>
                                    </td>
                                    <td>{{ $user->name }}</td>
                                    <td>{{ $user->email }}</td>
                                    <td>
                                        <span class="badge rounded-pill {{ $role === 'admin' ? 'bg-danger' : 'bg-primary' }} bg-opacity-10 text-{{ $role === 'admin' ? 'danger' : 'primary' }}">
                                            {{ ucfirst($role) }}
                                        </span>
                                    </td>
                                    <td>{{ $user->created_at->format('Y-m-d') }}</td>
                                    <td>
                                        <span class="badge rounded-pill bg-success bg-opacity-15 text-success">Active</span>
                                    </td>
                                    <td class="action-btns">
                                        <button class="btn btn-outline-secondary btn-sm"><i class="bi bi-eye"></i></button>
                                        <button class="btn btn-outline-secondary btn-sm"><i class="bi bi-pencil-square"></i></button>
                                        <button class="btn btn-outline-danger btn-sm"><i class="bi bi-trash"></i></button>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-xl-4">
            <div class="card card-soft p-4 mb-4 border-0 card-hover">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <div>
                        <h5 class="mb-0">Quick Actions</h5>
                        <p class="text-muted small mb-0">Fast access to common admin tasks.</p>
                    </div>
                    <i class="bi bi-lightning-charge-fill fs-3 text-danger"></i>
                </div>
                <div class="row g-3">
                    <div class="col-6">
                        <button class="btn btn-outline-primary w-100 rounded-4 py-3">
                            <i class="bi bi-plus-lg me-2"></i> Add Food
                        </button>
                    </div>
                    <div class="col-6">
                        <button class="btn btn-outline-secondary w-100 rounded-4 py-3">
                            <i class="bi bi-people-fill me-2"></i> Manage Users
                        </button>
                    </div>
                    <div class="col-6">
                        <button class="btn btn-outline-warning w-100 rounded-4 py-3">
                            <i class="bi bi-bar-chart-line-fill me-2"></i> Prediction History
                        </button>
                    </div>
                    <div class="col-6">
                        <button class="btn btn-outline-dark w-100 rounded-4 py-3">
                            <i class="bi bi-gear-fill me-2"></i> Settings
                        </button>
                    </div>
                </div>
            </div>
            <div class="card card-soft p-4 border-0">
                <h5 class="mb-3">Insights</h5>
                <p class="text-muted mb-3">Use the dashboard to stay on top of user growth and food entries. The cards and charts are built to present a polished admin experience.</p>
                <div class="d-flex gap-2 flex-column">
                    <div class="d-flex align-items-center justify-content-between p-3 rounded-4 bg-primary bg-opacity-10">
                        <div>
                            <p class="text-muted mb-1">Weekly Users</p>
                            <h5 class="mb-0">+24%</h5>
                        </div>
                        <i class="bi bi-people-fill fs-3 text-primary"></i>
                    </div>
                    <div class="d-flex align-items-center justify-content-between p-3 rounded-4 bg-success bg-opacity-10">
                        <div>
                            <p class="text-muted mb-1">Foods Added</p>
                            <h5 class="mb-0">+12%</h5>
                        </div>
                        <i class="bi bi-basket3-fill fs-3 text-success"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('scripts')
    <script>
        const ctx = document.getElementById('predictionChart');
        new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                datasets: [{
                    label: 'Predictions',
                    data: [28, 35, 30, 42, 38, 45],
                    borderColor: '#2563eb',
                    backgroundColor: 'rgba(37, 99, 235, 0.12)',
                    tension: 0.35,
                    fill: true,
                    pointRadius: 4,
                    pointBackgroundColor: '#2563eb'
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        display: false
                    }
                },
                scales: {
                    x: {
                        grid: {
                            display: false
                        }
                    },
                    y: {
                        beginAtZero: true,
                        grid: {
                            color: 'rgba(148, 163, 184, 0.18)'
                        }
                    }
                }
            }
        });
    </script>
@endpush
