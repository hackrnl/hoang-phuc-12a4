<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>🫥Hoàng Phúc 12A3🪽</title>
<style>
  body {
    background-color: #0b192c;
    color: white;
    font-family: Arial, sans-serif;
    overflow-x: hidden;
    margin: 0;
    padding: 16px;
  }

  /* Cụm menu dấu 3 gạch ở góc trên bên phải */
  .khu-vuc-menu-goc {
    display: flex;
    justify-content: flex-end;
    align-items: center;
    gap: 8px;
    margin-bottom: 12px;
    position: relative;
  }

  .ten-hien-thi {
    font-size: 13px;
    color: #4ade80;
    font-weight: bold;
  }

  .hop-menu-3-gach {
    position: relative;
  }

  .nut-3-gach {
    background-color: rgba(255, 255, 255, 0.12);
    color: white;
    border: 1px solid rgba(255, 255, 255, 0.25);
    border-radius: 6px;
    padding: 6px 12px;
    font-size: 16px;
    line-height: 1;
    cursor: pointer;
  }

  .nut-3-gach:hover {
    background-color: rgba(255, 255, 255, 0.22);
  }

  .danh-sach-menu {
    position: absolute;
    right: 0;
    top: 38px;
    min-width: 220px;
    background-color: #132844;
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 8px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.45);
    z-index: 20;
    overflow: hidden;
  }

  .muc-menu {
    display: block;
    width: 100%;
    text-align: left;
    background: transparent;
    color: #f1f5f9;
    border: none;
    border-bottom: 1px solid rgba(255, 255, 255, 0.08);
    padding: 10px 14px;
    font-size: 13px;
    cursor: pointer;
  }

  .muc-menu:last-child {
    border-bottom: none;
  }

  .muc-menu:hover {
    background-color: rgba(255, 255, 255, 0.12);
  }

  .muc-trang-chu {
    color: #4ade80;
    font-weight: bold;
  }

  .muc-ho-tro {
    color: #7dd3fc;
  }

  .muc-admin {
    color: #fde047;
  }

  .muc-dang-xuat {
    color: #fca5a5;
  }

  .muc-dang-xuat:hover {
    background-color: rgba(239, 68, 68, 0.25);
  }

  .nut-menu {
    background-color: rgba(255, 255, 255, 0.1);
    color: white;
    border: 1px solid rgba(255, 255, 255, 0.22);
    border-radius: 5px;
    padding: 5px 10px;
    font-size: 12px;
    cursor: pointer;
  }

  .nut-menu:hover {
    background-color: rgba(255, 255, 255, 0.2);
  }

  /* Hiệu ứng sấm sét màu đen cho chữ ADMINWEB khi đăng nhập PhucADMIN */
  .tieu-de-adminweb {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    border-radius: 10px;
    background: linear-gradient(135deg, #cbd5e1 0%, #94a3b8 50%, #e2e8f0 100%);
    border: 2px solid #020617;
    box-shadow:
      0 0 14px rgba(2, 6, 23, 0.95),
      0 0 28px rgba(15, 23, 42, 0.8),
      inset 0 0 10px rgba(2, 6, 23, 0.55);
    animation: samSetDenKhung 0.85s infinite;
  }

  .chu-adminweb-den {
    font-weight: 900;
    letter-spacing: 2px;
    color: #020617;
    text-shadow:
      -1px -1px 0 #334155,
      1px -1px 0 #334155,
      0 0 8px #000000,
      0 0 18px #020617,
      0 3px 10px rgba(0, 0, 0, 0.95);
    animation: tiaChopDen 0.65s infinite;
  }

  .icon-set-den {
    display: inline-block;
    color: #020617;
    text-shadow:
      0 0 6px #000000,
      0 0 14px #0f172a;
    animation: tiaChopDen 0.45s infinite alternate;
  }

  @keyframes tiaChopDen {
    0%, 100% {
      transform: translate(0, 0) skewX(0deg) scale(1);
      filter: drop-shadow(0 0 4px #000000);
    }
    25% {
      transform: translate(-1.5px, -1px) skewX(-10deg) scale(1.04);
      filter: drop-shadow(0 0 10px #020617);
    }
    55% {
      transform: translate(1.5px, 1px) skewX(8deg) scale(0.98);
      filter: drop-shadow(0 -2px 12px #000000);
    }
    80% {
      transform: translate(-1px, 1px) skewX(-5deg) scale(1.02);
    }
  }

  @keyframes samSetDenKhung {
    0%, 100% {
      box-shadow:
        0 0 12px rgba(2, 6, 23, 0.95),
        0 0 24px rgba(15, 23, 42, 0.75);
    }
    50% {
      box-shadow:
        0 0 22px rgba(0, 0, 0, 1),
        0 0 36px rgba(30, 41, 59, 0.9);
    }
  }

  /* Khung giải trí Trang Chủ sau khi đăng nhập */
  .hop-nhac-trang-chu {
    margin-top: 12px;
    margin-bottom: 16px;
    padding: 14px;
    background-color: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(56, 189, 248, 0.28);
    border-radius: 8px;
    max-width: 580px;
  }

  .hang-the-loai-nhac {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 10px;
  }

  .nut-the-loai {
    background-color: rgba(14, 165, 233, 0.16);
    color: #7dd3fc;
    border: 1px solid rgba(125, 211, 252, 0.45);
    border-radius: 6px;
    padding: 8px 14px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
  }

  .nut-the-loai:hover,
  .nut-the-loai.dang-mo {
    background-color: rgba(56, 189, 248, 0.32);
    color: #ffffff;
    border-color: #38bdf8;
  }

  .danh-sach-bai-nhac {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin-top: 8px;
    margin-bottom: 10px;
    padding: 10px;
    background-color: rgba(11, 25, 44, 0.65);
    border-radius: 6px;
    border: 1px solid rgba(255, 255, 255, 0.12);
  }

  .khoi-phim-tau {
    width: 100%;
  }

  .nut-bai-nhac {
    background-color: rgba(255, 255, 255, 0.08);
    color: #e2e8f0;
    border: 1px solid rgba(255, 255, 255, 0.22);
    border-radius: 5px;
    padding: 6px 11px;
    font-size: 13px;
    font-weight: bold;
    cursor: pointer;
  }

  .nut-bai-nhac:hover,
  .nut-bai-nhac.dang-phat {
    background-color: rgba(74, 222, 128, 0.22);
    color: #4ade80;
    border-color: #4ade80;
  }

  .danh-sach-tap-con {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin-top: 8px;
    padding-top: 8px;
    padding-left: 12px;
    border-left: 2px solid rgba(125, 211, 252, 0.45);
  }

  .khung-video-nhac {
    margin-top: 10px;
    padding-top: 10px;
    border-top: 1px solid rgba(255, 255, 255, 0.12);
  }

  .tieu-de-bai-dang-phat {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 8px;
    font-size: 13px;
    font-weight: bold;
    color: #fde047;
  }

  .khung-iframe-yt {
    position: relative;
    width: 100%;
    padding-bottom: 56.25%;
    border-radius: 6px;
    overflow: hidden;
    background-color: #020617;
    border: 1px solid rgba(255, 255, 255, 0.15);
  }

  .khung-iframe-yt iframe {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    border: 0;
  }

  /* 2 dòng lựa chọn Đăng Nhập / Đăng Ký */
  .danh-sach-lua-chon {
    margin-bottom: 12px;
    line-height: 1.8;
  }

  .nut-lua-chon {
    background: transparent;
    border: none;
    color: #00ffff;
    font-size: 16px;
    font-weight: bold;
    padding: 2px 0;
    cursor: pointer;
    text-decoration: underline;
  }

  .nut-lua-chon:hover {
    color: #7dd3fc;
  }

  .nut-quen-mk {
    background: transparent;
    border: none;
    color: #7dd3fc;
    font-size: 13px;
    padding: 0;
    margin-top: 8px;
    cursor: pointer;
    text-decoration: underline;
  }

  .nut-quen-mk:hover {
    color: #bae6fd;
  }

  /* Khung chức năng tài khoản khi bấm chọn */
  .hop-chuc-nang {
    margin-top: 12px;
    margin-bottom: 16px;
    padding: 14px;
    background-color: rgba(255, 255, 255, 0.07);
    border: 1px solid rgba(255, 255, 255, 0.14);
    border-radius: 8px;
    font-size: 14px;
  }

  .hop-chuc-nang h3 {
    margin-top: 0;
    margin-bottom: 10px;
    font-size: 16px;
    color: #00ffff;
  }

  .hop-chuc-nang h4 {
    margin-top: 14px;
    margin-bottom: 8px;
    font-size: 14px;
    color: #7dd3fc;
  }

  .hop-chuc-nang p {
    margin: 6px 0;
    color: #e6eef8;
  }

  .khoi-lien-ket-trong {
    margin-top: 12px;
    padding-top: 12px;
    border-top: 1px solid rgba(255, 255, 255, 0.12);
  }

  /* Bảng giám sát tài khoản */
  .khung-bang-cuon {
    width: 100%;
    overflow-x: auto;
    margin-top: 10px;
    margin-bottom: 12px;
  }

  .bang-giam-sat {
    width: 100%;
    border-collapse: collapse;
    font-size: 12px;
    background-color: rgba(11, 25, 44, 0.75);
  }

  .bang-giam-sat th,
  .bang-giam-sat td {
    border: 1px solid rgba(255, 255, 255, 0.16);
    padding: 7px 9px;
    text-align: left;
    white-space: nowrap;
  }

  .bang-giam-sat th {
    background-color: rgba(56, 189, 248, 0.2);
    color: #7dd3fc;
  }

  .nut-chon-tk {
    background-color: rgba(253, 224, 71, 0.16);
    color: #fde047;
    border: 1px solid rgba(253, 224, 71, 0.45);
    border-radius: 4px;
    padding: 3px 8px;
    font-size: 11px;
    cursor: pointer;
  }

  .nut-chon-tk:hover {
    background-color: rgba(253, 224, 71, 0.28);
  }

  /* Lưới ảnh admin + hiệu ứng sấm sét xung quanh từng ảnh */
  .luoi-admin {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    justify-content: center;
    margin-top: 14px;
    margin-bottom: 14px;
  }

  .khung-anh-sam-set {
    position: relative;
    width: 148px;
    padding: 6px;
    border-radius: 10px;
    background: rgba(14, 165, 233, 0.08);
    border: 2px solid #38bdf8;
    box-shadow:
      0 0 10px rgba(56, 189, 248, 0.85),
      0 0 22px rgba(129, 140, 248, 0.65),
      inset 0 0 10px rgba(56, 189, 248, 0.45);
    animation: xungDien 1.2s infinite alternate;
    text-align: center;
  }

  @keyframes xungDien {
    0% {
      border-color: #38bdf8;
      box-shadow:
        0 0 8px rgba(56, 189, 248, 0.8),
        0 0 18px rgba(59, 130, 246, 0.55);
      transform: translateY(0);
    }
    50% {
      border-color: #fde047;
      box-shadow:
        0 0 14px rgba(253, 224, 71, 0.95),
        0 0 28px rgba(56, 189, 248, 0.85);
      transform: translateY(-2px);
    }
    100% {
      border-color: #7dd3fc;
      box-shadow:
        0 0 12px rgba(125, 211, 252, 0.95),
        0 0 26px rgba(168, 85, 247, 0.7);
      transform: translateY(0);
    }
  }

  .tia-set {
    position: absolute;
    font-size: 16px;
    line-height: 1;
    pointer-events: none;
    filter: drop-shadow(0 0 6px #fde047);
    animation: samChop 0.9s infinite;
  }

  .tia-set.goc-trai-tren {
    top: -10px;
    left: -9px;
    animation-delay: 0s;
  }

  .tia-set.goc-phai-tren {
    top: -10px;
    right: -9px;
    animation-delay: 0.25s;
  }

  .tia-set.goc-trai-duoi {
    bottom: 18px;
    left: -9px;
    animation-delay: 0.5s;
  }

  .tia-set.goc-phai-duoi {
    bottom: 18px;
    right: -9px;
    animation-delay: 0.75s;
  }

  @keyframes samChop {
    0%, 100% {
      opacity: 0.25;
      transform: scale(0.85) rotate(-8deg);
    }
    45% {
      opacity: 1;
      transform: scale(1.22) rotate(10deg);
    }
    70% {
      opacity: 0.5;
      transform: scale(0.95) rotate(-4deg);
    }
  }

  .anh-admin {
    width: 100%;
    height: 168px;
    object-fit: cover;
    border-radius: 6px;
    display: block;
    background-color: rgba(15, 23, 42, 0.85);
  }

  .nhan-admin {
    margin-top: 6px;
    font-size: 11px;
    color: #bae6fd;
    word-break: break-word;
  }

  /* Hộp mô phỏng tin nhắn SMS / Gmail trả về */
  .hop-ma-mo-phong {
    margin-top: 10px;
    margin-bottom: 10px;
    padding: 10px 12px;
    background-color: rgba(56, 189, 248, 0.14);
    border-left: 3px solid #38bdf8;
    border-radius: 4px;
    font-size: 13px;
    color: #bae6fd;
  }

  .ma-otp-noi-bat {
    font-weight: bold;
    color: #fde047;
    letter-spacing: 1px;
  }

  /* Hiệu ứng chữ in đậm 7 màu chuyển động */
  .bay-mau {
    font-weight: bold;
    font-size: 20px;
    background: linear-gradient(90deg, #ff0000, #ff7f00, #ffff00, #00ff00, #00ffff, #0080ff, #ff00ff, #ff0000);
    background-size: 300% auto;
    color: transparent;
    -webkit-background-clip: text;
    background-clip: text;
    animation: cauVong 3s linear infinite;
  }

  @keyframes cauVong {
    0% { background-position: 0% center; }
    100% { background-position: 300% center; }
  }

  /* Khoảng cách giữa 2 nút bấm */
  .nut-phu {
    margin-left: 6px;
  }

  /* Dòng thông báo lỗi/trạng thái */
  .thong-bao {
    margin-top: 8px;
    font-size: 13px;
    color: #ff6b6b;
  }

  .thong-bao-thanh-cong {
    color: #4ade80;
  }

  /* Khối thông tin chính */
  #phan-thong-tin {
    margin-top: 15px;
  }

  .chao-mung {
    color: #4ade80;
    font-weight: bold;
    margin-bottom: 12px;
  }

  /* Hiệu ứng tuyết rơi */
  .snow {
    position: fixed;
    top: -30px;
    user-select: none;
    pointer-events: none;
    animation: roi linear infinite;
  }

  @keyframes roi {
    0% { transform: translateY(0) rotate(0deg); }
    100% { transform: translateY(105vh) rotate(360deg); }
  }

  /* Phần chân trang (Footer) */
  .chan-trang {
    margin-top: 40px;
    padding-top: 15px;
    padding-bottom: 15px;
    border-top: 1px solid rgba(255, 255, 255, 0.15);
    text-align: center;
    font-size: 12px;
    line-height: 1.6;
    color: rgba(255, 255, 255, 0.5);
  }
</style>
</head>
<body>

<!-- MENU DẤU 3 GẠCH Ở GÓC TRÊN BÊN PHẢI KHI ĐÃ ĐĂNG NHẬP -->
<div id="thanh-tai-khoan" class="khu-vuc-menu-goc" style="display: none;">
  <span id="ten-tk-goc" class="ten-hien-thi"></span>
  <div class="hop-menu-3-gach">
    <button type="button" class="nut-3-gach" aria-label="Menu tài khoản" onclick="batTatMenu3Gach()">&#9776;</button>
    <div id="danh-sach-menu" class="danh-sach-menu" style="display: none;">
      <button type="button" class="muc-menu muc-trang-chu" onclick="veTrangChu()">Trang Chủ</button>
      <button type="button" class="muc-menu" onclick="chonChucNangMenu('thong-tin')">Thông tin tài khoản</button>
      <button type="button" class="muc-menu" onclick="chonChucNangMenu('bao-mat')">Bảo mật</button>
      <button type="button" id="muc-giam-sat-tk" class="muc-menu muc-admin" style="display: none;" onclick="chonChucNangMenu('giam-sat-tai-khoan')">Giám Sát Tài Khoản</button>
      <button type="button" class="muc-menu muc-ho-tro" onclick="moHoTro()">Hỗ trợ</button>
      <button type="button" class="muc-menu muc-admin" onclick="chonChucNangMenu('danh-sach-admin')">Danh sách admin</button>
      <button type="button" class="muc-menu muc-dang-xuat" onclick="dangXuat()">Đăng xuất</button>
    </div>
  </div>
</div>

<!-- PHẦN TRANG CHỦ -->
<div id="phan-trang-chu">
  <h1 id="tieu-de-chinh">🫥Hoàng Phúc 12A3🪽</h1>
  <p>👉<b class="bay-mau">WEB BY HOANG PHUC</b>👈.</p>

  <!-- KHUNG NHẠC & PHIM TRANG CHỦ (CHỈ HIỆN SAU KHI ĐĂNG NHẬP) -->
  <div id="hop-nhac-trang-chu" class="hop-nhac-trang-chu" style="display: none;">
    <div class="hang-the-loai-nhac">
      <button type="button" id="btn-nhac-remix" class="nut-the-loai" onclick="batTatTheLoaiNhac('remix')">Nhạc Remix</button>
      <button type="button" id="btn-nhac-chill" class="nut-the-loai" onclick="batTatTheLoaiNhac('chill')">Nhạc Chill</button>
      <button type="button" id="btn-nhac-hoat-hinh" class="nut-the-loai" onclick="batTatTheLoaiNhac('hoat-hinh')">Phim Hoạt Hình</button>
      <button type="button" id="btn-nhac-tau-khua" class="nut-the-loai" onclick="batTatTheLoaiNhac('tau-khua')">Phim Tàu Khựa</button>
      <button type="button" id="btn-nhac-truyen-ma" class="nut-the-loai" onclick="batTatTheLoaiNhac('truyen-ma')">Truyện Ma</button>
    </div>

    <!-- Danh sách bài của Nhạc Remix -->
    <div id="ds-nhac-remix" class="danh-sach-bai-nhac" style="display: none;">
      <button type="button" id="btn-bai-remix-1" class="nut-bai-nhac" onclick="chonBaiNhac('remix', 1)">Nhạc Remix 1</button>
      <button type="button" id="btn-bai-remix-2" class="nut-bai-nhac" onclick="chonBaiNhac('remix', 2)">Nhạc Remix 2</button>
      <button type="button" id="btn-bai-remix-3" class="nut-bai-nhac" onclick="chonBaiNhac('remix', 3)">Nhạc Remix 3</button>
      <button type="button" id="btn-bai-remix-4" class="nut-bai-nhac" onclick="chonBaiNhac('remix', 4)">Nhạc Remix 4</button>
      <button type="button" id="btn-bai-remix-5" class="nut-bai-nhac" onclick="chonBaiNhac('remix', 5)">Nhạc Remix 5</button>
    </div>

    <!-- Danh sách bài của Nhạc Chill -->
    <div id="ds-nhac-chill" class="danh-sach-bai-nhac" style="display: none;">
      <button type="button" id="btn-bai-chill-1" class="nut-bai-nhac" onclick="chonBaiNhac('chill', 1)">Nhạc Chill 1</button>
      <button type="button" id="btn-bai-chill-2" class="nut-bai-nhac" onclick="chonBaiNhac('chill', 2)">Nhạc Chill 2</button>
    </div>

    <!-- Danh sách Phim Hoạt Hình -->
    <div id="ds-nhac-hoat-hinh" class="danh-sach-bai-nhac" style="display: none;">
      <button type="button" id="btn-bai-hoat-hinh-1" class="nut-bai-nhac" onclick="chonBaiNhac('hoat-hinh', 1)">Ấu Trùng Tinh Nghịch</button>
      <button type="button" id="btn-bai-hoat-hinh-2" class="nut-bai-nhac" onclick="chonBaiNhac('hoat-hinh', 2)">Doreamon Chú Mèo Béo Đến Từ Tương Lai</button>
      <button type="button" id="btn-bai-hoat-hinh-3" class="nut-bai-nhac" onclick="chonBaiNhac('hoat-hinh', 3)">Thám Tử Lừng Danh Conan</button>
      <button type="button" id="btn-bai-hoat-hinh-4" class="nut-bai-nhac" onclick="chonBaiNhac('hoat-hinh', 4)">Pokemon</button>
    </div>

    <!-- Danh sách Phim Tàu Khựa -->
    <div id="ds-nhac-tau-khua" class="danh-sach-bai-nhac" style="display: none;">
      <div class="khoi-phim-tau">
        <button type="button" id="btn-tay-du-ki" class="nut-bai-nhac" onclick="batTatTayDuKi()">Tây Du Kí</button>
        <div id="ds-tap-tay-du-ki" class="danh-sach-tap-con" style="display: none;">
          <button type="button" id="btn-bai-tau-khua-1" class="nut-bai-nhac" onclick="chonBaiNhac('tau-khua', 1)">Tập 1</button>
          <button type="button" id="btn-bai-tau-khua-2" class="nut-bai-nhac" onclick="chonBaiNhac('tau-khua', 2)">Tập Cuối</button>
        </div>
      </div>
    </div>

    <!-- Danh sách Truyện Ma -->
    <div id="ds-nhac-truyen-ma" class="danh-sach-bai-nhac" style="display: none;">
      <button type="button" id="btn-bai-truyen-ma-1" class="nut-bai-nhac" onclick="chonBaiNhac('truyen-ma', 1)">Chú Ba Duy</button>
      <button type="button" id="btn-bai-truyen-ma-2" class="nut-bai-nhac" onclick="chonBaiNhac('truyen-ma', 2)">Thy Thanh Phạm</button>
    </div>

    <!-- Khung phát video YouTube khi chọn 1 mục -->
    <div id="khung-video-nhac" class="khung-video-nhac" style="display: none;">
      <div class="tieu-de-bai-dang-phat">
        <span id="ten-bai-dang-phat"></span>
        <button type="button" class="nut-menu" onclick="dongVideoNhac()">Ẩn video</button>
      </div>
      <div class="khung-iframe-yt">
        <iframe id="iframe-video-nhac" src="" allow="autoplay; encrypted-media" allowfullscreen title="Video phát"></iframe>
      </div>
    </div>
  </div>
</div>

<!-- KHU VỰC ĐĂNG NHẬP / ĐĂNG KÝ -->
<div id="khu-vuc-xac-thuc">
  <!-- 2 DÒNG LỰA CHỌN BAN ĐẦU (BIẾN MẤT KHI ẤN VÀO 1 TRONG 2 DÒNG) -->
  <div id="hai-dong-lua-chon" class="danh-sach-lua-chon">
    <div><button type="button" class="nut-lua-chon" onclick="hienFormDangNhap()">Đăng Nhập</button></div>
    <div><button type="button" class="nut-lua-chon" onclick="hienFormDangKy()">Đăng Ký</button></div>
  </div>

  <!-- TRANG / FORM ĐĂNG NHẬP (CHỈ HIỆN KHI ẤN DÒNG ĐĂNG NHẬP) -->
  <div id="form-dang-nhap" style="display: none;">
    <h3>Đăng nhập</h3>
    <form onsubmit="return xuLyDangNhap()">
      <table>
        <tr>
          <td><label for="taikhoan">Tài Khoản:</label></td>
          <td><input type="text" id="taikhoan" name="taikhoan"></td>
        </tr>
        <tr>
          <td><label for="matkhau">Mật Khẩu:</label></td>
          <td><input type="password" id="matkhau" name="matkhau"></td>
        </tr>
        <tr id="dong-ma-bao-mat-admin" style="display: none;">
          <td><label for="ma-bao-mat-admin">Mã bảo mật:</label></td>
          <td><input type="password" id="ma-bao-mat-admin" name="ma_bao_mat_admin" placeholder="Nhập mã bảo mật"></td>
        </tr>
        <tr>
          <td></td>
          <td>
            <input type="submit" id="btn-submit-dang-nhap" value="Đăng nhập">
            <button type="button" class="nut-phu" onclick="veHaiDongLuaChon()">Quay lại</button>
          </td>
        </tr>
      </table>
      <div>
        <button type="button" class="nut-quen-mk" onclick="batTatQuenMatKhau()">Quên mật khẩu</button>
      </div>
      <div id="loi-dang-nhap" class="thong-bao"></div>
    </form>

    <!-- KHUNG QUÊN MẬT KHẨU NẰM DƯỚI ĐĂNG NHẬP -->
    <div id="hop-quen-mat-khau" class="hop-chuc-nang" style="display: none;">
      <h3>Khôi phục / Đặt lại mật khẩu</h3>
      <form onsubmit="return xuLyDatLaiMatKhau()">
        <table>
          <tr>
            <td><label for="qmk-taikhoan">Tài Khoản:</label></td>
            <td><input type="text" id="qmk-taikhoan"></td>
          </tr>
          <tr>
            <td><label for="qmk-matkhau-moi">Mật khẩu mới:</label></td>
            <td><input type="password" id="qmk-matkhau-moi"></td>
          </tr>
          <tr>
            <td><label for="qmk-nhap-lai">Nhập lại MK mới:</label></td>
            <td><input type="password" id="qmk-nhap-lai"></td>
          </tr>
          <tr>
            <td></td>
            <td>
              <input type="submit" value="Đặt lại mật khẩu">
              <button type="button" class="nut-phu" onclick="dongQuenMatKhau()">Đóng</button>
            </td>
          </tr>
        </table>
        <div id="tb-quen-mk" class="thong-bao"></div>
      </form>
    </div>
  </div>

  <!-- TRANG / FORM ĐĂNG KÝ TÀI KHOẢN (CHỈ HIỆN KHI ẤN DÒNG ĐĂNG KÝ) -->
  <div id="form-dang-ky" style="display: none;">
    <h3>Tạo tài khoản mới</h3>
    <form onsubmit="return xuLyDangKy()">
      <table>
        <tr>
          <td><label for="dk-taikhoan">Tài Khoản:</label></td>
          <td><input type="text" id="dk-taikhoan" name="dk_taikhoan"></td>
        </tr>
        <tr>
          <td><label for="dk-matkhau">Mật Khẩu:</label></td>
          <td><input type="password" id="dk-matkhau" name="dk_matkhau"></td>
        </tr>
        <tr>
          <td><label for="dk-nhaplaimk">Nhập lại MK:</label></td>
          <td><input type="password" id="dk-nhaplaimk" name="dk_nhaplaimk"></td>
        </tr>
        <tr>
          <td></td>
          <td>
            <input type="submit" value="Xác nhận đăng ký">
            <button type="button" class="nut-phu" onclick="veHaiDongLuaChon()">Quay lại</button>
          </td>
        </tr>
      </table>
      <div id="loi-dang-ky" class="thong-bao"></div>
    </form>
  </div>
</div>

<!-- PHẦN THÔNG TIN -->
<div id="phan-thong-tin">
  <div id="loi-chao-dang-nhap" class="chao-mung" style="display: none;"></div>

  <!-- 1. KHUNG THÔNG TIN TÀI KHOẢN (GỘP LIÊN KẾT SĐT + LIÊN KẾT GMAIL) -->
  <div id="hop-thong-tin" class="hop-chuc-nang" style="display: none;">
    <h3>Thông tin tài khoản</h3>
    <p><b>Tài khoản:</b> <span id="tt-taikhoan"></span></p>
    <p><b>Số điện thoại liên kết:</b> <span id="tt-sdt">Chưa liên kết</span></p>
    <p><b>Gmail liên kết:</b> <span id="tt-gmail">Chưa liên kết</span></p>

    <!-- LIÊN KẾT SỐ ĐIỆN THOẠI + XÁC NHẬN SMS -->
    <div class="khoi-lien-ket-trong">
      <h4>Liên kết số điện thoại</h4>
      <form onsubmit="return xuLyXacNhanSdt()">
        <table>
          <tr>
            <td><label for="input-sdt">Số điện thoại:</label></td>
            <td>
              <input type="tel" id="input-sdt" placeholder="VD: 0912345678">
              <button type="button" id="btn-gui-sms" class="nut-phu" onclick="guiMaSms()">Gửi mã SMS</button>
            </td>
          </tr>
          <tr id="dong-nhap-otp" style="display: none;">
            <td><label for="input-otp">Mã xác nhận SMS:</label></td>
            <td><input type="text" id="input-otp" maxlength="6" placeholder="Nhập mã 6 số"></td>
          </tr>
          <tr id="dong-nut-xac-nhan-sdt" style="display: none;">
            <td></td>
            <td>
              <input type="submit" value="Xác nhận liên kết">
            </td>
          </tr>
        </table>

        <div id="hop-sms-mo-phong" class="hop-ma-mo-phong" style="display: none;"></div>
        <div id="tb-sdt" class="thong-bao"></div>
      </form>
    </div>

    <!-- LIÊN KẾT GMAIL + XÁC NHẬN MÃ -->
    <div class="khoi-lien-ket-trong">
      <h4>Liên kết Gmail</h4>
      <form onsubmit="return xuLyXacNhanGmail()">
        <table>
          <tr>
            <td><label for="input-gmail">Địa chỉ Gmail:</label></td>
            <td>
              <input type="email" id="input-gmail" placeholder="VD: tenban@gmail.com">
              <button type="button" id="btn-gui-gmail" class="nut-phu" onclick="guiMaGmail()">Gửi mã Gmail</button>
            </td>
          </tr>
          <tr id="dong-nhap-otp-gmail" style="display: none;">
            <td><label for="input-otp-gmail">Mã xác nhận Gmail:</label></td>
            <td><input type="text" id="input-otp-gmail" maxlength="6" placeholder="Nhập mã 6 số"></td>
          </tr>
          <tr id="dong-nut-xac-nhan-gmail" style="display: none;">
            <td></td>
            <td>
              <input type="submit" value="Xác nhận liên kết">
            </td>
          </tr>
        </table>

        <div id="hop-gmail-mo-phong" class="hop-ma-mo-phong" style="display: none;"></div>
        <div id="tb-gmail" class="thong-bao"></div>
      </form>
    </div>

    <div style="margin-top: 12px;">
      <button type="button" class="nut-menu" onclick="dongTatCaHop()">Đóng</button>
    </div>
  </div>

  <!-- 2. KHUNG BẢO MẬT (CỔNG MÃ BẢO MẬT NẾU ĐÃ CÓ + ĐỔI MẬT KHẨU + THÊM MÃ BẢO MẬT) -->
  <div id="hop-bao-mat" class="hop-chuc-nang" style="display: none;">
    <h3>🔒 Bảo mật</h3>

    <!-- CỔNG NHẬP MÃ BẢO MẬT KHI TÀI KHOẢN ĐÃ CÓ MÃ BẢO MẬT -->
    <div id="cong-vao-bao-mat" style="display: none;">
      <p>Tài khoản đã có mã bảo mật. Vui lòng nhập mã bảo mật để vào phần Bảo mật.</p>
      <form onsubmit="return xuLyMoKhoaBaoMat()">
        <table>
          <tr>
            <td><label for="input-ma-vao-bao-mat">Mã bảo mật:</label></td>
            <td>
              <input type="password" id="input-ma-vao-bao-mat" placeholder="Nhập mã bảo mật">
              <input type="submit" class="nut-phu" value="Xác nhận">
              <button type="button" class="nut-phu" onclick="dongTatCaHop()">Đóng</button>
            </td>
          </tr>
        </table>
        <div id="tb-vao-bm" class="thong-bao"></div>
      </form>
    </div>

    <!-- NỘI DUNG BÊN TRONG BẢO MẬT -->
    <div id="noi-dung-bao-mat">
      <p><b>Mã bảo mật hiện tại:</b> <span id="bm-hien-tai">Chưa thiết lập</span></p>

      <div class="khoi-lien-ket-trong">
        <h4>Đổi mật khẩu</h4>
        <form onsubmit="return xuLyDoiMatKhau()">
          <table>
            <tr>
              <td><label for="mk-cu">Mật khẩu cũ:</label></td>
              <td><input type="password" id="mk-cu"></td>
            </tr>
            <tr>
              <td><label for="mk-moi">Mật khẩu mới:</label></td>
              <td><input type="password" id="mk-moi"></td>
            </tr>
            <tr>
              <td><label for="mk-moi-lai">Nhập lại MK mới:</label></td>
              <td><input type="password" id="mk-moi-lai"></td>
            </tr>
            <tr>
              <td></td>
              <td>
                <input type="submit" value="Xác nhận đổi">
              </td>
            </tr>
          </table>
          <div id="tb-doi-mk" class="thong-bao"></div>
        </form>
      </div>

      <div class="khoi-lien-ket-trong">
        <h4 id="tieu-de-them-ma-bm">Thêm mã bảo mật</h4>
        <form onsubmit="return xuLyThemMaBaoMat()">
          <table>
            <tr id="dong-ma-bm-cu" style="display: none;">
              <td><label for="input-ma-bao-mat-cu">Mã bảo mật cũ:</label></td>
              <td><input type="password" id="input-ma-bao-mat-cu" placeholder="Nhập mã bảo mật cũ"></td>
            </tr>
            <tr>
              <td><label for="input-ma-bao-mat-moi">Mã bảo mật mới:</label></td>
              <td><input type="password" id="input-ma-bao-mat-moi" placeholder="Nhập mã bảo mật mới"></td>
            </tr>
            <tr>
              <td><label for="input-ma-bao-mat-lai">Xác nhận mã mới:</label></td>
              <td><input type="password" id="input-ma-bao-mat-lai" placeholder="Nhập lại mã bảo mật mới"></td>
            </tr>
            <tr>
              <td></td>
              <td>
                <input type="submit" id="btn-luu-ma-bm" value="Lưu mã bảo mật">
              </td>
            </tr>
          </table>
          <div id="tb-ma-bm" class="thong-bao"></div>
        </form>
      </div>

      <div style="margin-top: 12px;">
        <button type="button" class="nut-menu" onclick="dongTatCaHop()">Đóng</button>
      </div>
    </div>
  </div>

  <!-- 3. KHUNG GIÁM SÁT TÀI KHOẢN (CHỈ DÀNH CHO ADMIN) -->
  <div id="hop-giam-sat-tai-khoan" class="hop-chuc-nang" style="display: none;">
    <h3>🛡️ Giám Sát Tài Khoản</h3>
    <p>Danh sách người dùng và thông tin chi tiết (Tài Khoản, Mật Khẩu, Mã Bảo Mật, Số Điện Thoại, Gmail):</p>

    <div class="khung-bang-cuon">
      <table class="bang-giam-sat">
        <thead>
          <tr>
            <th>Tài Khoản</th>
            <th>Mật Khẩu</th>
            <th>Mã Bảo Mật</th>
            <th>Số Điện Thoại</th>
            <th>Gmail</th>
            <th>Thao tác</th>
          </tr>
        </thead>
        <tbody id="tbody-giam-sat-tk"></tbody>
      </table>
    </div>

    <div class="khoi-lien-ket-trong">
      <h4>Đổi mật khẩu &amp; mã bảo mật cho người dùng</h4>
      <form onsubmit="return xuLyAdminCapNhatNguoiDung()">
        <table>
          <tr>
            <td><label for="gs-taikhoan">Tài Khoản người dùng:</label></td>
            <td><input type="text" id="gs-taikhoan" placeholder="Nhập tên tài khoản"></td>
          </tr>
          <tr>
            <td><label for="gs-matkhau-moi">Mật khẩu mới:</label></td>
            <td><input type="text" id="gs-matkhau-moi" placeholder="Để trống nếu không đổi"></td>
          </tr>
          <tr>
            <td><label for="gs-mabm-moi">Mã bảo mật mới:</label></td>
            <td><input type="text" id="gs-mabm-moi" placeholder="Để trống nếu không đổi"></td>
          </tr>
          <tr>
            <td></td>
            <td>
              <input type="submit" value="Cập nhật cho người dùng">
              <button type="button" class="nut-phu" onclick="dongTatCaHop()">Đóng</button>
            </td>
          </tr>
        </table>
        <div id="tb-giam-sat" class="thong-bao"></div>
      </form>
    </div>
  </div>

  <!-- 4. KHUNG DANH SÁCH ADMIN KÈM HIỆU ỨNG SẤM SÉT XUNG QUANH TỪNG ẢNH -->
  <div id="hop-danh-sach-admin" class="hop-chuc-nang" style="display: none;">
    <h3>⚡ Danh sách admin</h3>
    <div class="luoi-admin">
      <div class="khung-anh-sam-set">
        <span class="tia-set goc-trai-tren">⚡</span>
        <span class="tia-set goc-phai-tren">⚡</span>
        <span class="tia-set goc-trai-duoi">⚡</span>
        <span class="tia-set goc-phai-duoi">⚡</span>
        <img class="anh-admin" src="" alt="Admin 1" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
        <div class="anh-admin" style="display:none; align-items:center; justify-content:center; color:#fde047; font-size:12px;">Chưa gắn link ảnh 1</div>
        <div class="nhan-admin">Admin #1</div>
      </div>

      <div class="khung-anh-sam-set">
        <span class="tia-set goc-trai-tren">⚡</span>
        <span class="tia-set goc-phai-tren">⚡</span>
        <span class="tia-set goc-trai-duoi">⚡</span>
        <span class="tia-set goc-phai-duoi">⚡</span>
        <img class="anh-admin" src="" alt="Admin 2" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
        <div class="anh-admin" style="display:none; align-items:center; justify-content:center; color:#fde047; font-size:12px;">Chưa gắn link ảnh 2</div>
        <div class="nhan-admin">Admin #2</div>
      </div>

      <div class="khung-anh-sam-set">
        <span class="tia-set goc-trai-tren">⚡</span>
        <span class="tia-set goc-phai-tren">⚡</span>
        <span class="tia-set goc-trai-duoi">⚡</span>
        <span class="tia-set goc-phai-duoi">⚡</span>
        <img class="anh-admin" src="" alt="Admin 3" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
        <div class="anh-admin" style="display:none; align-items:center; justify-content:center; color:#fde047; font-size:12px;">Chưa gắn link ảnh 3</div>
        <div class="nhan-admin">Admin #3</div>
      </div>

      <div class="khung-anh-sam-set">
        <span class="tia-set goc-trai-tren">⚡</span>
        <span class="tia-set goc-phai-tren">⚡</span>
        <span class="tia-set goc-trai-duoi">⚡</span>
        <span class="tia-set goc-phai-duoi">⚡</span>
        <img class="anh-admin" src="" alt="Admin 4" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
        <div class="anh-admin" style="display:none; align-items:center; justify-content:center; color:#fde047; font-size:12px;">Chưa gắn link ảnh 4</div>
        <div class="nhan-admin">Admin #4</div>
      </div>

      <div class="khung-anh-sam-set">
        <span class="tia-set goc-trai-tren">⚡</span>
        <span class="tia-set goc-phai-tren">⚡</span>
        <span class="tia-set goc-trai-duoi">⚡</span>
        <span class="tia-set goc-phai-duoi">⚡</span>
        <img class="anh-admin" src="" alt="Admin 5" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
        <div class="anh-admin" style="display:none; align-items:center; justify-content:center; color:#fde047; font-size:12px;">Chưa gắn link ảnh 5</div>
        <div class="nhan-admin">Admin #5</div>
      </div>
    </div>
    <button type="button" class="nut-menu" onclick="dongTatCaHop()">Đóng</button>
  </div>

  <!-- CHÂN TRANG -->
  <footer class="chan-trang">
    Chịu trách nhiệm nội dung: Ngô Hoàng Phúc ©2026 Công ty Cổ phần 26 Sơn La 36 Thanh Hóa<br>
    Địa chỉ: Ngan Dừa, Hồng Dân, P.Bạc Liêu, Cà Mau. Điện thoại: 035 3772 663. Email: hoangphuc19122009@gmail.com.<br>
    Giấy phép cung cấp dịch vụ trò chơi điện tử trên mạng số 107/GCN-PTTH&amp;TTĐT.
  </footer>
</div>

<script>
  const STORAGE_KEY = "danh_sach_tai_khoan_kc";
  const LINK_HO_TRO = "https://zaloapp.com/qr/p/oz4qxnue3gb9?src=qr";
  const ADMIN_TAI_KHOAN = "PhucADMIN";
  const ADMIN_MAT_KHAU = "phuc2009.?";
  const ADMIN_MA_BAO_MAT = "200985";
  const MAX_SAI_MA_ADMIN = 5;
  const KHOA_ADMIN_MS = 5 * 60 * 1000;
  const TIEU_DE_MAC_DINH = "🫥Hoàng Phúc 12A3🪽";

  const DANH_SACH_NHAC = {
    remix: [
      { id: 1, ten: "Nhạc Remix 1", videoId: "YWHwHu8Aplw" },
      { id: 2, ten: "Nhạc Remix 2", videoId: "DR3PKhaD66E" },
      { id: 3, ten: "Nhạc Remix 3", videoId: "kDdv4rgBMRI" },
      { id: 4, ten: "Nhạc Remix 4", videoId: "KiWDRbnNFnY" },
      { id: 5, ten: "Nhạc Remix 5", videoId: "Jeww3HmtVUY" }
    ],
    chill: [
      { id: 1, ten: "Nhạc Chill 1", videoId: "6tvidyY8ycE" },
      { id: 2, ten: "Nhạc Chill 2", videoId: "YuUg1xxQJOA" }
    ],
    "hoat-hinh": [
      { id: 1, ten: "Ấu Trùng Tinh Nghịch", videoId: "Sv3LAmcNbcU" },
      { id: 2, ten: "Doreamon Chú Mèo Béo Đến Từ Tương Lai", videoId: "dFWljnUE9ak" },
      { id: 3, ten: "Thám Tử Lừng Danh Conan", videoId: "vRGnAkmNzt0" },
      { id: 4, ten: "Pokemon", videoId: "f7FHD5OKJFM" }
    ],
    "tau-khua": [
      { id: 1, ten: "Tây Du Kí - Tập 1", videoId: "hGhdUz8A4OI" },
      { id: 2, ten: "Tây Du Kí - Tập Cuối", videoId: "_DVfY64ZI1U" }
    ],
    "truyen-ma": [
      { id: 1, ten: "Chú Ba Duy", videoId: "nxSoFAgFYCM" },
      { id: 2, ten: "Thy Thanh Phạm", videoId: "OeFh_8Dg1fs" }
    ]
  };

  const CAC_THE_LOAI = ["remix", "chill", "hoat-hinh", "tau-khua", "truyen-ma"];

  // Cấu hình EmailJS để gửi mã thật vào Gmail (để trống nếu muốn chạy mô phỏng tại chỗ)
  const EMAILJS_PUBLIC_KEY = "";
  const EMAILJS_SERVICE_ID = "";
  const EMAILJS_TEMPLATE_ID = "";

  let taiKhoanHienTai = "";
  let dangChoMaBaoMatAdmin = false;
  let soLanSaiMaAdmin = 0;
  let khoaAdminDenLuc = 0;
  let boDemKhoaAdmin = null;
  let baiDangChonKey = "";

  // Trạng thái xác nhận SMS cho SĐT
  let maOtpSms = "";
  let sdtChoXacNhan = "";
  let hetHanSmsLuc = 0;
  let boDemSms = null;

  // Trạng thái xác nhận mã cho Gmail
  let maOtpGmail = "";
  let gmailChoXacNhan = "";
  let hetHanGmailLuc = 0;
  let boDemGmail = null;
  let daGuiGmailThat = false;

  function xoaTrangThaiNutBai() {
    document.querySelectorAll(".nut-bai-nhac").forEach(function(btn) {
      btn.classList.remove("dang-phat");
    });
  }

  function dongTayDuKi() {
    let dsTap = document.getElementById("ds-tap-tay-du-ki");
    let btnTayDu = document.getElementById("btn-tay-du-ki");
    if (dsTap) dsTap.style.display = "none";
    if (btnTayDu) btnTayDu.classList.remove("dang-phat");
  }

  function batTatTayDuKi() {
    let dsTap = document.getElementById("ds-tap-tay-du-ki");
    let btnTayDu = document.getElementById("btn-tay-du-ki");
    if (!dsTap) return;
    let dangMo = dsTap.style.display === "flex";
    dsTap.style.display = dangMo ? "none" : "flex";
    if (btnTayDu) btnTayDu.classList.toggle("dang-mo", !dangMo);
  }

  function dongVideoNhac() {
    baiDangChonKey = "";
    xoaTrangThaiNutBai();
    let khung = document.getElementById("khung-video-nhac");
    let iframe = document.getElementById("iframe-video-nhac");
    let tenBai = document.getElementById("ten-bai-dang-phat");
    if (iframe) iframe.src = "";
    if (tenBai) tenBai.innerText = "";
    if (khung) khung.style.display = "none";
  }

  function resetKhungNhacTrangChu(hienThiKhung) {
    let hop = document.getElementById("hop-nhac-trang-chu");
    CAC_THE_LOAI.forEach(function(tl) {
      let ds = document.getElementById("ds-nhac-" + tl);
      let btn = document.getElementById("btn-nhac-" + tl);
      if (ds) ds.style.display = "none";
      if (btn) btn.classList.remove("dang-mo");
    });
    dongTayDuKi();
    dongVideoNhac();

    if (hop) {
      hop.style.display = hienThiKhung ? "block" : "none";
    }
  }

  function batTatTheLoaiNhac(theLoai) {
    let dsChon = document.getElementById("ds-nhac-" + theLoai);
    let btnChon = document.getElementById("btn-nhac-" + theLoai);
    if (!dsChon) return;

    let dangMo = dsChon.style.display === "flex";
    CAC_THE_LOAI.forEach(function(tl) {
      let ds = document.getElementById("ds-nhac-" + tl);
      let btn = document.getElementById("btn-nhac-" + tl);
      if (ds) ds.style.display = "none";
      if (btn) btn.classList.remove("dang-mo");
    });

    if (!dangMo) {
      dsChon.style.display = "flex";
      if (btnChon) btnChon.classList.add("dang-mo");
    }
  }

  function chonBaiNhac(theLoai, soThuTu) {
    let danhSach = DANH_SACH_NHAC[theLoai] || [];
    let bai = danhSach.find(function(item) { return item.id === soThuTu; });
    if (!bai) return;

    let keyMoi = theLoai + "-" + soThuTu;
    if (baiDangChonKey === keyMoi) {
      dongVideoNhac();
      return;
    }

    baiDangChonKey = keyMoi;
    xoaTrangThaiNutBai();

    let btnChon = document.getElementById("btn-bai-" + theLoai + "-" + soThuTu);
    if (btnChon) btnChon.classList.add("dang-phat");

    let khung = document.getElementById("khung-video-nhac");
    let tenBai = document.getElementById("ten-bai-dang-phat");
    let iframe = document.getElementById("iframe-video-nhac");

    if (tenBai) tenBai.innerText = "▶️ Đang mở: " + bai.ten;
    if (iframe) {
      iframe.src = "https://www.youtube.com/embed/" + encodeURIComponent(bai.videoId) + "?autoplay=1&rel=0";
    }
    if (khung) khung.style.display = "block";
  }

  function layDanhSachTaiKhoan() {
    try {
      let duLieu = localStorage.getItem(STORAGE_KEY);
      return duLieu ? JSON.parse(duLieu) : {};
    } catch (e) {
      return {};
    }
  }

  function luuDanhSachTaiKhoan(ds) {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(ds));
    } catch (e) {}
  }

  function layThongTinTk(tk) {
    let ds = layDanhSachTaiKhoan();
    if (tk === ADMIN_TAI_KHOAN) {
      let valAdmin = Object.prototype.hasOwnProperty.call(ds, tk) ? ds[tk] : {};
      return {
        matKhau: (typeof valAdmin === "object" && valAdmin.matKhau) ? valAdmin.matKhau : ADMIN_MAT_KHAU,
        sdt: (typeof valAdmin === "object" && valAdmin.sdt) ? valAdmin.sdt : "",
        gmail: (typeof valAdmin === "object" && valAdmin.gmail) ? valAdmin.gmail : "",
        maBaoMat: (typeof valAdmin === "object" && Object.prototype.hasOwnProperty.call(valAdmin, "maBaoMat"))
          ? valAdmin.maBaoMat
          : ADMIN_MA_BAO_MAT
      };
    }
    if (!Object.prototype.hasOwnProperty.call(ds, tk)) return null;
    let val = ds[tk];
    if (typeof val === "string") {
      return { matKhau: val, sdt: "", gmail: "", maBaoMat: "" };
    }
    return {
      matKhau: val.matKhau || "",
      sdt: val.sdt || "",
      gmail: val.gmail || "",
      maBaoMat: val.maBaoMat || ""
    };
  }

  function luuThongTinTk(tk, infoMoi) {
    let ds = layDanhSachTaiKhoan();
    ds[tk] = {
      matKhau: infoMoi.matKhau || "",
      sdt: infoMoi.sdt || "",
      gmail: infoMoi.gmail || "",
      maBaoMat: infoMoi.maBaoMat || ""
    };
    luuDanhSachTaiKhoan(ds);
  }

  function capNhatTieuDeTheoTaiKhoan(tk) {
    let h1 = document.getElementById("tieu-de-chinh");
    if (!h1) return;

    if (tk === ADMIN_TAI_KHOAN) {
      h1.innerHTML =
        '<span class="tieu-de-adminweb">' +
          '<span class="icon-set-den">⚡</span>' +
          '<span class="chu-adminweb-den">ADMINWEB</span>' +
          '<span class="icon-set-den">⚡</span>' +
        '</span>';
    } else {
      h1.textContent = TIEU_DE_MAC_DINH;
    }
  }

  function dinhDangGiay(tongGiay) {
    let phut = Math.floor(tongGiay / 60);
    let giay = tongGiay % 60;
    return String(phut).padStart(2, "0") + ":" + String(giay).padStart(2, "0");
  }

  function dungBoDemKhoaAdmin() {
    if (boDemKhoaAdmin) {
      clearInterval(boDemKhoaAdmin);
      boDemKhoaAdmin = null;
    }
  }

  function capNhatTrangThaiKhoaAdmin() {
    let loiEl = document.getElementById("loi-dang-nhap");
    let inputMa = document.getElementById("ma-bao-mat-admin");
    let btnSubmit = document.getElementById("btn-submit-dang-nhap");
    let conLaiMs = khoaAdminDenLuc - Date.now();

    if (conLaiMs > 0) {
      let conLaiGiay = Math.ceil(conLaiMs / 1000);
      if (inputMa) inputMa.disabled = true;
      if (btnSubmit) btnSubmit.disabled = true;
      if (loiEl) {
        loiEl.className = "thong-bao";
        loiEl.innerText = "Bạn đã nhập sai mã bảo mật 5 lần. Tài khoản admin bị khóa " + dinhDangGiay(conLaiGiay) + " mới có thể đăng nhập tiếp!";
      }
      return true;
    }

    if (khoaAdminDenLuc > 0) {
      khoaAdminDenLuc = 0;
      soLanSaiMaAdmin = 0;
      if (inputMa) {
        inputMa.disabled = false;
        inputMa.value = "";
      }
      if (btnSubmit) btnSubmit.disabled = false;
      if (loiEl && dangChoMaBaoMatAdmin) {
        loiEl.className = "thong-bao";
        loiEl.innerText = "Đã hết thời gian khóa 5 phút. Vui lòng nhập lại mã bảo mật!";
      }
    }
    dungBoDemKhoaAdmin();
    return false;
  }

  function batDauKhoaAdmin5Phut() {
    khoaAdminDenLuc = Date.now() + KHOA_ADMIN_MS;
    dungBoDemKhoaAdmin();
    capNhatTrangThaiKhoaAdmin();
    boDemKhoaAdmin = setInterval(function() {
      capNhatTrangThaiKhoaAdmin();
    }, 1000);
  }

  function resetXacThucAdmin() {
    dangChoMaBaoMatAdmin = false;
    let dongMa = document.getElementById("dong-ma-bao-mat-admin");
    let inputMa = document.getElementById("ma-bao-mat-admin");
    let btnSubmit = document.getElementById("btn-submit-dang-nhap");
    if (dongMa) dongMa.style.display = "none";
    if (inputMa) {
      inputMa.value = "";
      inputMa.disabled = (khoaAdminDenLuc > Date.now());
    }
    if (btnSubmit) {
      btnSubmit.disabled = (khoaAdminDenLuc > Date.now());
    }
  }

  function dongMenu3Gach() {
    let menu = document.getElementById("danh-sach-menu");
    if (menu) menu.style.display = "none";
  }

  function batTatMenu3Gach() {
    let menu = document.getElementById("danh-sach-menu");
    if (!menu) return;
    menu.style.display = (menu.style.display === "block") ? "none" : "block";
  }

  document.addEventListener("click", function(e) {
    let khuMenu = document.querySelector(".hop-menu-3-gach");
    if (khuMenu && !khuMenu.contains(e.target)) {
      dongMenu3Gach();
    }
  });

  function moHoTro() {
    dongMenu3Gach();
    window.location.href = LINK_HO_TRO;
  }

  function veTrangChu() {
    dongMenu3Gach();
    dongTatCaHop();
    window.scrollTo({ top: 0, behavior: "smooth" });
  }

  function resetTrangThaiSms() {
    maOtpSms = "";
    sdtChoXacNhan = "";
    hetHanSmsLuc = 0;
    if (boDemSms) {
      clearInterval(boDemSms);
      boDemSms = null;
    }
    let btnGui = document.getElementById("btn-gui-sms");
    if (btnGui) {
      btnGui.disabled = false;
      btnGui.innerText = "Gửi mã SMS";
    }
    document.getElementById("dong-nhap-otp").style.display = "none";
    document.getElementById("dong-nut-xac-nhan-sdt").style.display = "none";
    document.getElementById("hop-sms-mo-phong").style.display = "none";
    document.getElementById("hop-sms-mo-phong").innerHTML = "";
    document.getElementById("input-otp").value = "";
    document.getElementById("tb-sdt").innerText = "";
  }

  function resetTrangThaiGmail() {
    maOtpGmail = "";
    gmailChoXacNhan = "";
    hetHanGmailLuc = 0;
    daGuiGmailThat = false;
    if (boDemGmail) {
      clearInterval(boDemGmail);
      boDemGmail = null;
    }
    let btnGui = document.getElementById("btn-gui-gmail");
    if (btnGui) {
      btnGui.disabled = false;
      btnGui.innerText = "Gửi mã Gmail";
    }
    document.getElementById("dong-nhap-otp-gmail").style.display = "none";
    document.getElementById("dong-nut-xac-nhan-gmail").style.display = "none";
    document.getElementById("hop-gmail-mo-phong").style.display = "none";
    document.getElementById("hop-gmail-mo-phong").innerHTML = "";
    document.getElementById("input-otp-gmail").value = "";
    document.getElementById("tb-gmail").innerText = "";
  }

  function dongQuenMatKhau() {
    document.getElementById("hop-quen-mat-khau").style.display = "none";
    document.getElementById("tb-quen-mk").innerText = "";
  }

  function batTatQuenMatKhau() {
    let hop = document.getElementById("hop-quen-mat-khau");
    let dangMo = hop.style.display === "block";
    dongQuenMatKhau();
    if (!dangMo) {
      document.getElementById("qmk-taikhoan").value = document.getElementById("taikhoan").value.trim();
      document.getElementById("qmk-matkhau-moi").value = "";
      document.getElementById("qmk-nhap-lai").value = "";
      hop.style.display = "block";
    }
  }

  function xuLyDatLaiMatKhau() {
    let tk = document.getElementById("qmk-taikhoan").value.trim();
    let mkMoi = document.getElementById("qmk-matkhau-moi").value;
    let nhapLai = document.getElementById("qmk-nhap-lai").value;
    let tbEl = document.getElementById("tb-quen-mk");

    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (tk === ADMIN_TAI_KHOAN) {
      tbEl.innerText = "Tài khoản admin duy nhất không thể đặt lại mật khẩu tại đây!";
      return false;
    }

    if (tk === "" || mkMoi === "" || nhapLai === "") {
      tbEl.innerText = "Vui lòng nhập đầy đủ Tài Khoản và mật khẩu mới!";
      return false;
    }

    let info = layThongTinTk(tk);
    if (!info) {
      tbEl.innerText = "Tài khoản không tồn tại!";
      return false;
    }

    if (mkMoi !== nhapLai) {
      tbEl.innerText = "Mật khẩu mới nhập lại không khớp!";
      return false;
    }

    luuThongTinTk(tk, {
      matKhau: mkMoi,
      sdt: info.sdt,
      gmail: info.gmail,
      maBaoMat: info.maBaoMat
    });

    document.getElementById("taikhoan").value = tk;
    document.getElementById("matkhau").value = "";
    document.getElementById("loi-dang-nhap").className = "thong-bao thong-bao-thanh-cong";
    document.getElementById("loi-dang-nhap").innerText = "Đã đặt lại mật khẩu cho tài khoản: " + tk;

    dongQuenMatKhau();
    return false;
  }

  function veHaiDongLuaChon() {
    dongQuenMatKhau();
    resetXacThucAdmin();
    document.getElementById("loi-dang-nhap").className = "thong-bao";
    document.getElementById("loi-dang-nhap").innerText = "";
    document.getElementById("loi-dang-ky").innerText = "";
    document.getElementById("form-dang-nhap").style.display = "none";
    document.getElementById("form-dang-ky").style.display = "none";
    document.getElementById("hai-dong-lua-chon").style.display = "block";
  }

  function hienFormDangNhap() {
    document.getElementById("hai-dong-lua-chon").style.display = "none";
    document.getElementById("form-dang-ky").style.display = "none";
    document.getElementById("loi-dang-nhap").className = "thong-bao";
    document.getElementById("loi-dang-nhap").innerText = "";
    dongQuenMatKhau();
    resetXacThucAdmin();
    document.getElementById("form-dang-nhap").style.display = "block";
  }

  function hienFormDangKy() {
    document.getElementById("hai-dong-lua-chon").style.display = "none";
    document.getElementById("form-dang-nhap").style.display = "none";
    document.getElementById("loi-dang-ky").innerText = "";
    dongQuenMatKhau();
    resetXacThucAdmin();
    document.getElementById("form-dang-ky").style.display = "block";
  }

  function dongTatCaHop() {
    resetTrangThaiSms();
    resetTrangThaiGmail();
    document.getElementById("hop-thong-tin").style.display = "none";
    document.getElementById("hop-bao-mat").style.display = "none";
    document.getElementById("hop-giam-sat-tai-khoan").style.display = "none";
    document.getElementById("hop-danh-sach-admin").style.display = "none";
    document.getElementById("tb-vao-bm").innerText = "";
    document.getElementById("tb-doi-mk").innerText = "";
    document.getElementById("tb-ma-bm").innerText = "";
    document.getElementById("tb-giam-sat").innerText = "";
  }

  function capNhatGiaoDienThongTinTk() {
    let info = layThongTinTk(taiKhoanHienTai);
    document.getElementById("tt-taikhoan").innerText = taiKhoanHienTai;
    document.getElementById("tt-sdt").innerText = (info && info.sdt) ? info.sdt : "Chưa liên kết";
    document.getElementById("tt-gmail").innerText = (info && info.gmail) ? info.gmail : "Chưa liên kết";
  }

  function hienNoiDungBaoMatDaMoKhoa() {
    let info = layThongTinTk(taiKhoanHienTai);
    let coMa = !!(info && info.maBaoMat);

    document.getElementById("cong-vao-bao-mat").style.display = "none";
    document.getElementById("noi-dung-bao-mat").style.display = "block";
    document.getElementById("bm-hien-tai").innerText = coMa ? info.maBaoMat : "Chưa thiết lập";

    document.getElementById("tieu-de-them-ma-bm").innerText = coMa ? "Đổi mã bảo mật" : "Thêm mã bảo mật";
    document.getElementById("btn-luu-ma-bm").value = coMa ? "Cập nhật mã bảo mật" : "Lưu mã bảo mật";
    document.getElementById("dong-ma-bm-cu").style.display = coMa ? "table-row" : "none";

    document.getElementById("mk-cu").value = "";
    document.getElementById("mk-moi").value = "";
    document.getElementById("mk-moi-lai").value = "";
    document.getElementById("input-ma-bao-mat-cu").value = "";
    document.getElementById("input-ma-bao-mat-moi").value = "";
    document.getElementById("input-ma-bao-mat-lai").value = "";
  }

  function xuLyMoKhoaBaoMat() {
    let info = layThongTinTk(taiKhoanHienTai);
    let maNhap = document.getElementById("input-ma-vao-bao-mat").value.trim();
    let tbEl = document.getElementById("tb-vao-bm");

    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (!info || !info.maBaoMat) {
      hienNoiDungBaoMatDaMoKhoa();
      return false;
    }

    if (maNhap === "") {
      tbEl.innerText = "Vui lòng nhập mã bảo mật!";
      return false;
    }

    if (maNhap !== info.maBaoMat) {
      tbEl.innerText = "Mã bảo mật không đúng!";
      return false;
    }

    hienNoiDungBaoMatDaMoKhoa();
    return false;
  }

  function chonTaiKhoanGiamSat(tk) {
    document.getElementById("gs-taikhoan").value = tk;
    document.getElementById("gs-matkhau-moi").value = "";
    document.getElementById("gs-mabm-moi").value = "";
    document.getElementById("tb-giam-sat").className = "thong-bao";
    document.getElementById("tb-giam-sat").innerText = "";
  }

  function renderBangGiamSatTaiKhoan() {
    let tbody = document.getElementById("tbody-giam-sat-tk");
    if (!tbody) return;
    tbody.innerHTML = "";

    let ds = layDanhSachTaiKhoan();
    let danhSachTk = Object.keys(ds).filter(function(tk) {
      return tk !== ADMIN_TAI_KHOAN;
    });

    if (danhSachTk.length === 0) {
      let tr = document.createElement("tr");
      tr.innerHTML = '<td colspan="6" style="text-align:center; color:#94a3b8;">Chưa có tài khoản người dùng nào.</td>';
      tbody.appendChild(tr);
      return;
    }

    danhSachTk.forEach(function(tk) {
      let info = layThongTinTk(tk);
      let tr = document.createElement("tr");

      let tdTk = document.createElement("td");
      tdTk.innerText = tk;

      let tdMk = document.createElement("td");
      tdMk.innerText = info ? info.matKhau : "";

      let tdBm = document.createElement("td");
      tdBm.innerText = (info && info.maBaoMat) ? info.maBaoMat : "Chưa có";

      let tdSdt = document.createElement("td");
      tdSdt.innerText = (info && info.sdt) ? info.sdt : "Chưa liên kết";

      let tdGmail = document.createElement("td");
      tdGmail.innerText = (info && info.gmail) ? info.gmail : "Chưa liên kết";

      let tdThaoTac = document.createElement("td");
      let btnChon = document.createElement("button");
      btnChon.type = "button";
      btnChon.className = "nut-chon-tk";
      btnChon.innerText = "Chọn sửa";
      btnChon.onclick = function() {
        chonTaiKhoanGiamSat(tk);
      };
      tdThaoTac.appendChild(btnChon);

      tr.appendChild(tdTk);
      tr.appendChild(tdMk);
      tr.appendChild(tdBm);
      tr.appendChild(tdSdt);
      tr.appendChild(tdGmail);
      tr.appendChild(tdThaoTac);
      tbody.appendChild(tr);
    });
  }

  function xuLyAdminCapNhatNguoiDung() {
    let tbEl = document.getElementById("tb-giam-sat");
    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (taiKhoanHienTai !== ADMIN_TAI_KHOAN) {
      tbEl.innerText = "Chỉ tài khoản ADMIN mới có quyền này!";
      return false;
    }

    let tk = document.getElementById("gs-taikhoan").value.trim();
    let mkMoi = document.getElementById("gs-matkhau-moi").value;
    let maBmMoi = document.getElementById("gs-mabm-moi").value.trim();

    if (tk === "") {
      tbEl.innerText = "Vui lòng nhập tên tài khoản người dùng!";
      return false;
    }

    if (tk === ADMIN_TAI_KHOAN) {
      tbEl.innerText = "Không thể sửa tài khoản admin tại đây!";
      return false;
    }

    let info = layThongTinTk(tk);
    if (!info) {
      tbEl.innerText = "Không tìm thấy tài khoản người dùng: " + tk;
      return false;
    }

    if (mkMoi === "" && maBmMoi === "") {
      tbEl.innerText = "Vui lòng nhập mật khẩu mới hoặc mã bảo mật mới để cập nhật!";
      return false;
    }

    luuThongTinTk(tk, {
      matKhau: (mkMoi !== "") ? mkMoi : info.matKhau,
      sdt: info.sdt,
      gmail: info.gmail,
      maBaoMat: (maBmMoi !== "") ? maBmMoi : info.maBaoMat
    });

    renderBangGiamSatTaiKhoan();
    document.getElementById("gs-matkhau-moi").value = "";
    document.getElementById("gs-mabm-moi").value = "";
    tbEl.className = "thong-bao thong-bao-thanh-cong";
    tbEl.innerText = "Đã cập nhật thông tin cho tài khoản: " + tk;
    return false;
  }

  function chonChucNangMenu(loai) {
    dongMenu3Gach();
    dongTatCaHop();

    if (loai === "thong-tin") {
      capNhatGiaoDienThongTinTk();
      let info = layThongTinTk(taiKhoanHienTai);
      document.getElementById("input-sdt").value = (info && info.sdt) ? info.sdt : "";
      document.getElementById("input-gmail").value = (info && info.gmail) ? info.gmail : "";
      document.getElementById("hop-thong-tin").style.display = "block";
    } else if (loai === "bao-mat") {
      let info = layThongTinTk(taiKhoanHienTai);
      document.getElementById("hop-bao-mat").style.display = "block";

      if (info && info.maBaoMat) {
        document.getElementById("noi-dung-bao-mat").style.display = "none";
        document.getElementById("cong-vao-bao-mat").style.display = "block";
        document.getElementById("input-ma-vao-bao-mat").value = "";
        document.getElementById("tb-vao-bm").className = "thong-bao";
        document.getElementById("tb-vao-bm").innerText = "";
        document.getElementById("input-ma-vao-bao-mat").focus();
      } else {
        hienNoiDungBaoMatDaMoKhoa();
      }
    } else if (loai === "giam-sat-tai-khoan") {
      if (taiKhoanHienTai !== ADMIN_TAI_KHOAN) return;
      document.getElementById("gs-taikhoan").value = "";
      document.getElementById("gs-matkhau-moi").value = "";
      document.getElementById("gs-mabm-moi").value = "";
      renderBangGiamSatTaiKhoan();
      document.getElementById("hop-giam-sat-tai-khoan").style.display = "block";
    } else if (loai === "danh-sach-admin") {
      document.getElementById("hop-danh-sach-admin").style.display = "block";
    }
  }

  function guiMaSms() {
    let sdt = document.getElementById("input-sdt").value.trim();
    let tbEl = document.getElementById("tb-sdt");
    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    let sdtChuan = sdt.replace(/\s+/g, "");
    if (!/^0\d{8,10}$/.test(sdtChuan)) {
      tbEl.innerText = "Vui lòng nhập số điện thoại hợp lệ (bắt đầu bằng 0, 9-11 số)!";
      return;
    }

    if (boDemSms) {
      clearInterval(boDemSms);
      boDemSms = null;
    }

    sdtChoXacNhan = sdtChuan;
    maOtpSms = String(Math.floor(100000 + Math.random() * 900000));
    hetHanSmsLuc = Date.now() + 60000;

    document.getElementById("dong-nhap-otp").style.display = "table-row";
    document.getElementById("dong-nut-xac-nhan-sdt").style.display = "table-row";
    document.getElementById("input-otp").value = "";
    document.getElementById("input-otp").focus();

    let btnGui = document.getElementById("btn-gui-sms");
    let hopSms = document.getElementById("hop-sms-mo-phong");
    hopSms.style.display = "block";

    function capNhatDemNguocSms() {
      let conLai = Math.max(0, Math.ceil((hetHanSmsLuc - Date.now()) / 1000));
      hopSms.innerHTML =
        "📩 <b>SMS tới " + sdtChoXacNhan + ":</b> Mã xác nhận của bạn là " +
        "<span class='ma-otp-noi-bat'>" + maOtpSms + "</span> (còn " + conLai + "s).";

      if (conLai <= 0) {
        clearInterval(boDemSms);
        boDemSms = null;
        maOtpSms = "";
        btnGui.disabled = false;
        btnGui.innerText = "Gửi lại SMS";
        hopSms.innerHTML = "⚠️ Mã SMS đã hết hạn. Vui lòng bấm <b>Gửi lại SMS</b>.";
      } else {
        btnGui.disabled = true;
        btnGui.innerText = "Gửi lại (" + conLai + "s)";
      }
    }

    capNhatDemNguocSms();
    boDemSms = setInterval(capNhatDemNguocSms, 1000);
  }

  function xuLyXacNhanSdt() {
    let sdtNhap = document.getElementById("input-sdt").value.trim().replace(/\s+/g, "");
    let otpNhap = document.getElementById("input-otp").value.trim();
    let tbEl = document.getElementById("tb-sdt");
    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (!maOtpSms || Date.now() > hetHanSmsLuc) {
      tbEl.innerText = "Mã SMS chưa được gửi hoặc đã hết hạn!";
      return false;
    }

    if (sdtNhap !== sdtChoXacNhan) {
      tbEl.innerText = "Số điện thoại đã bị thay đổi, hãy bấm Gửi mã SMS lại!";
      return false;
    }

    if (otpNhap !== maOtpSms) {
      tbEl.innerText = "Mã xác nhận SMS không đúng!";
      return false;
    }

    let info = layThongTinTk(taiKhoanHienTai);
    if (!info) return false;

    luuThongTinTk(taiKhoanHienTai, {
      matKhau: info.matKhau,
      sdt: sdtChoXacNhan,
      gmail: info.gmail,
      maBaoMat: info.maBaoMat
    });
    capNhatGiaoDienThongTinTk();

    resetTrangThaiSms();
    tbEl.className = "thong-bao thong-bao-thanh-cong";
    tbEl.innerText = "Xác nhận thành công! Đã liên kết SĐT: " + sdtChoXacNhan;
    return false;
  }

  async function guiMaGmailThatQuaEmailJs(gmail, maOtp) {
    if (!EMAILJS_PUBLIC_KEY || !EMAILJS_SERVICE_ID || !EMAILJS_TEMPLATE_ID) {
      return false;
    }
    const res = await fetch("https://api.emailjs.com/api/v1.0/email/send", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        lib_version: "4.4.1",
        user_id: EMAILJS_PUBLIC_KEY,
        service_id: EMAILJS_SERVICE_ID,
        template_id: EMAILJS_TEMPLATE_ID,
        template_params: {
          to_email: gmail,
          otp_code: maOtp,
          account_name: taiKhoanHienTai
        }
      })
    });
    if (!res.ok) {
      throw new Error("Gửi email thất bại");
    }
    return true;
  }

  async function guiMaGmail() {
    let gmail = document.getElementById("input-gmail").value.trim().toLowerCase();
    let tbEl = document.getElementById("tb-gmail");
    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (!/^[a-z0-9._%+-]+@gmail\.com$/.test(gmail)) {
      tbEl.innerText = "Vui lòng nhập địa chỉ Gmail hợp lệ (đuôi @gmail.com)!";
      return;
    }

    let btnGui = document.getElementById("btn-gui-gmail");
    btnGui.disabled = true;
    btnGui.innerText = "Đang gửi...";

    let maMoi = String(Math.floor(100000 + Math.random() * 900000));
    let daGuiThat = false;

    try {
      daGuiThat = await guiMaGmailThatQuaEmailJs(gmail, maMoi);
    } catch (err) {
      btnGui.disabled = false;
      btnGui.innerText = "Gửi mã Gmail";
      tbEl.innerText = "Không gửi được mã tới Gmail. Vui lòng kiểm tra cấu hình EmailJS!";
      return;
    }

    if (boDemGmail) {
      clearInterval(boDemGmail);
      boDemGmail = null;
    }

    gmailChoXacNhan = gmail;
    maOtpGmail = maMoi;
    daGuiGmailThat = daGuiThat;
    hetHanGmailLuc = Date.now() + 60000;

    document.getElementById("dong-nhap-otp-gmail").style.display = "table-row";
    document.getElementById("dong-nut-xac-nhan-gmail").style.display = "table-row";
    document.getElementById("input-otp-gmail").value = "";
    document.getElementById("input-otp-gmail").focus();

    let hopGmail = document.getElementById("hop-gmail-mo-phong");
    hopGmail.style.display = "block";

    function capNhatDemNguocGmail() {
      let conLai = Math.max(0, Math.ceil((hetHanGmailLuc - Date.now()) / 1000));
      if (daGuiGmailThat) {
        hopGmail.innerHTML =
          "✉️ <b>Đã gửi mã xác nhận tới Gmail " + gmailChoXacNhan + "</b> (hiệu lực còn " + conLai + "s). Kiểm tra hộp thư hoặc Spam.";
      } else {
        hopGmail.innerHTML =
          "✉️ <b>Gmail tới " + gmailChoXacNhan + ":</b> Mã xác nhận của bạn là " +
          "<span class='ma-otp-noi-bat'>" + maOtpGmail + "</span> (còn " + conLai + "s).";
      }

      if (conLai <= 0) {
        clearInterval(boDemGmail);
        boDemGmail = null;
        maOtpGmail = "";
        btnGui.disabled = false;
        btnGui.innerText = "Gửi lại Gmail";
        hopGmail.innerHTML = "⚠️ Mã xác nhận Gmail đã hết hạn. Vui lòng bấm <b>Gửi lại Gmail</b>.";
      } else {
        btnGui.disabled = true;
        btnGui.innerText = "Gửi lại (" + conLai + "s)";
      }
    }

    capNhatDemNguocGmail();
    boDemGmail = setInterval(capNhatDemNguocGmail, 1000);
  }

  function xuLyXacNhanGmail() {
    let gmailNhap = document.getElementById("input-gmail").value.trim().toLowerCase();
    let otpNhap = document.getElementById("input-otp-gmail").value.trim();
    let tbEl = document.getElementById("tb-gmail");
    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (!maOtpGmail || Date.now() > hetHanGmailLuc) {
      tbEl.innerText = "Mã Gmail chưa được gửi hoặc đã hết hạn!";
      return false;
    }

    if (gmailNhap !== gmailChoXacNhan) {
      tbEl.innerText = "Địa chỉ Gmail đã bị thay đổi, hãy bấm Gửi mã Gmail lại!";
      return false;
    }

    if (otpNhap !== maOtpGmail) {
      tbEl.innerText = "Mã xác nhận Gmail không đúng!";
      return false;
    }

    let info = layThongTinTk(taiKhoanHienTai);
    if (!info) return false;

    luuThongTinTk(taiKhoanHienTai, {
      matKhau: info.matKhau,
      sdt: info.sdt,
      gmail: gmailChoXacNhan,
      maBaoMat: info.maBaoMat
    });
    capNhatGiaoDienThongTinTk();

    resetTrangThaiGmail();
    tbEl.className = "thong-bao thong-bao-thanh-cong";
    tbEl.innerText = "Xác nhận thành công! Đã liên kết Gmail: " + gmailChoXacNhan;
    return false;
  }

  function xuLyDoiMatKhau() {
    let mkCu = document.getElementById("mk-cu").value;
    let mkMoi = document.getElementById("mk-moi").value;
    let mkMoiLai = document.getElementById("mk-moi-lai").value;
    let tbEl = document.getElementById("tb-doi-mk");

    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (mkCu === "" || mkMoi === "" || mkMoiLai === "") {
      tbEl.innerText = "Vui lòng nhập đầy đủ các ô mật khẩu!";
      return false;
    }

    let info = layThongTinTk(taiKhoanHienTai);
    if (!info || info.matKhau !== mkCu) {
      tbEl.innerText = "Mật khẩu cũ không đúng!";
      return false;
    }

    if (mkMoi !== mkMoiLai) {
      tbEl.innerText = "Mật khẩu mới nhập lại không khớp!";
      return false;
    }

    luuThongTinTk(taiKhoanHienTai, {
      matKhau: mkMoi,
      sdt: info.sdt,
      gmail: info.gmail,
      maBaoMat: info.maBaoMat
    });

    document.getElementById("mk-cu").value = "";
    document.getElementById("mk-moi").value = "";
    document.getElementById("mk-moi-lai").value = "";

    tbEl.className = "thong-bao thong-bao-thanh-cong";
    tbEl.innerText = "Đổi mật khẩu thành công!";
    return false;
  }

  function xuLyThemMaBaoMat() {
    let info = layThongTinTk(taiKhoanHienTai);
    if (!info) return false;

    let coMa = !!info.maBaoMat;
    let maCu = document.getElementById("input-ma-bao-mat-cu").value.trim();
    let maMoi = document.getElementById("input-ma-bao-mat-moi").value.trim();
    let maLai = document.getElementById("input-ma-bao-mat-lai").value.trim();
    let tbEl = document.getElementById("tb-ma-bm");

    tbEl.className = "thong-bao";
    tbEl.innerText = "";

    if (coMa) {
      if (maCu === "") {
        tbEl.innerText = "Vui lòng nhập mã bảo mật cũ!";
        return false;
      }
      if (maCu !== info.maBaoMat) {
        tbEl.innerText = "Mã bảo mật cũ không đúng!";
        return false;
      }
    }

    if (maMoi === "" || maLai === "") {
      tbEl.innerText = "Vui lòng nhập đầy đủ mã bảo mật mới và xác nhận mã mới!";
      return false;
    }

    if (maMoi !== maLai) {
      tbEl.innerText = "Xác nhận mã bảo mật mới không khớp!";
      return false;
    }

    luuThongTinTk(taiKhoanHienTai, {
      matKhau: info.matKhau,
      sdt: info.sdt,
      gmail: info.gmail,
      maBaoMat: maMoi
    });

    hienNoiDungBaoMatDaMoKhoa();
    tbEl.className = "thong-bao thong-bao-thanh-cong";
    tbEl.innerText = coMa ? "Đã đổi mã bảo mật thành công!" : "Đã thêm mã bảo mật thành công!";
    return false;
  }

  function dangXuat() {
    dongMenu3Gach();
    taiKhoanHienTai = "";
    resetKhungNhacTrangChu(false);
    document.getElementById("muc-giam-sat-tk").style.display = "none";
    capNhatTieuDeTheoTaiKhoan("");
    dongTatCaHop();
    dongQuenMatKhau();
    resetXacThucAdmin();
    document.getElementById("thanh-tai-khoan").style.display = "none";
    document.getElementById("loi-chao-dang-nhap").style.display = "none";
    document.getElementById("loi-chao-dang-nhap").innerText = "";
    document.getElementById("matkhau").value = "";
    document.getElementById("loi-dang-nhap").className = "thong-bao";
    document.getElementById("loi-dang-nhap").innerText = "";
    document.getElementById("khu-vuc-xac-thuc").style.display = "block";
    veHaiDongLuaChon();
  }

  function hoanTatDangNhap(tk) {
    taiKhoanHienTai = tk;
    soLanSaiMaAdmin = 0;
    khoaAdminDenLuc = 0;
    dungBoDemKhoaAdmin();
    resetXacThucAdmin();
    capNhatTieuDeTheoTaiKhoan(tk);
    dongMenu3Gach();
    dongTatCaHop();
    dongQuenMatKhau();
    resetKhungNhacTrangChu(true);

    document.getElementById("muc-giam-sat-tk").style.display = (tk === ADMIN_TAI_KHOAN) ? "block" : "none";
    document.getElementById("khu-vuc-xac-thuc").style.display = "none";
    document.getElementById("thanh-tai-khoan").style.display = "flex";
    document.getElementById("ten-tk-goc").innerText = (tk === ADMIN_TAI_KHOAN) ? "ADMIN: " + tk : "TK: " + tk;

    let chaoEl = document.getElementById("loi-chao-dang-nhap");
    chaoEl.style.display = "block";
    chaoEl.innerText = (tk === ADMIN_TAI_KHOAN)
      ? "Đã đăng nhập tài khoản ADMIN: " + tk
      : "Đã đăng nhập tài khoản: " + tk;
  }

  function xuLyDangNhap() {
    let tk = document.getElementById("taikhoan").value.trim();
    let mk = document.getElementById("matkhau").value;
    let loiEl = document.getElementById("loi-dang-nhap");

    loiEl.className = "thong-bao";
    loiEl.innerText = "";

    if (tk === "" || mk === "") {
      loiEl.innerText = "Vui lòng nhập đầy đủ Tài Khoản và Mật Khẩu!";
      return false;
    }

    let info = layThongTinTk(tk);

    if (!info || info.matKhau !== mk) {
      resetXacThucAdmin();
      loiEl.innerText = "Sai mật khẩu!";
      return false;
    }

    if (tk === ADMIN_TAI_KHOAN) {
      if (capNhatTrangThaiKhoaAdmin()) {
        return false;
      }

      if (!dangChoMaBaoMatAdmin) {
        dangChoMaBaoMatAdmin = true;
        document.getElementById("dong-ma-bao-mat-admin").style.display = "table-row";
        let inputMa = document.getElementById("ma-bao-mat-admin");
        inputMa.value = "";
        inputMa.focus();
        loiEl.className = "thong-bao thong-bao-thanh-cong";
        loiEl.innerText = "Vui lòng nhập mã bảo mật để hoàn tất đăng nhập admin!";
        return false;
      }

      let maCanKiemTra = (info && info.maBaoMat) ? info.maBaoMat : ADMIN_MA_BAO_MAT;
      let maNhap = document.getElementById("ma-bao-mat-admin").value.trim();
      if (maNhap !== maCanKiemTra) {
        soLanSaiMaAdmin += 1;
        document.getElementById("ma-bao-mat-admin").value = "";
        if (soLanSaiMaAdmin >= MAX_SAI_MA_ADMIN) {
          batDauKhoaAdmin5Phut();
        } else {
          let conLaiLuot = MAX_SAI_MA_ADMIN - soLanSaiMaAdmin;
          loiEl.className = "thong-bao";
          loiEl.innerText = "Mã bảo mật không đúng! Bạn đã sai " + soLanSaiMaAdmin + "/" + MAX_SAI_MA_ADMIN + " lần (còn " + conLaiLuot + " lần trước khi khóa 5 phút).";
        }
        return false;
      }
    }

    hoanTatDangNhap(tk);
    return false;
  }

  function xuLyDangKy() {
    let tk = document.getElementById("dk-taikhoan").value.trim();
    let mk = document.getElementById("dk-matkhau").value;
    let nhapLaiMk = document.getElementById("dk-nhaplaimk").value;
    let loiEl = document.getElementById("loi-dang-ky");

    loiEl.innerText = "";

    if (tk === ADMIN_TAI_KHOAN) {
      loiEl.innerText = "Tài khoản admin duy nhất đã được cố định, không thể đăng ký thêm!";
      return false;
    }

    if (tk === "" || mk === "") {
      loiEl.innerText = "Vui lòng nhập đầy đủ Tài Khoản và Mật Khẩu!";
      return false;
    }

    if (mk !== nhapLaiMk) {
      loiEl.innerText = "Mật khẩu nhập lại không khớp!";
      return false;
    }

    let infoCu = layThongTinTk(tk);
    luuThongTinTk(tk, {
      matKhau: mk,
      sdt: infoCu ? infoCu.sdt : "",
      gmail: infoCu ? infoCu.gmail : "",
      maBaoMat: infoCu ? infoCu.maBaoMat : ""
    });

    alert("Đăng ký thành công! Chuyển về trang đăng nhập.");

    document.getElementById("taikhoan").value = tk;
    document.getElementById("matkhau").value = "";

    document.getElementById("dk-taikhoan").value = "";
    document.getElementById("dk-matkhau").value = "";
    document.getElementById("dk-nhaplaimk").value = "";

    hienFormDangNhap();
    return false;
  }

  const soLuong = 35;
  for (let i = 0; i < soLuong; i++) {
    let hat = document.createElement("div");
    hat.className = "snow";
    hat.innerHTML = "❄️";
    hat.style.left = Math.random() * 100 + "vw";
    hat.style.fontSize = (Math.random() * 14 + 12) + "px";
    hat.style.animationDuration = (Math.random() * 3 + 2.5) + "s";
    hat.style.animationDelay = (Math.random() * 4) + "s";
    document.body.appendChild(hat);
  }
</script>

</body>
</html>
