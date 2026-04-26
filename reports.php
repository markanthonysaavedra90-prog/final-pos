<?php 
include 'db.php';

if(!isset($_SESSION['user'])){
    header("Location: index.php");
    exit;
}

if($_SESSION['role'] != 'admin'){
    die("Access denied");
}

// GET SALES SUMMARY
$salesSummary = $conn->query("SELECT SUM(total) as total, COUNT(*) as count, AVG(total) as avg_sale, MIN(total) as min_sale, MAX(total) as max_sale FROM sales")->fetch_assoc();
$sales = $salesSummary['total'];
$averageSale = $salesSummary['avg_sale'];
$minSale = $salesSummary['min_sale'];
$maxSale = $salesSummary['max_sale'];

// GET DAILY SALES
$daily_sales = $conn->query("
SELECT 
DATE(created_at) as date,
SUM(total) as total
FROM sales
GROUP BY DATE(created_at)
ORDER BY date DESC
");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Reports - Kawaii POS</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="layout">

    <div class="sidebar">
        <h2>Kawaii POS</h2>
        <a href="pos.php">POS</a>
        <a href="dashboard.php">Dashboard</a>
        <a href="product_manager.php">Products</a>
        <a href="customer_manager.php">Customers</a>
        <a href="category_manager.php">Categories</a>
        <a href="reports.php" style="background: var(--primary); color: white;">Reports</a>
        <a href="logout.php">Logout</a>
    </div>

    <div class="main">

        <h1>Reports</h1>

        <!-- SALES SUMMARY -->
        <div class="grid">
            <div class="stat-card">
                <p>Total Sales Revenue</p>
                <h3>₱ <?php echo number_format($sales ?? 0, 2); ?></h3>
            </div>
            <div class="stat-card">
                <p>Total Transactions</p>
                <h3><?php echo $salesSummary['count'] ?? 0; ?></h3>
            </div>
            <div class="stat-card">
                <p>Average Sale</p>
                <h3>₱ <?php echo $averageSale ? number_format($averageSale, 2) : '0.00'; ?></h3>
            </div>
            <div class="stat-card">
                <p>Smallest Sale</p>
                <h3>₱ <?php echo $minSale ? number_format($minSale, 2) : '0.00'; ?></h3>
            </div>
            <div class="stat-card">
                <p>Largest Sale</p>
                <h3>₱ <?php echo $maxSale ? number_format($maxSale, 2) : '0.00'; ?></h3>
            </div>
        </div>

        <!-- BEST SELLING PRODUCTS -->
        <div class="card">
            <h2>Best Selling Products</h2>

            <table>
                <tr>
                    <th>Product</th>
                    <th>Qty Sold</th>
                </tr>

                <?php
                $best = $conn->query("
                SELECT products.name, SUM(sales_details.quantity) as qty
                FROM sales_details
                INNER JOIN products ON products.id = sales_details.product_id
                GROUP BY sales_details.product_id
                ORDER BY qty DESC
                ");

                while($b = $best->fetch_assoc()){
                ?>
                <tr>
                    <td><?php echo htmlspecialchars($b['name']); ?></td>
                    <td><span class="badge badge-success"><?php echo (int)$b['qty']; ?> units</span></td>
                </tr>
                <?php } ?>
            </table>
        </div>

        <!-- DAILY SALES REPORT -->
        <div class="card">
            <h2>Daily Sales Report</h2>

            <table>
                <tr>
                    <th>Date</th>
                    <th>Total Sales</th>
                </tr>

                <?php while($row = $daily_sales->fetch_assoc()){ ?>
                <tr>
                    <td><?php echo $row['date']; ?></td>
                    <td>₱ <?php echo number_format($row['total'], 2); ?></td>
                </tr>
                <?php } ?>
            </table>
        </div>

        <!-- INVENTORY REPORT -->
        <div class="card">
            <h2>Inventory Status</h2>

            <table>
                <tr>
                    <th>Product</th>
                    <th>Stock</th>
                    <th>Status</th>
                </tr>

                <?php
                $inv = $conn->query("
                SELECT products.name, inventory.stock
                FROM inventory
                INNER JOIN products ON products.id = inventory.product_id
                ");

                while($i = $inv->fetch_assoc()){

                    $status = ($i['stock'] <= 10) ? "LOW" : "OK";
                ?>
                <tr>
                    <td><?php echo $i['name']; ?></td>
                    <td><?php echo $i['stock']; ?></td>
                    <td style="color:<?php echo ($status=='LOW')?'#f7b7a6':'#98d8c8'; ?>; font-weight: 700;">
                        <?php echo $status; ?>
                    </td>
                </tr>
                <?php } ?>
            </table>
        </div>

    </div>

</div>

</body>
</html>