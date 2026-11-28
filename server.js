require("dotenv").config();

const express = require("express");
const session = require("express-session");
const helmet = require("helmet");
const bcrypt = require("bcryptjs");
const Database = require("better-sqlite3");
const path = require("path");

const app = express();
const db = new Database("./database/pizzamate.db");

app.use(helmet());
app.use(express.json({limit:"20kb"}));

app.use(session({
  name:"pizzamate.sid",
  secret:process.env.SESSION_SECRET,
  resave:false,
  saveUninitialized:false,
  cookie:{
    httpOnly:true,
    secure:process.env.NODE_ENV==="production",
    sameSite:"lax",
    maxAge:14400000
  }
}));

app.use(express.static(path.join(__dirname,"public")));

db.pragma("journal_mode = WAL");

db.exec(`
CREATE TABLE IF NOT EXISTS products(
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 name TEXT NOT NULL,
 category TEXT NOT NULL,
 description TEXT DEFAULT '',
 price REAL NOT NULL,
 active INTEGER DEFAULT 1
);

CREATE TABLE IF NOT EXISTS orders(
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 customer TEXT NOT NULL,
 phone TEXT NOT NULL,
 address TEXT NOT NULL,
 items TEXT NOT NULL,
 total REAL NOT NULL,
 status TEXT DEFAULT 'Pending',
 created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
`);

function adminOnly(req,res,next){
 if(!req.session.admin){
  return res.status(401).json({error:"Login required"});
 }
 next();
}

app.get("/api/products",(req,res)=>{
 res.json(db.prepare(
  "SELECT * FROM products WHERE active=1"
 ).all());
});

app.post("/api/admin/login",async(req,res)=>{
 const password=String(req.body.password||"");
 const valid=await bcrypt.compare(
  password,process.env.ADMIN_PASSWORD_HASH||""
 );

 if(!valid){
  return res.status(401).json({error:"Wrong password"});
 }

 req.session.admin=true;
 res.json({success:true});
});

app.get("/api/admin/orders",adminOnly,(req,res)=>{
 const orders=db.prepare(
  "SELECT * FROM orders ORDER BY id DESC"
 ).all();

 res.json(orders.map(o=>({
  ...o,items:JSON.parse(o.items)
 })));
});

app.post("/api/orders",(req,res)=>{
 const {customer,phone,address,items}=req.body;

 if(
  typeof customer!=="string"||
  typeof phone!=="string"||
  typeof address!=="string"||
  !Array.isArray(items)||
  !items.length||
  items.length>30||
  !/^[6-9]\d{9}$/.test(phone)
 ){
  return res.status(400).json({error:"Invalid order"});
 }

 let total=0;
 const clean=[];

 for(const item of items){
  const p=db.prepare(
   "SELECT * FROM products WHERE id=? AND active=1"
  ).get(Number(item.id));

  const qty=Number(item.qty);

  if(!p||!Number.isInteger(qty)||qty<1||qty>20){
   return res.status(400).json({error:"Invalid product"});
  }

  clean.push({
   id:p.id,name:p.name,price:p.price,qty
  });

  total+=p.price*qty;
 }

 const result=db.prepare(`
 INSERT INTO orders(customer,phone,address,items,total)
 VALUES(?,?,?,?,?)
 `).run(
  customer.trim(),phone,address.trim(),
  JSON.stringify(clean),total
 );

 res.status(201).json({
  success:true,orderId:result.lastInsertRowid,total
 });
});

app.listen(process.env.PORT||3000,()=>{
 console.log("PizzaMate99 Server Started!");
});
