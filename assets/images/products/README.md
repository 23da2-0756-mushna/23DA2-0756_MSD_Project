# Product photos

Each file maps to a product in `backend/src/seed.js`:

| File | Product |
|------|---------|
| `product_01.jpg` | Casual T-Shirt |
| `product_02.jpg` | Denim Jacket |
| `product_03.jpg` | Summer Dress |
| `product_04.jpg` | Casual Sneakers |
| `product_05.jpg` | Leather Belt |
| `product_06.jpg` | Winter Sweater |
| `product_07.jpg` | Slim Fit Chinos |
| `product_08.jpg` | Oxford Shirt |
| `product_09.jpg` | Floral Blouse |
| `product_10.jpg` | High-Waist Jeans |
| `product_11.jpg` | Running Shoes |
| `product_12.jpg` | Leather Loafers |
| `product_13.jpg` | Silk Scarf |
| `product_14.jpg` | Sunglasses |
| `product_15.jpg` | Wool Coat |
| `product_16.jpg` | Evening Gown |
| `product_17.jpg` | Ankle Boots |
| `product_18.jpg` | Crossbody Bag |

Replace any JPG with your own photo (keep the same filename), then run **hot restart** (`R` in the Flutter terminal).

To add more products: copy a new image here, add an entry in `backend/src/seed.js`, and run:

```bash
cd backend && node -e "const {initialData}=require('./src/seed');const fs=require('fs');const db=JSON.parse(fs.readFileSync('./data/db.json'));db.products=initialData.products;fs.writeFileSync('./data/db.json',JSON.stringify(db,null,2));"
```

Restart the backend API so the app loads the new list.
