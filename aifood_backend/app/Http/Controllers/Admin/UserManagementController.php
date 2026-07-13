<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;

class UserManagementController extends Controller
{
    public function index(Request $request)
    {
        $query = User::query()->with('roles');

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('email', 'like', "%{$search}%")
                    ->orWhere('status', 'like', "%{$search}%");
            });
        }

        if ($request->filled('status')) {
            $query->where('status', $request->input('status'));
        }

        $users = $query->latest()->paginate(10)->appends($request->query());

        return view('admin.users.index', compact('users'));
    }

    public function edit(User $user)
    {
        $user->load('roles');

        return view('admin.users.edit', compact('user'));
    }

    public function update(Request $request, User $user)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:150',
            'email' => 'required|email|unique:users,email,'.$user->id,
            'status' => 'required|in:aktif,nonaktif',
            'usia' => 'nullable|integer|min:1|max:120',
            'jenis_kelamin' => 'nullable|in:L,P',
            'berat_badan' => 'nullable|numeric|min:1',
            'tinggi_badan' => 'nullable|numeric|min:1',
            'tingkat_aktivitas' => 'nullable|in:sedentary,light,moderate,active',
            'bmr' => 'nullable|numeric',
            'tdee' => 'nullable|numeric',
            'role' => 'required|in:user,admin',
        ]);

        $user->update([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'status' => $validated['status'],
            'usia' => $validated['usia'] ?? null,
            'jenis_kelamin' => $validated['jenis_kelamin'] ?? null,
            'berat_badan' => $validated['berat_badan'] ?? null,
            'tinggi_badan' => $validated['tinggi_badan'] ?? null,
            'tingkat_aktivitas' => $validated['tingkat_aktivitas'] ?? 'sedentary',
            'bmr' => $validated['bmr'] ?? null,
            'tdee' => $validated['tdee'] ?? null,
        ]);

        $user->roles()->updateOrCreate(
            ['user_id' => $user->id],
            ['role' => $validated['role']]
        );

        return redirect()->route('admin.users.index')->with('success', 'Data pengguna berhasil diperbarui.');
    }

    public function destroy(User $user)
    {
        if ($user->roles()->where('role', 'admin')->exists()) {
            return back()->with('error', 'Akun admin tidak dapat dihapus melalui panel ini.');
        }

        $user->delete();

        return back()->with('success', 'Pengguna berhasil dihapus.');
    }
}
