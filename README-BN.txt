BILLA CHICKEN CENTER — সেটআপ গাইড (মোবাইল/কম্পিউটার)

এই প্যাকেজে আছে:
- index.html: কাস্টমারদের ওয়েবসাইট
- admin.html: দোকানদারের Admin Login ও Dashboard
- config.js: Supabase সংযোগের জায়গা
- supabase.sql: Database তৈরি ও নিরাপত্তার নিয়ম
- styles.css, app.js, admin.js: ডিজাইন ও কাজের কোড

গুরুত্বপূর্ণ:
এটি একটি deploy-ready starter project, নিজে থেকে অনলাইনে প্রকাশিত নয়। নিচের সেটআপ না করা পর্যন্ত আসল Admin Login, shared price এবং online order database কাজ করবে না।
কোনো অবস্থাতেই Supabase service_role/secret key ওয়েবসাইটে বসাবেন না। শুধু anon/publishable key ব্যবহার করবেন।

ধাপ ১ — Supabase প্রজেক্ট
1. https://supabase.com/ খুলে অ্যাকাউন্ট তৈরি/লগইন করুন।
2. New project চাপুন, নাম দিন Billa Chicken Center, একটি database password দিন এবং region বেছে project তৈরি করুন।
3. Project তৈরি হলে Project Settings → API (বা Connect/API) থেকে Project URL এবং anon/public key কপি করুন।
4. এই ফোল্ডারের config.js খুলে:
   SUPABASE_URL-এর জায়গায় Project URL
   SUPABASE_ANON_KEY-এর জায়গায় anon/public key বসান।
5. Supabase-এর SQL Editor → New query খুলুন। supabase.sql ফাইলের সম্পূর্ণ কোড কপি করে Run করুন।

ধাপ ২ — Admin account তৈরি
1. Supabase Dashboard → Authentication → Users খুলুন।
2. Add user / Create new user নির্বাচন করুন।
3. নিজের নিয়ন্ত্রণে থাকা ইমেল দিন এবং একটি নতুন শক্তিশালী পাসওয়ার্ড দিন।
4. Confirm user/email অপশন থাকলে enable করুন।
5. ওই ইমেল ও পাসওয়ার্ড দিয়েই আপনার সাইটের /admin.html পেজে লগইন করবেন।
6. Admin-এর ইমেল/পাসওয়ার্ড কাউকে দেবেন না। এই প্যাকেজে আপনার দেওয়া পাসওয়ার্ড কোডে রাখা হয়নি; চ্যাটে শেয়ার করা পাসওয়ার্ডটি নিরাপত্তার জন্য বদলে নতুনটি ব্যবহার করুন।

ধাপ ৩ — Netlify-তে প্রকাশ
1. https://app.netlify.com/ খুলে অ্যাকাউন্ট তৈরি/লগইন করুন।
2. Add new site → Deploy manually (বা Netlify Drop) নির্বাচন করুন।
3. এই ফোল্ডারের সব ফাইল একসঙ্গে ZIP করে আপলোড করুন; ZIP-এর ভেতরে index.html root-এ থাকতে হবে।
4. Netlify একটি public website URL দেবে। সেটি কপি করে খুলে পরীক্ষা করুন।
5. Admin পেজ: আপনার Netlify URL-এর শেষে /admin.html লিখুন।

দাম:
- মুরগি ₹220/kg
- খাসি ₹800/kg
- পোল্ট্রি ডিম ₹7/piece
- দেশি ডিম ₹10/piece
- হাঁসের ডিম ₹10/piece
- গলা, কলিজা, খাদ্য থলি ₹120/kg
- ছাল, পা, মাথা ₹100/kg
Admin Dashboard থেকে প্রতিটি পণ্যের দাম/স্টক পরিবর্তন করে Save করুন।

ডেলিভারি:
- 2 KG-এর বেশি মাংসের অর্ডার: ফ্রি
- 2 KG বা কম: ₹30
- WhatsApp: 9239102755
- দোকান: Vill. Mamudpur, Pingaleshwar More, PO Jangalpur, PS Baduria, North 24 Parganas, PIN 743438
- প্রতিদিন সকাল 7টা–রাত 9টা

নিরাপত্তা ও সীমাবদ্ধতা:
- এই SQL policy-তে authenticated Supabase users-দের admin permissions দেওয়া আছে। তাই Supabase Authentication-এ কেবল আপনার নিজের Admin user রাখবেন; public sign-up চালু করবেন না।
- Production-এ যাওয়ার আগে Supabase Auth → Providers/Settings থেকে public sign-ups বন্ধ করুন।
- কাস্টমারদের order insert public রাখা হয়েছে; Admin ছাড়া order পড়া/পরিবর্তন করা যাবে না।
- WhatsApp order customer নিজে Send করবেন। ওয়েবসাইট location-এর জন্য browser permission চাইবে।
- এই starter-এ customer checkout-এ order database-এ insert করার পর WhatsApp খুলবে; live চালুর আগে Supabase table/RLS এবং WhatsApp পরীক্ষা করুন।
- Product images বর্তমানে online sample image URLs। চাইলে পরে নিজের দোকান/পণ্যের ছবি বসাতে পারবেন।
- Netlify ও Supabase free tier-এর সীমা/শর্ত পরিবর্তিত হতে পারে।
