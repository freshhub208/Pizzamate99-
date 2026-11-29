
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>PizzaMate99 | Fresh & Hot Pizza</title>
<meta name="description" content="PizzaMate99 - Fresh vegetarian pizzas, burgers, sandwiches, pasta, garlic bread and more.">
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:Arial,sans-serif;background:#fff;color:#222}
:root{--red:#d71920;--dark:#171717;--gold:#ffcc45}
header{background:linear-gradient(120deg,#111,#292929);color:white;padding:14px 15px;position:sticky;top:0;z-index:99;box-shadow:0 3px 15px #0004}
.top{max-width:1100px;margin:auto;display:flex;align-items:center;justify-content:space-between;gap:10px}
.logo{font-size:25px;font-weight:900;color:#ff333b}
.logo span{color:white}
.tagline{font-size:11px;color:#ddd;margin-top:4px}
.status{background:#16863d;color:white;border:none;border-radius:20px;padding:8px 12px;font-weight:bold}
.hero{background:linear-gradient(120deg,#151515,#360a0a);color:white;text-align:center;padding:32px 15px}
.hero h1{font-size:35px;color:#ff343c;margin-bottom:10px}
.hero p{color:#eee;margin-bottom:15px}
.hero button{background:var(--red);color:white;border:0;border-radius:25px;padding:12px 24px;font-weight:bold}
.info{display:flex;justify-content:center;flex-wrap:wrap;gap:10px;padding:13px;background:#fff5f5}
.info span{background:white;border:1px solid #eee;padding:8px 12px;border-radius:20px;font-size:13px}
.searchwrap{max-width:1100px;margin:18px auto;padding:0 12px}
.search{width:100%;padding:13px;border:2px solid #eee;border-radius:12px;font-size:16px;outline:none}
.search:focus{border-color:var(--red)}
.categories{display:flex;gap:9px;overflow:auto;padding:13px 12px;max-width:1100px;margin:auto;scrollbar-width:none}
.categories button{white-space:nowrap;border:1px solid #ddd;background:#fff;border-radius:25px;padding:10px 16px;font-weight:bold}
.categories button.active,.categories button:hover{background:var(--red);color:white;border-color:var(--red)}
.section{max-width:1100px;margin:12px auto;padding:0 12px 20px}
.section-title{font-size:23px;margin:18px 0 6px}
.section-sub{color:#777;font-size:13px;margin-bottom:16px}
.grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
.card{background:white;border:1px solid #eee;border-radius:15px;overflow:hidden;box-shadow:0 3px 10px #0000000b}
.card img{width:100%;height:145px;object-fit:cover;background:#eee}
.cardbody{padding:10px}
.card h3{font-size:15px;margin-bottom:5px}
.desc{font-size:11px;color:#777;min-height:30px;line-height:1.4}
.price{font-size:16px;font-weight:900;color:var(--red);margin-top:8px}
.controls{display:flex;align-items:center;justify-content:space-between;gap:6px;margin-top:9px}
select{max-width:100px;border:1px solid #ddd;border-radius:8px;padding:7px;font-size:12px;background:white}
.add{background:var(--red);color:white;border:0;border-radius:9px;padding:9px 12px;font-weight:bold}
.add:active{transform:scale(.96)}
.offer{background:linear-gradient(120deg,#b9000a,#ed3838);color:white;margin:15px 12px;border-radius:15px;padding:18px;text-align:center}
.offer h2{margin-bottom:7px}
.offer p{font-size:13px}
.cartbar{position:fixed;bottom:12px;left:10px;right:10px;z-index:100;max-width:600px;margin:auto;background:#171717;color:white;border-radius:14px;padding:13px;display:flex;align-items:center;justify-content:space-between;box-shadow:0 4px 20px #0005}
.cartbar button{background:#20a451;color:white;border:0;padding:11px 16px;border-radius:10px;font-weight:bold}
footer{background:#151515;color:white;text-align:center;padding:28px 15px 95px;margin-top:15px}
footer h2{color:#ff333b;margin-bottom:8px}
footer p{font-size:13px;color:#ddd;line-height:1.8}
.empty{padding:30px;text-align:center;color:#777;grid-column:1/-1}
#cartModal{display:none;position:fixed;inset:0;background:#0009;z-index:200;align-items:flex-end;justify-content:center}
.modal{background:white;width:100%;max-width:600px;max-height:85vh;overflow:auto;border-radius:20px 20px 0 0;padding:20px}
.modalhead{display:flex;justify-content:space-between;align-items:center;margin-bottom:15px}
.close{border:none;background:#eee;border-radius:50%;width:34px;height:34px;font-size:20px}
.cartrow{display:flex;justify-content:space-between;gap:10px;padding:12px 0;border-bottom:1px solid #eee}
.qty button{border:0;background:#eee;border-radius:6px;padding:5px 9px}
.total{font-size:21px;font-weight:bold;color:var(--red);margin:15px 0}
.customer input,.customer textarea{width:100%;padding:12px;border:1px solid #ddd;border-radius:9px;margin:6px 0;font-size:15px}
.whatsapp{width:100%;padding:14px;background:#1eaa59;color:white;border:0;border-radius:10px;font-size:16px;font-weight:bold;margin-top:8px}
.floatingwa{position:fixed;right:14px;bottom:85px;background:#1eaa59;color:white;text-decoration:none;padding:13px 16px;border-radius:50px;font-weight:bold;z-index:90;box-shadow:0 3px 12px #0003}
@media(min-width:650px){.grid{grid-template-columns:repeat(3,minmax(0,1fr))}.card img{height:185px}}
@media(min-width:950px){.grid{grid-template-columns:repeat(4,minmax(0,1fr))}.hero h1{font-size:45px}}
</style>
</head>
<body>

<header>
 <div class="top">
  <div>
   <div class="logo">🍕 Pizza<span>Mate99</span></div>
   <div class="tagline">Good Pizza. Good Mood. Every Time.</div>
  </div>
  <button class="status" id="statusBtn" onclick="toggleShop()">🟢 Shop Open</button>
 </div>
</header>

<div class="hero">
 <h1>Hot. Fresh. Delicious.</h1>
 <p>100% Veg • Freshly Made • Full of Flavour</p>
 <button onclick="document.getElementById('menu').scrollIntoView({behavior:'smooth'})">🍕 Explore Menu</button>
</div>

<div class="info">
 <span>🕚 Timing: 11 AM – 11 PM</span>
 <span>🌱 Pure Vegetarian</span>
 <span>📍 Nobal Enclave, Part 2, Gali No. 6</span>
</div>

<div class="offer">
 <h2>🔥 Hungry? Your Favourite Food Awaits!</h2>
 <p>Freshly prepared on order • Choose your favourites & order on WhatsApp</p>
</div>

<div class="searchwrap">
 <input class="search" id="search" placeholder="🔍 Search pizza, burger, sandwich..." oninput="render()">
</div>

<div class="categories" id="categories"></div>
<div class="section" id="menu">
 <h2 class="section-title" id="sectionTitle">🍕 Our Menu</h2>
 <p class="section-sub">Tap Add to Cart and customise your order.</p>
 <div class="grid" id="items"></div>
</div>

<footer>
 <h2>PizzaMate99 🍕</h2>
 <p>Freshly Made • 100% Vegetarian</p>
 <p>📍 Nobal Enclave, Part 2, Gali No. 6</p>
 <p>⏰ 11 AM – 11 PM</p>
 <p>© 2026 PizzaMate99</p>
</footer>

<a class="floatingwa" href="#" onclick="openCart();return false;">🛒 Cart</a>

<div class="cartbar">
 <div>🛒 <span id="cartCount">0</span> items <strong id="cartTotal">₹0</strong></div>
 <button onclick="openCart()">View Cart →</button>
</div>

<div id="cartModal" onclick="if(event.target.id==='cartModal')closeCart()">
 <div class="modal">
  <div class="modalhead"><h2>🛒 Your Order</h2><button class="close" onclick="closeCart()">✕</button></div>
  <div id="cartItems"></div>
  <div class="total" id="modalTotal">Total: ₹0</div>
  <div class="customer">
   <input id="customerName" placeholder="Your Name *">
   <input id="customerPhone" placeholder="Mobile Number *" type="tel">
   <textarea id="customerAddress" rows="2" placeholder="Delivery address *"></textarea>
   <textarea id="customerNote" rows="2" placeholder="Any special instructions? (optional)"></textarea>
  </div>
  <button class="whatsapp" onclick="checkout()">📲 Order on WhatsApp</button>
 </div>
</div>

<script>
const WA_NUMBER = "91XXXXXXXXXX"; // Yahan apna WhatsApp number 91 ke saath daalein

const menu=[
 {category:"Pizza",name:"Margherita",desc:"Classic cheese, tomato & herbs",price:100,size:"Regular",img:"https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Onion Pizza",desc:"Onion, cheese & pizza sauce",price:120,size:"Regular",img:"https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Capsicum Pizza",desc:"Fresh capsicum & melting cheese",price:120,size:"Regular",img:"https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Onion Capsicum Pizza",desc:"Loaded with onion & capsicum",price:140,size:"Regular",img:"https://images.unsplash.com/photo-1604382355076-af4b0eb60143?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Corn Pizza",desc:"Sweet corn, cheese & sauce",price:140,size:"Regular",img:"https://images.unsplash.com/photo-1593560708920-61dd98c46a1b?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Paneer Pizza",desc:"Soft paneer cubes & cheesy topping",price:150,size:"Regular",img:"https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Double Cheese Pizza",desc:"Extra cheese for cheese lovers",price:160,size:"Regular",img:"https://images.unsplash.com/photo-1548365328-9f547a2c5f6d?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Cheese Burst Pizza",desc:"Cheese-filled base with extra toppings",price:180,size:"Regular",img:"https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Farm Fresh Pizza",desc:"Onion, capsicum, corn & paneer",price:180,size:"Regular",img:"https://images.unsplash.com/photo-1604382355076-af4b0eb60143?auto=format&fit=crop&w=700&q=80"},
 {category:"Pizza",name:"Loaded Veg Pizza",desc:"Extra veggies, cheese & special sauce",price:200,size:"Regular",img:"https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=700&q=80"},
 {category:"Burger",name:"Classic Veg Burger",desc:"Veg patty, fresh salad & sauces",price:40,img:"https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=700&q=80"},
 {category:"Burger",name:"Cheese Burger",desc:"Veg patty with cheese slice",price:50,img:"https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=700&q=80"},
 {category:"Burger",name:"Mayo Burger",desc:"Creamy mayo & veggie patty",price:60,img:"https://images.unsplash.com/photo-1553979459-d2229ba7433a?auto=format&fit=crop&w=700&q=80"},
 {category:"Burger",name:"Double Cheese Burger",desc:"Double cheesy, extra delicious",price:70,img:"https://images.unsplash.com/photo-1553979459-d2229ba7433a?auto=format&fit=crop&w=700&q=80"},
 {category:"Burger",name:"Special Veg Burger",desc:"Loaded patty, cheese & special sauce",price:80,img:"https://images.unsplash.com/photo-1571091718767-18b5b1457add?auto=format&fit=crop&w=700&q=80"},
 {category:"Sandwich",name:"Veg Sandwich",desc:"Fresh vegetables & chutney",price:50,img:"https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=700&q=80"},
 {category:"Sandwich",name:"Cheese Sandwich",desc:"Grilled bread & cheese",price:70,img:"https://images.unsplash.com/photo-1539252554453-80ab65ce3586?auto=format&fit=crop&w=700&q=80"},
 {category:"Sandwich",name:"Paneer Sandwich",desc:"Paneer, veggies & special masala",price:80,img:"https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=700&q=80"},
 {category:"Garlic Bread",name:"Garlic Bread",desc:"Garlic butter & herbs",price:60,img:"https://images.unsplash.com/photo-1573140247632-f8fdc6dfd389?auto=format&fit=crop&w=700&q=80"},
 {category:"Garlic Bread",name:"Stuffed Garlic Bread",desc:"Stuffed with cheese & veggies",price:100,img:"https://images.unsplash.com/photo-1619531040576-8e4d2e6f8c34?auto=format&fit=crop&w=700&q=80"},
 {category:"Pasta",name:"White Sauce Pasta",desc:"Creamy white sauce & vegetables",price:120,img:"https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=700&q=80"},
 {category:"Pasta",name:"Red Sauce Pasta",desc:"Italian-style tangy tomato sauce",price:120,img:"https://images.unsplash.com/photo-1551183053-bf91a1d81141?auto=format&fit=crop&w=700&q=80"},
 {category:"Drinks",name:"Cold Drink",desc:"Chilled soft drink",price:40,img:"https://images.unsplash.com/photo-1513558161293-cdaf765edfd7?auto=format&fit=crop&w=700&q=80"},
 {category:"Drinks",name:"Lemon Soda",desc:"Refreshing lemon soda",price:40,img:"https://images.unsplash.com/photo-1513558161293-cdaf765edfd7?auto=format&fit=crop&w=700&q=80"}
];

const categories=["All","Pizza","Burger","Sandwich","Garlic Bread","Pasta","Drinks"];
let current="All",cart=[];
let shopOpen=true;

function buildCategories(){
 document.getElementById("categories").innerHTML=categories.map(c=>
 `<button class="${c===current?'active':''}" onclick="selectCat('${c}')">${c==="All"?"🍽️":c==="Pizza"?"🍕":c==="Burger"?"🍔":c==="Sandwich"?"🥪":c==="Garlic Bread"?"🧄":c==="Pasta"?"🍝":"🥤"} ${c}</button>`
 ).join("");
}
function selectCat(c){current=c;buildCategories();render();}
function render(){
 let search=document.getElementById("search").value.toLowerCase();
 let filtered=menu.filter(x=>(current==="All"||x.category===current)&&(`${x.name} ${x.category} ${x.desc}`).toLowerCase().includes(search));
 document.getElementById("sectionTitle").textContent=current==="All"?"🍽️ Our Menu":current;
 document.getElementById("items").innerHTML=filtered.length?filtered.map((x,i)=>{
 let index=menu.indexOf(x);
 return `<div class="card">
 <img src="${x.img}" alt="${x.name}" loading="lazy" onerror="this.src='https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=700&q=80'">
 <div class="cardbody"><h3>${x.name}</h3><div class="desc">${x.desc}</div>
 <div class="price">₹${x.price}</div>
 <div class="controls">${x.category==="Pizza"?`<select id="size${index}" onchange="changeSize(${index})"><option value="Regular">Regular</option><option value="Medium">Medium (+₹50)</option><option value="Large">Large (+₹100)</option></select>`:""}
 <button class="add" onclick="addCart(${index})">+ Add</button></div></div></div>`
 }).join(""):`<div class="empty">😔 No items found.</div>`;
}
function changeSize(i){}
function getPrice(i,size){
 let base=menu[i].price;
 if(size==="Medium")base+=50;
 if(size==="Large")base+=100;
 return base;
}
function addCart(i){
 let size=menu[i].category==="Pizza"?(document.getElementById("size"+i)?.value||"Regular"):"";
 let key=i+"-"+size;
 let found=cart.find(x=>x.key===key);
 if(found)found.qty++;
 else cart.push({key,i,size,qty:1,price:getPrice(i,size)});
 updateCart();
}
function updateCart(){
 let count=cart.reduce((s,x)=>s+x.qty,0),total=cart.reduce((s,x)=>s+x.qty*x.price,0);
 document.getElementById("cartCount").textContent=count;
 document.getElementById("cartTotal").textContent="₹"+total;
 document.getElementById("modalTotal").textContent="Total: ₹"+total;
 document.getElementById("cartItems").innerHTML=cart.length?cart.map(x=>`
 <div class="cartrow"><div><b>${menu[x.i].name}</b>${x.size?` (${x.size})`:""}<br>₹${x.price} × ${x.qty}</div>
 <div class="qty"><button onclick="qtyChange('${x.key}',-1)">−</button> ${x.qty} <button onclick="qtyChange('${x.key}',1)">+</button></div></div>`).join(""):"<p>Your cart is empty 🍕</p>";
}
function qtyChange(key,n){
 let x=cart.find(a=>a.key===key);if(!x)return;
 x.qty+=n;if(x.qty<=0)cart=cart.filter(a=>a.key!==key);updateCart();
}
function openCart(){updateCart();document.getElementById("cartModal").style.display="flex"}
function closeCart(){document.getElementById("cartModal").style.display="none"}
function checkout(){
 if(!cart.length){alert("Please add items to your cart first!");return}
 let name=document.getElementById("customerName").value.trim();
 let phone=document.getElementById("customerPhone").value.trim();
 let address=document.getElementById("customerAddress").value.trim();
 let note=document.getElementById("customerNote").value.trim();
 if(!name||!phone||!address){alert("Please enter your name, phone number and delivery address.");return}
 if(WA_NUMBER.includes("X")){alert("Code mein WA_NUMBER ki jagah apna WhatsApp number daalein (91 ke saath).");return}
 let total=cart.reduce((s,x)=>s+x*x.qty,0);
 let totalPrice=cart.reduce((s,x)=>s+x*x.qty*x.price,0);
 let message=`🍕 *NEW ORDER - PizzaMate99*%0A%0A`;
 message+=`👤 Name: ${name}%0A📞 Phone: ${phone}%0A📍 Address: ${address}%0A%0A*ORDER ITEMS*%0A`;
 cart.forEach(x=>{message+=`• ${menu[x.i].name}${x.size?` (${x.size})`:""} x${x.qty} = ₹${x.price*x.qty}%0A`});
 message+=`%0A*TOTAL: ₹${totalPrice}*%0A`;
 if(note)message+=`📝 Note: ${note}%0A`;
 message+=`%0AThank you!`;
 window.open(`https://wa.me/${WA_NUMBER}?text=${message}`,"_blank");
}
function toggleShop(){
 shopOpen=!shopOpen;
 let b=document.getElementById("statusBtn");
 b.textContent=shopOpen?"🟢 Shop Open":"🔴 Shop Closed";
 b.style.background=shopOpen?"#16863d":"#d71920";
 if(!shopOpen)alert("Shop Closed status is now shown on this page.");
}
buildCategories();render();updateCart();
</script>
</body>
</html>

