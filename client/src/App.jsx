import React, { useState } from "react";
import "./App.css";

const products = [
  { id: 1, name: "Margherita Pizza", category: "Pizza", price: 149, emoji: "🍕", desc: "Classic cheese pizza" },
  { id: 2, name: "Farm Fresh Pizza", category: "Pizza", price: 199, emoji: "🍕", desc: "Fresh veggies and cheese" },
  { id: 3, name: "Super Veg Pizza", category: "Pizza", price: 249, emoji: "🍕", desc: "Loaded with vegetables" },
  { id: 4, name: "Veg Burger", category: "Burger", price: 99, emoji: "🍔", desc: "Crispy veggie patty" },
  { id: 5, name: "Cheese Burger", category: "Burger", price: 129, emoji: "🍔", desc: "Delicious cheesy burger" },
  { id: 6, name: "Veg Sandwich", category: "Sandwich", price: 89, emoji: "🥪", desc: "Fresh and tasty sandwich" },
  { id: 7, name: "White Sauce Pasta", category: "Pasta", price: 159, emoji: "🍝", desc: "Creamy white sauce pasta" },
  { id: 8, name: "Garlic Bread", category: "Sides", price: 79, emoji: "🥖", desc: "Buttery garlic bread" },
  { id: 9, name: "Cold Drink", category: "Drinks", price: 49, emoji: "🥤", desc: "Chilled refreshing drink" }
];

function App() {
  const [cart, setCart] = useState([]);
  const [category, setCategory] = useState("All");
  const [showCart, setShowCart] = useState(false);

  const addToCart = (product) => {
    setCart(prev => {
      const found = prev.find(item => item.id === product.id);
      if (found) {
        return prev.map(item =>
          item.id === product.id
            ? { ...item, qty: item.qty + 1 }
            : item
        );
      }
      return [...prev, { ...product, qty: 1 }];
    });
  };

  const changeQty = (id, amount) => {
    setCart(prev => prev
      .map(item => item.id === id
        ? { ...item, qty: item.qty + amount }
        : item
      )
      .filter(item => item.qty > 0)
    );
  };

  const total = cart.reduce(
    (sum, item) => sum + item.price * item.qty, 0
  );

  const orderWhatsApp = () => {
    if (!cart.length) return;
    const message = cart.map(item =>
      `${item.name} x ${item.qty} = ₹${item.price * item.qty}`
    ).join("\n");

    const text = `Hello PizzaMate99! I want to order:\n${message}\nTotal: ₹${total}\nPlease confirm my order.`;

    // Replace with your shop's WhatsApp number.
    window.open(
      `https://wa.me/917827661641?text=${encodeURIComponent(text)}`,
      "_blank"
    );
  };

  const categories = ["All", "Pizza", "Burger", "Sandwich", "Pasta", "Sides", "Drinks"];

  return (
    <div className="app">
      <div className="topbar">
        🍕 Welcome to Your PizzaMate99 | Fresh & Tasty Food
      </div>

      <header className="navbar">
        <a href="#" className="logo">🍕 PizzaMate<span>99</span></a>
        <nav>
          <a href="#home">Home</a>
          <a href="#menu">Our Menu</a>
          <a href="#offers">Offers</a>
          <a href="#contact">Contact</a>
        </nav>
        <button className="cart-button" onClick={() => setShowCart(!showCart)}>
          🛒 Cart ({cart.reduce((s, i) => s + i.qty, 0)})
        </button>
      </header>

      <section className="hero" id="home">
        <div className="hero-content">
          <p className="tagline">WELCOME TO PIZZAMATE99</p>
          <h1>Fresh Pizza,<br /><span>Fresh Happiness!</span></h1>
          <p>Delicious food, amazing taste and happiness in every bite.</p>
          <a className="primary-button" href="#menu">ORDER NOW →</a>
        </div>
        <div className="hero-food">🍕</div>
      </section>

      <section className="offer" id="offers">
        <div>
          <p className="offer-small">SPECIAL OFFER</p>
          <h2>BUY 1 MEDIUM</h2>
          <h1>GET 1 SMALL FREE!</h1>
          <p>More pizza, more happiness!</p>
        </div>
        <div className="offer-emoji">🍕🎉</div>
      </section>

      <section className="menu-section" id="menu">
        <div className="section-heading">
          <p>OUR DELICIOUS FOOD</p>
          <h2>Explore Our Menu</h2>
          <span>Choose your favourite and enjoy!</span>
        </div>

        <div className="categories">
          {categories.map(cat => (
            <button
              key={cat}
              className={category === cat ? "active" : ""}
              onClick={() => setCategory(cat)}
            >
              {cat}
            </button>
          ))}
        </div>

        <div className="products">
          {products
            .filter(p => category === "All" || p.category === category)
            .map(product => (
              <div className="product-card" key={product.id}>
                <div className="product-image">{product.emoji}</div>
                <div className="product-info">
                  <span className="product-category">{product.category}</span>
                  <h3>{product.name}</h3>
                  <p>{product.desc}</p>
                  <div className="product-bottom">
                    <strong>₹{product.price}</strong>
                    <button onClick={() => addToCart(product)}>+ Add</button>
                  </div>
                </div>
              </div>
            ))}
        </div>
      </section>

      {showCart && (
        <section className="cart-panel">
          <div className="cart-heading">
            <h2>🛒 Your Cart</h2>
            <button onClick={() => setShowCart(false)}>✕</button>
          </div>
          {cart.length === 0 ? (
            <p>Your cart is empty. Add some delicious food!</p>
          ) : (
            <>
              {cart.map(item => (
                <div className="cart-item" key={item.id}>
                  <div>
                    <strong>{item.name}</strong>
                    <p>₹{item.price} × {item.qty}</p>
                  </div>
                  <div className="quantity">
                    <button onClick={() => changeQty(item.id, -1)}>−</button>
                    {item.qty}
                    <button onClick={() => changeQty(item.id, 1)}>+</button>
                  </div>
                </div>
              ))}
              <h3 className="cart-total">Total: ₹{total}</h3>
              <button className="checkout" onClick={orderWhatsApp}>
                Order on WhatsApp
              </button>
            </>
          )}
        </section>
      )}

      <section className="why-us">
        <h2>Why Choose PizzaMate99?</h2>
        <div className="features">
          <div>🥬<h3>Fresh Ingredients</h3><p>Freshness in every bite</p></div>
          <div>👨‍🍳<h3>Made with Love</h3><p>Prepared with care</p></div>
          <div>❤️<h3>Great Taste</h3><p>Food that makes you smile</p></div>
        </div>
      </section>

      <footer id="contact">
        <h2>🍕 Your PizzaMate99</h2>
        <p>Fresh Pizza, Fresh Happiness!</p>
        <p>Order your favourite food today.</p>
        <p>📞 Contact: Add your shop number</p>
        <p>📷 Instagram: Add your Instagram username</p>
        <p className="copyright">© 2026 Your PizzaMate99. All Rights Reserved.</p>
      </footer>
    </div>
  );
}

export default App;
