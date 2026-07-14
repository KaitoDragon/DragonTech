// --- helpers ---
function showFlashy(message, sub='', iconHtml='🐉') {
  const overlay = document.createElement('div'); 
  overlay.className='overlay';
  const popup = document.createElement('div'); 
  popup.className='popup';
  popup.innerHTML = `
    <div class="icon">${iconHtml}</div>
    <div class="content">
      <h3 class="rainbow-text">${message}</h3>
      <p>${sub}</p>
    </div>`;
  overlay.appendChild(popup); 
  document.body.appendChild(overlay);
  setTimeout(()=>{ 
    popup.classList.add('hide'); 
    overlay.classList.add('hide'); 
    setTimeout(()=>overlay.remove(),420); 
  },2000);
}

function formatPrice(n){ return '$'+n.toFixed(2); }

// --- user ---
let CURRENT_USER = null;

async function login(email, password) {
  const res = await fetch('/dragontech/backend/login.php',{
    method:'POST', headers:{'Content-Type':'application/json'}, 
    body:JSON.stringify({email,password})
  });
  const data = await res.json();
  if(data.success){ 
    CURRENT_USER = data.user; 
    showFlashy('Login success', `Welcome ${CURRENT_USER.full_name}`,'✅'); 
    return true; 
  }
  showFlashy('Invalid credentials','Check email/password','⚠️'); 
  return false;
}

async function register(name,email,password){
  const res = await fetch('/dragontech/backend/register.php',{
    method:'POST', headers:{'Content-Type':'application/json'}, 
    body:JSON.stringify({name,email,password})
  });
  const data = await res.json();
  if(data.success){ 
    CURRENT_USER = data.user; 
    showFlashy('Account created',`Welcome ${name}`,'🎉'); 
    return true; 
  }
  showFlashy('Registration failed', data.message||'','⚠️'); 
  return false;
}

// --- cart ---
async function getCart(){
  const res = await fetch('backend/cart.php'); 
  const data = await res.json(); 
  return data.cart || [];
}

async function updateCart(action,item){
  const res = await fetch('backend/cart.php',{
    method:'POST', headers:{'Content-Type':'application/json'}, 
    body:JSON.stringify({action,item})
  });
  const data = await res.json(); 
  if(data.success) updateNavCartDisplay(data.cart);
}

function updateNavCartDisplay(cart){
  const c = cart.reduce((s,i)=>s+i.qty,0);
  const el = document.getElementById('nav-cart-count'); 
  if(el) el.textContent = c;

  const el2 = document.getElementById('nav-cart-count-2'); 
  if(el2) el2.textContent = c;
}

// --- products ---
async function fetchProducts(){ 
  const res = await fetch('backend/products.php'); 
  const data = await res.json(); 
  return data.products || [];
}

async function fetchProduct(id){
  const res = await fetch(`backend/product.php?id=${id}`); 
  const data = await res.json();
  return data.product;
}

// --- product card ---
function makeCard(p, showDesc=true){
  const div = document.createElement('div'); 
  div.className='card';

  let imgUrl;
  if (p.img.startsWith('http')) imgUrl = p.img;
  else imgUrl = `Tech/${p.img}`;

  div.innerHTML = `
    <div class="thumb" style="background-image:url('${imgUrl}')"></div>
    <h3>${p.name}</h3>
    <div class="price">${formatPrice(p.price)}</div>
    ${showDesc?`<div class="muted">${p.desc}</div>`:''}
    <div class="stock">${p.stock>0?`In stock: ${p.stock}`:'Out of stock'}</div>
    <div class="actions">
      <button class="btn" ${p.stock===0? 'disabled' : ''} onclick="addToCart(${p.id})">Add to cart</button>
      <button class="btn small" onclick="buyNow(${p.id})">Buy Now</button>
      <a class="btn small" href="product.html?id=${p.id}">Details</a>
    </div>
  `;
  return div;
}

