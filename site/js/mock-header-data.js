/* mock-header-data.js - fallback data for header.js (Vivan).
   Used only when an API call fails, so the header and footer always render.
   Shapes match the "data" field of Sara's endpoints (see README). */
window.SITE_HEADER_MOCK = {
  categories: [
    { id: 1, name: 'Eco-friendly and Sustainable Gifts', slug: 'eco-friendly-and-sustainable-gifts' },
    { id: 2, name: 'Technology', slug: 'technology' },
    { id: 3, name: 'Drinkware and Tableware', slug: 'drinkware-and-tableware' },
    { id: 4, name: 'Office Essentials and Writing Instruments', slug: 'office-essentials-and-writing-instruments' },
    { id: 5, name: 'Apparel and Headwear', slug: 'apparel-and-headwear' },
    { id: 7, name: 'Combination Gift Sets', slug: 'combination-gift-sets' }
  ],
  brands: [
    { id: 1, name: 'Alder & Co', slug: 'alder-and-co' },
    { id: 2, name: 'Vantage Mark', slug: 'vantage-mark' },
    { id: 3, name: 'Pebble & Pine', slug: 'pebble-and-pine' }
  ],
  products: [
    { id: 1, name: 'Recycled Cotton Tote', slug: 'recycled-cotton-tote', price: '3.000', currency: 'BHD' },
    { id: 2, name: 'Bamboo Desk Organiser', slug: 'bamboo-desk-organiser', price: '4.250', currency: 'BHD' },
    { id: 8, name: 'Matte Steel Bottle', slug: 'matte-steel-bottle', price: '5.500', currency: 'BHD' },
    { id: 9, name: 'Ceramic Mug', slug: 'ceramic-mug', price: '2.750', currency: 'BHD' },
    { id: 10, name: 'Brass Ballpoint Pen', slug: 'brass-ballpoint-pen', price: '1.900', currency: 'BHD' },
    { id: 11, name: 'Cork Notebook Set', slug: 'cork-notebook-set', price: '3.600', currency: 'BHD' },
    { id: 12, name: 'Cotton Cap', slug: 'cotton-cap', price: '2.400', currency: 'BHD' },
    { id: 13, name: 'Classic Polo Shirt', slug: 'classic-polo-shirt', price: '6.800', currency: 'BHD' }
  ],
  cart: { items: [], count: 0 }
};
