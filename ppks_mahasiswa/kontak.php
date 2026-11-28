<?php
require_once 'config/database.php';
require_once 'includes/helpers.php';
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Kontak Darurat - Portal Layanan PPKS</title>
<link rel="stylesheet" href="<?= BASE_URL ?>assets/css/landing.css">
<style>
  .edu-wrap { max-width: 900px; margin: 40px auto; padding: 0 25px; }
  .edu-hero {
    background: linear-gradient(135deg, #d32f2f, #b71c1c); /* Warna merah untuk kontak darurat */
    color: #fff; padding: 50px 30px; border-radius: 16px;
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
  .kontak-list { list-style: none; margin: 0; padding: 0; }
  .kontak-list li {
    display: flex; align-items: center; gap: 14px;
    padding: 14px 16px; background: #f7fafd;
    border-radius: 10px; margin-bottom: 10px;
    border: 1px solid #e8edf3;
  }
  .kontak-icon {
    width: 42px; height: 42px; display: flex;
    align-items: center; justify-content: center;
    background: #e8f2ff; border-radius: 10px;
    font-size: 20px; flex-shrink: 0;
  }
  .kontak-info strong { color: #102a43; display: block; font-size: 0.9rem; }
  .kontak-info span { color: #627d98; font-size: 0.85rem; }
  .alert-box {
    background: #fee2e2; border-left: 4px solid #ef4444;
    padding: 14px 18px; border-radius: 8px;
    color: #991b1b; font-size: 0.88rem; margin-top: 12px;
    font-weight: 600;
  }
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
      <li><a href="<?= BASE_URL ?>edukasi.php">Edukasi</a></li>
      <li><a href="<?= BASE_URL ?>kontak.php" class="active">Kontak Darurat</a></li>
      <li><a href="<?= BASE_URL ?>user/lapor.php">Buat Laporan</a></li>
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
    <h1>📞 Layanan Kontak Darurat</h1>
    <p>Butuh bantuan segera atau pendampingan? Hubungi layanan di bawah ini.</p>
  </div>

  <div class="edu-card">
    <h3>📌 Kontak Pendampingan</h3>
    <ul class="kontak-list">
      <li>
        <img src="<?= BASE_URL ?>assets/gambar ppks.jpeg" alt="Logo PPKS" class="logo-icon"> 
        <div class="kontak-info">
          <strong>Satgas PPKS Kampus</strong>
          <span>0812-xxxx-xxxx</span>
        </div>
      </li>
      <li>
        <div class="kontak-icon">💬</div>
        <div class="kontak-info">
          <strong>Konseling Kampus</strong>
          <span>konseling@kampus.ac.id</span>
        </div>
      </li>
      <li>
        <div class="kontak-icon">⚖️</div>
        <div class="kontak-info">
          <strong>Komnas Perempuan</strong>
          <span>021-3903963</span>
        </div>
      </li>
      <li>
        <div class="kontak-icon">📞</div>
        <div class="kontak-info">
          <strong>SAPA129 (KPPPA)</strong>
          <span>Telepon: 129</span>
        </div>
      </li>
      <li>
        <div class="kontak-icon">🧠</div>
        <div class="kontak-info">
          <strong>Layanan Psikologi Kampus</strong>
          <span>0813-xxxx-xxxx</span>
        </div>
      </li>
    </ul>
    <div class="alert-box">
      ⚠️ Dalam bahaya langsung? Segera hubungi <strong>110</strong> (polisi) atau layanan darurat terdekat.
    </div>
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