// --- cart actions ---
async function addToCart(id){ 
  const product = await fetchProduct(id); 
  if(!product || product.stock===0){
    showFlashy('Unavailable','Out of stock','⚠️'); 
    return; 
  }

  // FIX QUAN TRỌNG: gửi đủ dữ liệu vào cart
  await updateCart('add',{
    id: product.id,
    name: product.name,
    price: product.price,
    img: product.img,
    qty: 1
  });

  showFlashy('Added to cart',product.name,'✅');
}

async function removeFromCart(id){ 
  await updateCart('remove',{id}); 
  await initCart(); 
}

async function changeQty(id,delta){ 
  await updateCart('change',{id,delta}); 
  await initCart(); 
}

async function buyNow(id){
  await addToCart(id);
  showFlashy('Purchase demo','Checkout simulated','🎉');
  setTimeout(async()=>{ 
    await updateCart('clear'); 
    await initCart(); 
  },1800);
}

// --- page initializers ---
async function initHome(){
  const featured = document.getElementById('featured-grid'); 
  if(!featured) return;

  const products = await fetchProducts();
  featured.innerHTML='';
  products.slice(0,4).forEach(p=>featured.appendChild(makeCard(p)));

  updateNavCartDisplay(await getCart());
}

async function initBrowse(){
  const grid=document.getElementById('products-grid'); 
  const cat=document.getElementById('filter-category'); 
  const searchInput=document.getElementById('browse-search'); 
  if(!grid) return; 

  const products = await fetchProducts();

  const cats=['all',...new Set(products.map(p=>p.category||'Uncategorized'))];
  cats.forEach(c=>{ 
    const opt=document.createElement('option'); 
    opt.value=c; 
    opt.textContent=c; 
    cat.appendChild(opt); 
  });

  function render(list){ 
    grid.innerHTML=''; 
    list.forEach(p=>grid.appendChild(makeCard(p))); 
  }

  render(products);

  const q = localStorage.getItem('dt_query')||''; 
  if(q){ 
    searchInput.value=q; 
    localStorage.removeItem('dt_query'); 
  }

  document.getElementById('apply-filters').addEventListener('click',()=>{
    let res = products.slice();

    const cval = cat.value;
    if(cval!=='all') 
      res = res.filter(x=>(x.category||'Uncategorized')===cval);

    const max = parseFloat(document.getElementById('price-max').value)||Infinity;
    res = res.filter(x=>x.price<=max);

    const sort = document.getElementById('sort-price').value;
    if(sort==='low') res.sort((a,b)=>a.price-b.price);
    if(sort==='high') res.sort((a,b)=>b.price-a.price);

    const sq = searchInput.value.trim().toLowerCase();
    if(sq) 
      res=res.filter(x=>x.name.toLowerCase().includes(sq) || x.desc.toLowerCase().includes(sq));

    render(res);
  });

  searchInput.addEventListener('keyup',e=>{ 
    if(e.key==='Enter') 
      document.getElementById('apply-filters').click(); 
  });

  updateNavCartDisplay(await getCart());
}

async function initCart(){
  const list=document.getElementById('cart-list'); 
  if(!list) return;

  const cart = await getCart();
  list.innerHTML='';

  if(cart.length===0){ 
    list.innerHTML='<p class="muted">Your cart is empty</p>'; 
    document.getElementById('cart-subtotal').textContent=formatPrice(0); 
    return; 
  }

  let total=0;

  cart.forEach(item=>{
    total+=item.qty*item.price;

    const el=document.createElement('div'); 
    el.className='cart-item';

    el.innerHTML=`
      <div style="min-width:0">
        <div style="font-weight:700">${item.name}</div>
        <div class="muted">${formatPrice(item.price)} × ${item.qty}</div>
      </div>

      <div style="text-align:right">
        <div style="font-weight:800">${formatPrice(item.qty*item.price)}</div>

        <div style="margin-top:6px">
          <button class="btn small" onclick="changeQty(${item.id},-1)">-</button>
          <button class="btn small" onclick="changeQty(${item.id},1)">+</button>
          <button class="btn small" onclick="removeFromCart(${item.id})">Remove</button>
        </div>
      </div>
    `;

    list.appendChild(el);
  });

  document.getElementById('cart-subtotal').textContent=formatPrice(total);

  const checkoutBtn = document.getElementById('checkout-btn');
  if(checkoutBtn) checkoutBtn.addEventListener('click', async ()=>{
    if(cart.length===0){ 
      showFlashy('Cart empty','Add items before checkout','⚠️'); 
      return; 
    }
    showFlashy('Checkout complete','Demo checkout — thank you','🎉');
    await updateCart('clear'); 
    await initCart();
  });
}

