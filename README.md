## Aplikasi Pembayaran Listrik Pasca-Bayar Menggunakan PHP

## Persyaratan

- **PHP** v8.1+
- **MYSQL** v15.1
- **Web Server** Apache/Nginx


## Teknologi Yang Dipakai

1. **Javascript**
2. **PHP** 
3. **MySQL**
5. **Bootstrap** Template



## Instalasi


#### 1. Download atau clone repository dari GitHub dan pindahkan ke folder root web server anda:
```bash
git clone https://github.com/nama_pengguna/nama_repositori.git
```
#### 2. Buatlah sebuah database MySQL pada server. Berikan nama yang sesuai dengan kebutuhan aplikasi.
#### 3. Import file database listrik-pascabayar.sql yang terletak di folder ./db.
#### 4. Konfigurasikan koneksi database pada file act/net.php
```php
$db['default'] = array(
    'hostname' => 'nama_host', // defaultnya 'localhost'
    'username' => 'nama_pengguna',
    'password' => 'kata_sandi',
    'database' => 'nama_database',
    'dbdriver' => 'mysqli',
    'dbprefix' => '',
    ...
);
```
> Sesuaikan nilai nama_host, nama_pengguna, kata_sandi, dan nama_database dengan nilai yang sesuai untuk menghubungkan ke database yang telah dibuat pada langkah sebelumnya.

#### 5. Buka aplikasi melalui browser dengan URL yang sesuai.
#### 6. Aplikasi siap digunakan.

<br>

## Contoh Login Untuk Admin dan Pelanggan

```
# Admin
ID : admin
pw : admin

# Pelanggan
username : wahyu
pw : wahyu
username: fery
pw: fery
```

<br>
