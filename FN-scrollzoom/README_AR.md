# سكربت الزوم

سكربت زوم بسيط لـ FiveM. اضغط على زر الماوس الأوسط للزوم، فك الزر يرجع عادي.

## التثبيت

1. حط المجلد في resources
2. أضف `ensure scroll-zoom` في server.cfg

## طريقة الاستخدام

- اضغط زر الماوس الأوسط = زوم
- فك الزر = يرجع عادي

## الإعدادات

افتح ملف `config.lua` وعدل اللي تبيه:

```lua
Config.SmoothSpeed = 5.0    -- سرعة الزوم
Config.DefaultFOV = 50.0    -- الكاميرا العادية
Config.ZoomFOV = 20.0       -- الزوم (كل ما قل الرقم زاد الزوم)
Config.EnableSound = true   -- الصوت (true = شغال / false = مقفل)
```

## الدعم

تحتاج مساعدة؟ ادخل الدسكورد
https://discord.gg/nT3v7HTxJv