// --- login/register ---
function initLogin(){
  const form=document.getElementById('login-form'); 
  if(!form) return;

  form.addEventListener('submit', async e=>{
    e.preventDefault();
    const email = document.getElementById('login-email').value.trim();
    const pass = document.getElementById('login-password').value;
    if(await login(email,pass)) 
      window.location.href='index.html';
  });
}

function initRegister(){
  const form=document.getElementById('register-form'); 
  if(!form) return;

  form.addEventListener('submit', async e=>{
    e.preventDefault();
    const name = document.getElementById('reg-name').value.trim();
    const email = document.getElementById('reg-email').value.trim();
    const pass = document.getElementById('reg-password').value;

    if(await register(name,email,pass)) 
      window.location.href='index.html';
  });
}

// --- product page ---
async function initProductPage(){
  const params=new URLSearchParams(location.search);
  const id = params.get('id'); 
  if(!id) return;

  const p = await fetchProduct(id); 
  if(!p) return;

  const img = document.getElementById('detail-image'); 
  const info = document.getElementById('detail-info');

  let imgUrl;
  if(p.img.startsWith('http')) imgUrl = p.img;
  else imgUrl = `Tech/${p.img}`;

  if(img) img.style.backgroundImage = `url('${imgUrl}')`;

  if(info) info.innerHTML = `
    <h2>${p.name}</h2>
    <div class="price">${formatPrice(p.price)}</div>
    <p class="muted">${p.desc}</p>
    <div class="stock">${p.stock>0?`In stock: ${p.stock}`:'Out of stock'}</div>

    <div style="margin-top:16px">
      <button class="btn" onclick="addToCart(${p.id})" ${p.stock===0?'disabled':''}>Add to Cart</button>
      <button class="btn" onclick="buyNow(${p.id})" ${p.stock===0?'disabled':''}>Buy Now</button>
    </div>
  `;

  updateNavCartDisplay(await getCart());
}

// --- logout ---
async function updateAuthUI() {
    const res = await fetch("backend/check_session.php");
    const data = await res.json();

    const loginLink = document.querySelector('.nav-links a[href="login.html"]');
    const logoutLink = document.getElementById("logoutBtn");

    if (data.logged_in) {
        // Đã đăng nhập → ẩn login, hiện logout
        if (loginLink) loginLink.style.display = "none";
        if (logoutLink) logoutLink.style.display = "inline-block";
    } else {
        // Chưa đăng nhập → hiện login, ẩn logout
        if (loginLink) loginLink.style.display = "inline-block";
        if (logoutLink) logoutLink.style.display = "none";
    }
}

document.addEventListener("DOMContentLoaded", () => {
    const logoutBtn = document.getElementById("logoutBtn");

    if (logoutBtn) {
        logoutBtn.addEventListener("click", () => {
            fetch("backend/logout.php", {
                method: "POST"
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    window.location.href = "login.html";
                }
            });
        });
    }
});

// --- auto-init ---
document.addEventListener('DOMContentLoaded', async ()=>{
  await updateAuthUI();
  await initHome();
  await initBrowse();
  await initCart();
  initLogin();
  initRegister();
  await initProductPage();
});
