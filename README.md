# Landing page ebook RHLC

Halaman:
- https://ebook.ronalhutagalung.id/beranibicara/ (Berani Bicara, Berani Bertumbuh)
- https://ebook.ronalhutagalung.id/tanyabos/ (Kalau Semua Harus Tanya Bos)
- https://ebook.ronalhutagalung.id/assesment/ (Assesment Geomorfologi untuk mahasiswa; soal, kunci, dan nilai ada di Google Apps Script terpisah, jangan ditaruh di repo ini)

Semua halaman memakai satu server Google Apps Script "Server Ebook RHLC". Tiap ebook mengirim kode `ebook` (mis. `tanyabos`), dan server menyimpannya ke spreadsheet ebook itu di folder Drive "Database Ebook RHLC".

File halaman ada di `site/`. VPS mengambil perubahan dari repo ini otomatis tiap 10 menit.
