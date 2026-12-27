انلاین بازار — د اډمین جلا او خوندي ننوتل

۱) د عامو مشتریانو پاڼه:
https://lalrahmanrohani-source.github.io/online-bazaar/
په دې پاڼه کې د اډمین تڼۍ او د اډمین نور انتخابونه نه ښکاري.

۲) د اډمین پاڼه:
https://lalrahmanrohani-source.github.io/online-bazaar/admin.html
دا لینک یوازې خپله وکاروئ؛ مشتریانو ته یې مه ورکوئ. پټ لینک په یوازې ځان امنیت نه دی؛ اصلي امنیت د Supabase RLS پالیسۍ دي.

۳) د اډمین حساب جوړول:
- Supabase Dashboard > Authentication > Users ته لاړ شئ.
- خپل ایمیل سره یو User جوړ کړئ (Add user / Create new user) او پاسورډ وټاکئ.
- د هماغه User د UID/ID ارزښت کاپي کړئ.
- config.js کې PASTE_ADMIN_USER_UID_HERE د خپل UID په ارزښت بدل کړئ.

۴) د ډیټابېس امنیت:
- د SECURE_ADMIN_POLICIES.sql فایل خلاص کړئ.
- په دې فایل کې ټول PASTE_ADMIN_USER_UID_HERE د هماغه UUID په ارزښت بدل کړئ.
- بیا یې په Supabase > SQL Editor کې اجرا کړئ.
- دا SQL د listings او contact_events پخوانۍ پالیسۍ لرې کوي او نوې محدودې پالیسۍ جوړوي.
- که د storage.objects لپاره مخکې له دې پراخې پالیسۍ لرئ، په Supabase > Storage > Policies کې یې وګورئ او هره داسې پالیسي لرې کړئ چې نورو authenticated کاروونکو ته د listing-photos اپلوډ یا حذف اجازه ورکوي.

۵) خپرول:
- د ZIP ټول فایلونه د GitHub repository اصلي (root) فولډر ته پورته کړئ او پخواني index.html او app.js بدل کړئ.
- admin.html او admin.js هم ورسره پورته کړئ.
- د GitHub Pages له تازه کېدو وروسته لومړی عامه پاڼه او بیا /admin.html وازمویئ.

مهم:
- په config.js کې یوازې Publishable/anon key وکاروئ؛ Secret یا service_role key مه خپروئ.
- که UID په config.js کې نه وي، اډمین پاڼه به ننوتل ونه مني.
- که SQL کې UUID بدل نه کړئ، پالیسۍ به سمې فعالې نه شي.
