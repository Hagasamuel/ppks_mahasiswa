<?php
require_once 'config/database.php';
require_once 'includes/helpers.php';
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edukasi - Portal Layanan PPKS</title>
<link rel="stylesheet" href="<?= BASE_URL ?>assets/css/landing.css">
<style>
  .edu-wrap { max-width: 900px; margin: 40px auto; padding: 0 25px; }
  .edu-hero {
    background: linear-gradient(135deg, #1261c9, #0d54b0);
    color: #f6ecec; padding: 50px 30px; border-radius: 16px;
    text-align: center; margin-bottom: 30px;
  }
  .edu-hero h1 { font-size: 2rem; font-weight: 800; margin-bottom: 10px; }
  .edu-hero p { font-size: 1rem; opacity: 0.95; max-width: 600px; margin: auto; }
  .edu-card {
    background: #fff; padding: 28px; border-radius: 14px;
    box-shadow: 0 4px 15px rgba(15, 35, 60, 0.06);
    border: 1px solid #e4ebf2; margin-bottom: 20px;
  }
  .edu-card h3 {
    color: #102a43; font-size: 1.1rem; font-weight: 800;
    margin-bottom: 14px; padding-bottom: 10px;
    border-bottom: 2px solid #f0f4f9;
  }
  .edu-card ol, .edu-card ul {
    margin-left: 22px; color: #334e68;
    font-size: 0.9rem; line-height: 1.9;
  }
  .edu-card li { padding: 3px 0; }
</style>
</head>
<body>

<header class="navbar">
  <div class="navbar-container">
    <div class="logo">
       <img src="<?= BASE_URL ?>assets/gambar ppks.jpeg" alt="Logo PPKS" class="logo-icon"> Portal Layanan PPKS
    </div>
    <ul class="nav-links">
      <li><a href="<?= BASE_URL ?>index.php">Beranda</a></li>
      <li><a href="<?= BASE_URL ?>edukasi.php" class="active">Edukasi</a></li>
      <li><a href="<?= BASE_URL ?>Kontak.php">Kontak Darurat</a></li>
      <li><a href="<?= BASE_URL ?>user/cek_status.php">Lacak Laporan</a></li>
      <?php if (isLoggedIn()): ?>
        <li><a href="<?= BASE_URL ?>auth/logout.php">Logout (<?= sanitize($_SESSION['user_nama']) ?>)</a></li>
      <?php else: ?>
        <li><a href="<?= BASE_URL ?>auth/login.php">Login</a></li>
        <li><a href="<?= BASE_URL ?>auth/daftar.php">Daftar</a></li>
      <?php endif; ?>
    </ul>
  </div>
</header>

<div class="edu-wrap">

  <div class="edu-hero">
    <h1>📚 Edukasi Pencegahan & Penanganan</h1>
    <p>Pelajari prosedur pelaporan dan hak-hak Anda sebagai pelapor kekerasan di lingkungan kampus.</p>
  </div>

  <div class="edu-card">
    <h3>📋 Prosedur Pelaporan</h3>
    <ol>
      <li>Login atau daftar akun mahasiswa terlebih dahulu.</li>
      <li>Isi formulir pelaporan (anonim atau teridentifikasi).</li>
      <li>Lampirkan bukti pendukung jika ada (foto, dokumen, dll).</li>
      <li>Simpan kode pelacakan yang Anda terima.</li>
      <li>Satgas PPKS akan memverifikasi & menindaklanjuti laporan.</li>
      <li>Pantau status via menu <strong>Lacak Laporan</strong>.</li>
    </ol>
  </div>

  <div class="edu-card">
    <h3>🛡️ Hak-Hak Pelapor</h3>
    <ul>
      <li><strong>Kerahasiaan identitas</strong> — identitas Anda dilindungi.</li>
      <li><strong>Pendampingan</strong> — Anda berhak mendapat pendampingan psikologis & hukum.</li>
      <li><strong>Perlindungan</strong> — Anda dilindungi dari ancaman atau balasan.</li>
      <li><strong>Informasi</strong> — Anda berhak tahu perkembangan kasus Anda.</li>
      <li><strong>Non-diskriminasi</strong> — pelayanan tanpa memandang latar belakang.</li>
    </ul>
  </div>

  <div class="edu-card">
    <h3>❓ Pertanyaan Umum</h3>
    <p style="color:#334e68;font-size:0.9rem;line-height:1.8">
      <strong>Apakah laporan saya benar-benar rahasia?</strong><br>
      Ya. Identitas pelapor hanya dapat diakses oleh Satgas berwenang, dan hanya jika Anda memilih untuk tidak anonim.<br><br>

      <strong>Apakah saya bisa melapor tanpa bukti?</strong><br>
      Bisa. Bukti bersifat opsional. Namun, bukti dapat memperkuat laporan Anda.<br><br>

      <strong>Berapa lama laporan diproses?</strong><br>
      Setiap laporan diverifikasi maksimal 3 hari kerja, dan ditindaklanjuti sesuai tingkat urgensi kasus.
    </p>
  </div>

</div>

<footer>
  <div class="footer-content">
    <p>&copy; <?= date('Y') ?> Portal PPKS - Semua Hak Dilindungi</p>
    <div class="footer-icons">
      <a href="tel:119">📞 Hotline: 119</a>
      <a href="<?= BASE_URL ?>kontak.php">⚖️ Kontak Darurat</a>
    </div>
  </div>
</footer>

</body>
</html>