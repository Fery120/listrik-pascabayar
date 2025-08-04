<?php 
include "nav.php";
if(!isset($_GET['id'])) {
    header("Location: tagihan.php");
    exit();
}

$idtag = $_GET['id'];
$tarif = $_SESSION['user']['tarif'];
$uid = $_SESSION['user']['id'];
$biayaAdmin = 2000;

// Ambil data tarif
$data2 = $conn->query("SELECT * FROM `tarif` WHERE `id_tarif`='$tarif'");
$t = $data2->fetch_assoc();
$tarifperkwh = $t['tarifperkwh'];

// Ambil data tagihan
$data = $conn->query("SELECT * FROM `tagihan` WHERE `id_tagihan`='$idtag'");
$r = $data->fetch_assoc();
$meter = $r['meter'];

// Hitung total
$jum = $meter * $tarifperkwh;
$total = $jum + $biayaAdmin;

// Ambil data pelanggan
$pelanggan = $conn->query("SELECT * FROM pelanggan WHERE id_pelanggan='$uid'");
$p = $pelanggan->fetch_assoc();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Invoice Pembayaran Listrik</title>
    <style>
        .invoice-box {
            max-width: 800px;
            margin: auto;
            padding: 30px;
            border: 1px solid #eee;
            box-shadow: 0 0 10px rgba(0, 0, 0, .15);
            font-size: 16px;
            line-height: 24px;
            font-family: 'Helvetica Neue', 'Helvetica', Helvetica, Arial, sans-serif;
        }
        .invoice-box table {
            width: 100%;
            line-height: inherit;
            text-align: left;
        }
        .invoice-box table td {
            padding: 5px;
            vertical-align: top;
        }
        .heading {
            background: #eee;
            border-bottom: 1px solid #ddd;
            font-weight: bold;
        }
        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="invoice-box">
        <table cellpadding="0" cellspacing="0">
            <tr class="heading">
                <td colspan="2">
                    <h2>INVOICE PEMBAYARAN LISTRIK</h2>
                </td>
            </tr>
            <tr>
                <td>
                    <strong>Data Pelanggan:</strong><br>
                    Nama: <?php echo $p['nama']; ?><br>
                    Nomor Meter: <?php echo $p['nomor_kwh']; ?><br>
                    Alamat: <?php echo $p['alamat']; ?>
                </td>
                <td style="text-align: right;">
                    <strong>Periode:</strong><br>
                    Bulan: <?php 
                    $bulan = array(
                        1=>'Januari',2=>'Februari',3=>'Maret',4=>'April',
                        5=>'Mei',6=>'Juni',7=>'Juli',8=>'Agustus',
                        9=>'September',10=>'Oktober',11=>'November',12=>'Desember'
                    );
                    echo $bulan[$r['bulan']]; 
                    ?><br>
                    Tahun: <?php echo $r['tahun']; ?>
                </td>
            </tr>
            <tr class="heading">
                <td>Rincian Biaya</td>
                <td style="text-align: right;">Jumlah</td>
            </tr>
            <tr>
                <td>Pemakaian (<?php echo $meter; ?> kWh x Rp.<?php echo number_format($tarifperkwh); ?>)</td>
                <td style="text-align: right;">Rp.<?php echo number_format($jum); ?></td>
            </tr>
            <tr>
                <td>Biaya Admin</td>
                <td style="text-align: right;">Rp.<?php echo number_format($biayaAdmin); ?></td>
            </tr>
            <tr class="heading">
                <td>Total Pembayaran</td>
                <td style="text-align: right;">Rp.<?php echo number_format($total); ?></td>
            </tr>
        </table>
        <div class="text-center no-print" style="margin-top: 20px;">
            <button onclick="window.print()" class="btn btn-primary">Cetak Invoice</button>
            <a href="tagihan.php" class="btn btn-secondary">Kembali</a>
        </div>
    </div>
</body>
</html>