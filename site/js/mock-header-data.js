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
  products: [
    { id: 1, name: 'Recycled Cotton Tote', slug: 'recycled-cotton-tote' },
    { id: 2, name: 'Bamboo Desk Organiser', slug: 'bamboo-desk-organiser' },
    { id: 8, name: 'Matte Steel Bottle', slug: 'matte-steel-bottle' },
    { id: 9, name: 'Ceramic Mug', slug: 'ceramic-mug' },
    { id: 10, name: 'Brass Ballpoint Pen', slug: 'brass-ballpoint-pen' },
    { id: 11, name: 'Cork Notebook Set', slug: 'cork-notebook-set' },
    { id: 12, name: 'Cotton Cap', slug: 'cotton-cap' },
    { id: 13, name: 'Classic Polo Shirt', slug: 'classic-polo-shirt' }
  ],
  cart: { items: [], count: 0 }
};
