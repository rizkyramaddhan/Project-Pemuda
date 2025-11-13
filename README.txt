============================================================
                    PROJECT MANAGEMENT DOCUMENT
                       PROJECT MOD PEMUDA
============================================================

Tanggal Pembuatan: 13 November 2025, 14:57
Versi Dokumen: 1.0 (Revisi Tanpa Perencanaan)
Disusun oleh: Rizky Ramadhan (Project Manager)

------------------------------------------------------------
I. RINGKASAN PROYEK
------------------------------------------------------------
Nama Proyek     : Mod Pemuda
Game Dasar      : Project Zomboid (Build 41 → siap migrasi ke Build 42)
Tema            : "10 Tahun Kemudian" — dunia pasca kehancuran global,
                  menggabungkan elemen bertahan hidup khas Project Zomboid
                  dengan nuansa The Last of Us.
Jenis Mod       : Konten Tambahan (Weapons, Item, Crafting, Social Interaction, Event System, Premium Customization)
Target Server   : Server Project Pemuda (Campuran - PvE dan PvP)
Tujuan Utama    :
- Menambah kedalaman gameplay tanpa mengorbankan performa.
- Menghadirkan konten baru yang realistis, imersif, dan stabil.
- Menjadi fondasi sistem modding modular di server Project Pemuda.

------------------------------------------------------------
II. STRUKTUR TIM & PERAN
------------------------------------------------------------

1. Project Manager — Rizky Ramadhan
   - Menentukan visi dan arah pengembangan proyek.
   - Mengatur komunikasi antar divisi dan mengoordinasikan dokumentasi.
   - Menjaga keselarasan antara performa, fungsionalitas, dan stabilitas mod.

2. Lead Mod Developer - Rizky Ramadhan
   - Mengatur struktur file mod dan dependensinya.
   - Menyusun sistem inti (item, crafting, event, UI) secara modular.
   - Mengoptimalkan kode agar ringan dan scalable.
   - Menangani build stabil dan persiapan migrasi Build 42.

3. Event & System Designer - Rizky Ramadhan
   - Mendesain sistem event berbasis radio (Supply Drop).
   - Mengembangkan mekanisme interaksi sosial, prestige, dan ranking.
   - Menyeimbangkan gameplay tanpa membebani server.

4. 3D/2D Artist - Rizky Ramadhan
   - Membuat ikon UI, model senjata, dan elemen visual.
   - Mengoptimalkan ukuran file untuk kompatibilitas Build 41–42.
   - Menyusun atlas tekstur untuk efisiensi render.

5. Tester & QA - Rizky Ramadhan
   - Menguji setiap build internal.
   - Mendeteksi bug, crash, dan konflik mod lain.
   - Melakukan benchmark performa di server publik dan lokal.

6. Server Admin & Integrator - Rizky Ramadhan
   - Mengelola server pengujian dan publik “Project Pemuda”.
   - Menyinkronkan antara mod client-side dan server-side.
   - Menjamin keamanan dan stabilitas integrasi mod.

------------------------------------------------------------
III. STRUKTUR TEKNIS & KOMPONEN MOD
------------------------------------------------------------
Catatan:  
Folder telah disiapkan sesuai struktur lengkap, namun **semua file Lua masih berupa placeholder**.  
Pengisian skrip akan dilakukan setelah tahap debugging & testing internal dimulai.

Struktur Folder Awal:
ModPemuda/
│
├── mod.info
├── poster.png
├── changelog.txt
├── README.txt
│
├── backup/                            → Menyimpan versi lama setiap patch
│   ├── v1.0/
│   ├── v1.1/
│   └── ...
│
├── docs/                              → Dokumentasi internal & teknis
│   ├── SYSTEM_OVERVIEW.txt
│   ├── EVENT_DESIGN.txt
│   ├── SOCIAL_SYSTEM.txt
│   ├── CRAFTING_SYSTEM.txt
│   └── DEV_NOTES.txt
│
├── media/
│   │
│   ├── lua/                           → Struktur skrip sudah disiapkan, file kosong (belum diisi)
│   │   ├── client/
│   │   │   ├── UI/
│   │   │   ├── Events/
│   │   │   ├── Systems/
│   │   │   └── init.lua (placeholder)
│   │   │
│   │   ├── server/
│   │   │   ├── Events/
│   │   │   ├── Systems/
│   │   │   └── init.lua (placeholder)
│   │   │
│   │   ├── shared/
│   │   │   ├── Constants.lua (placeholder)
│   │   │   └── init.lua (placeholder)
│   │   │
│   │   └── Music/
│   │       └── init.lua (placeholder)
│   │
│   ├── scripts/
│   │   ├── items/
│   │   ├── recipes/
│   │   ├── distributions/
│   │   ├── professions/
│   │   └── vehicles/
│   │
│   ├── textures/
│   │   ├── items/
│   │   ├── ui/
│   │   └── effects/
│   │
│   ├── models/
│   ├── sounds/
│   └── ui/
│       ├── style.css
│       └── font/
│
└── tools/
    ├── batch_builder.bat
    ├── compress_textures.py
    ├── verify_integrity.lua
    └── readme_tools.txt

------------------------------------------------------------
IV. MASALAH YANG MUNGKIN MUNCUL & STRATEGI ANTISIPASI
------------------------------------------------------------

1. Build 42 Compatibility
   - Gunakan struktur modular dengan dependensi minimal.
   - Namespace unik “Pemuda_” untuk mempermudah porting.

2. Mod Conflict
   - Hindari file vanilla langsung; gunakan sistem inheritance.
   - Lakukan uji rutin dengan mod populer lain.

3. Server Load
   - Hindari loop real-time berat di Lua.
   - Gunakan event pooling dan trigger bersyarat.

4. Asset Size & RAM Usage
   - Gunakan format DDS dan atlas tekstur.
   - Lakukan kompresi resolusi adaptif.

5. Event Desync
   - Gunakan timestamp server-side untuk event global.
   - Sinkronisasi waktu client-server otomatis.

6. Perbedaan Build Multiplayer
   - Pisahkan logika client & server dalam folder berbeda.
   - Uji mod di LAN dan server publik secara terpisah.

------------------------------------------------------------
V. CATATAN KHUSUS
------------------------------------------------------------
- Semua file Lua dan Script masih kosong (struktur siap, konten menyusul).
- Mod Pemuda tetap modular, mendukung pengembangan paralel antar sistem.
- Semua file baru wajib memiliki dokumentasi internal (komentar penjelasan).
- Setiap update besar disertai changelog & tag versi GitHub (backup otomatis).
- Fokus utama pengembangan: performa, stabilitas, dan kemudahan ekspansi.

============================================================
DOKUMEN INI MERUPAKAN DASAR STRUKTUR PROYEK MOD PEMUDA.
SETIAP PERUBAHAN STRUKTUR ATAU TUJUAN HARUS
MELALUI PERSETUJUAN PROJECT MANAGER.
============================================================
