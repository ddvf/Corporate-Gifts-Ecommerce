/* Mock data. Same field names Sara's API will return (confirm with her). */
const img = (seed, w = 600, h = 450) => `https://picsum.photos/seed/${seed}/${w}/${h}`;
window.MOCK = {
  categories: [
    { id: 1, name: 'Eco-friendly gifts', slug: 'eco', image: img('eco') },
    { id: 2, name: 'Technology', slug: 'technology', image: img('tech') },
    { id: 3, name: 'Drinkware', slug: 'drinkware', image: img('drink') },
    { id: 4, name: 'Office and writing', slug: 'office', image: img('office') },
    { id: 5, name: 'Apparel and caps', slug: 'apparel', image: img('apparel') },
    { id: 6, name: 'Awards', slug: 'awards', image: img('awards') },
    { id: 7, name: 'Travel and bags', slug: 'travel', image: img('travel') },
    { id: 8, name: 'Gift sets', slug: 'gift-sets', image: img('giftset') }
  ],
  products: [
    { id: 1, name: 'Bamboo notebook set', price: 24.5, image: img('p1'), is_new: 1 },
    { id: 2, name: 'Insulated steel bottle', price: 39, image: img('p2'), is_new: 1 },
    { id: 3, name: '3-in-1 charging stand', price: 89, image: img('p3'), is_new: 1 },
    { id: 4, name: 'Leather travel wallet', price: 55, image: img('p4'), is_new: 1 }
  ],
  brands: [
    { id: 1, name: 'Northwind' }, { id: 2, name: 'Alpine Co' }, { id: 3, name: 'Greenleaf' },
    { id: 4, name: 'Orbit' }, { id: 5, name: 'Kestrel' }, { id: 6, name: 'Marlow' }
  ]
};
