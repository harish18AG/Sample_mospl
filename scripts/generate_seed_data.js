const fs = require('fs');
const path = require('path');

const categories = [
  ['Leather Jackets', 2999, 14999, 'jacket'],
  ['Leather Bags', 1499, 9999, 'bag'],
  ['Wallets', 499, 2999, 'wallet'],
  ['Belts', 699, 3499, 'belt'],
  ['Shoes', 1999, 8999, 'shoes'],
  ['Watches', 1999, 12999, 'watch'],
  ['Travel Bags', 2499, 9999, 'travel-bag'],
  ['Office Bags', 1999, 8999, 'briefcase'],
  ['Accessories', 499, 3999, 'leather-accessory'],
  ['Premium Collections', 4999, 24999, 'luxury-leather'],
];
const imageIds = [
  'photo-1542291026-7eec264c27ff','photo-1553062407-98eeb64c6a62','photo-1590874103328-eac38a683ce7',
  'photo-1523170335258-f5ed11844a49','photo-1548036328-c9fa89d128fa','photo-1566150905458-1bf1fc113f0d',
  'photo-1551028719-00167b16eac5','photo-1594223274512-ad4803739b7c','photo-1603808033192-082d6919d3e1',
  'photo-1627123424574-724758594e93','photo-1506629905607-d9c36e5cd441','photo-1584917865442-de89df76afd3',
];
const adjectives = ['Heritage', 'Aurelia', 'Madras', 'Regal', 'Signature', 'Artisan', 'Cognac', 'Noir', 'Executive', 'Voyager', 'Classic', 'Reserve'];
const colors = ['Tan', 'Cognac', 'Espresso', 'Matte Black', 'Chestnut', 'Oxblood'];
const sizes = ['S', 'M', 'L', 'XL', 'Free Size'];

const products = [];
for (const [category, min, max, term] of categories) {
  for (let i = 0; i < 12; i++) {
    const base = min + Math.floor(((max - min) / 12) * i + (i % 3) * 175);
    const discount = 10 + (i % 6) * 5;
    const offer = Math.round(base * (100 - discount) / 100 / 10) * 10 - 1;
    products.push({
      id: `${category.toLowerCase().replace(/[^a-z0-9]+/g, '-')}-${i + 1}`,
      category,
      name: `${adjectives[i]} ${category.replace('Leather ', '')}`,
      shortDescription: `Premium ${term} crafted for modern Indian luxury wardrobes.`,
      longDescription: `A refined ${category.toLowerCase()} piece with full-grain leather feel, durable fittings, elegant finish, and polished detailing for work, travel, gifting, and everyday premium styling.`,
      price: base,
      offerPrice: offer,
      discountPercent: discount,
      images: [0,1,2].map(offset => `https://images.unsplash.com/${imageIds[(i + offset) % imageIds.length]}?auto=format&fit=crop&w=900&q=80`),
      rating: Number((4.2 + (i % 7) / 10).toFixed(1)),
      reviews: [
        { user: 'Aarav', rating: 5, comment: 'Premium finish and fast delivery.' },
        { user: 'Meera', rating: 4, comment: 'Elegant product with excellent packaging.' },
      ],
      stock: 18 + (i * 7) % 64,
      colors: colors.slice(i % 3, i % 3 + 3),
      sizes: category.includes('Wallet') || category.includes('Bag') || category.includes('Accessories') ? ['Free Size'] : sizes.slice(0, 4),
      deliveryInfo: 'Free insured delivery in 3–6 business days across India.',
    });
  }
}
const outDir = path.join(__dirname, '..', 'backend', 'src', 'data');
fs.mkdirSync(outDir, { recursive: true });
fs.writeFileSync(path.join(outDir, 'products.json'), JSON.stringify(products, null, 2));
fs.writeFileSync(path.join(outDir, 'categories.json'), JSON.stringify(categories.map(([name], index) => ({
  id: name.toLowerCase().replace(/[^a-z0-9]+/g, '-'),
  name,
  imageUrl: `https://images.unsplash.com/${imageIds[index]}?auto=format&fit=crop&w=900&q=80`,
  productCount: 12,
})), null, 2));
console.log(`Generated ${products.length} products across ${categories.length} categories.`);
