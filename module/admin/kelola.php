<?php
Auth::requireRole("admin");
$user = Auth::user();
?>
<h2>Kelola (Admin)</h2>
<p>Halaman ini hanya dapat diakses oleh role admin.</p>
<p>Login sebagai: <?= htmlspecialchars($user["nama"], ENT_QUOTES, "UTF-8") ?>
(<?= htmlspecialchars($user["role"], ENT_QUOTES, "UTF-8") ?>)</p>
