# TWRP untuk ADVAN TAB VX LITE (1013) — build via GitHub Actions

Device tree ini dibuat untuk firmware:

```
ADVAN/TAB_VX_LITE/ADVAN_TAB_VX_LITE:13/TP1A.220624.014/82490:user/release-keys
```

Status:
- SoC Unisoc T618 (`ums512_1h10`), kernel stock 5.4.210 diekstrak dari `boot_a` → `prebuilt/kernel`
- DTB di `prebuilt/dtb.img` **identik (MD5)** dengan DTB di `vendor_boot_a` perangkat
- Target: `twrp_ADVAN_TAB_VX_LITE-eng`, manifest `twrp-12.1`, hasil `boot.img` (recovery-as-boot)

## Cara pakai

1. Buat repository **kosong** di github.com (misalnya `twrp-advan-tab-vx-lite`). Jangan centang "Initialize with README".
2. Ekstrak paket ini, lalu dari dalam folder hasil ekstrak:

   ```bash
   git init -b main
   git add .
   git commit -m "TWRP device tree for ADVAN TAB VX LITE (1013)"
   git remote add origin https://github.com/<USER>/<REPO>.git
   git push -u origin main
   ```

3. Buka repository → tab **Actions** → pilih **Build TWRP - ADVAN TAB VX LITE (1013)** → **Run workflow**.
4. Setelah selesai, unduh `boot.img` dari **Artifacts** atau dari halaman **Releases**.

> Perhatian: `prebuilt/kernel` berukuran ~37 MB. Ini masih di bawah batas file GitHub (100 MB), jadi tidak perlu Git LFS.

## Setelah image jadi (urutan aman)

1. Pasang platform-tools agar ada `fastboot`.
2. Matikan verifikasi AVB (bootloader sudah unlock):
   ```
   fastboot flash vbmeta_a vbmeta.img   # vbmeta hasil build sudah flags 3
   fastboot flash vbmeta_b vbmeta.img
   ```
   Atau patch vbmeta stock:
   ```
   fastboot flash vbmeta_a --disable-verity --disable-verification vbmeta_stock.img
   ```
3. **Test tanpa menimpa partisi:**
   ```
   fastboot boot boot.img
   ```
4. Jika TWRP masuk, touch berfungsi, dan partisi terbaca, baru flash permanen:
   ```
   fastboot flash boot_a boot.img
   fastboot flash boot_b boot.img
   ```
5. Root Magisk bisa dipasang kembali lewat TWRP setelahnya.

## Catatan

- Perangkat tidak punya partisi `recovery`; TWRP berjalan sebagai `boot` (recovery-as-boot).
- `boot` stock saat ini sudah di-patch Magisk, jadi flashing TWRP ke `boot` akan mengganti ramdisk Magisk. Simpan backup `boot_a.img` / `boot_b.img` sebelum flash.
- `/data` memakai FBE + metadata encryption + f2fs. Flag dekripsi FBE sudah aktif; dekripsi metadata sengaja belum aktif sampai diuji di Unisoc keymaster.
- Jika build gagal, kirim log langkah **Build TWRP boot image** untuk diperbaiki.
