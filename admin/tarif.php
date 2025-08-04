<?php include "header.php"; ?>

<div id="page-content-container">
    <div class="container-fluid">
        <div class="row">
            <div class="col-lg-12">
                <h1>Daftar Tarif Listrik</h1>
                <a href="#menu" class="btn btn-primary" id="menu">Menu</a>
            </div>
        </div>
    </div>
</div>

<section class="container-fluid">
    <div class="text-center">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <td style="width: 5%;"><strong>No.</strong></td>
                    <td style="width: 20%;"><strong>Daya (VA)</strong></td>
                    <td style="width: 20%;"><strong>Tarif per kWh</strong></td>
                </tr>
            </thead>
            <tbody>
                <?php 
                $no = 1;
                $query = $conn->query("SELECT * FROM tarif ORDER BY daya ASC");
                while ($data = $query->fetch_assoc()) { ?>
                <tr>
                    <td><?php echo $no; ?></td>
                    <td><?php echo number_format($data['daya']); ?> VA</td>
                    <td>Rp. <?php echo number_format($data['tarifperkwh']); ?></td>
                    </td>
                </tr>
                <?php $no++; } ?>
            </tbody>
        </table>
    </div>
</section>

<?php include "footer.php"; ?>
