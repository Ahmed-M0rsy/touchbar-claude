<div dir="rtl">

# Touchbar Claude

[English](README.md) | **العربية**

شخصية Claude صغيرة على الـ Touch Bar في الـ MacBook، تعرض لك ما يفعله Claude Code.

## المتطلبات

- جهاز MacBook فيه Touch Bar
- برنامج Xcode أو Command Line Tools لبناء التطبيق (`xcode-select --install`)
- ‏`python3`، ويستخدمه سكريبت التثبيت
- ‏Claude Code
- ‏macOS 14 أو أحدث لميزة **Listening**

## التثبيت

<div dir="ltr">

```bash
git clone https://github.com/Ahmed-M0rsy/touchbar-claude.git
cd touchbar-claude
./install.sh --login
```

</div>

سكريبت التثبيت يبني التطبيق، ويضيف hooks خاصة بـ Claude Code في `~/.claude/settings.json`، ثم يشغّل التطبيق. الخيار `--login` يجعله يعمل تلقائيًا كل مرة تسجّل فيها الدخول. إذا لم ترغب في ذلك فاحذف الخيار، وشغّله بنفسك بالأمر `open "build/Touchbar Claude.app"`.

التطبيق يعمل من مجلد `build/`، فإذا نقلت المشروع من مكانه فشغّل سكريبت التثبيت مرة أخرى.

## ماذا يعرض

الصور مرسومة من كود الرسم في التطبيق، وليست صورًا فوتوغرافية للـ Touch Bar.

### حالة Claude

| الحالة | متى تظهر | الشكل |
|---|---|---|
| Ready | توجد جلسة مفتوحة تنتظر طلبك | ![Ready](screenshots/01-ready.png) |
| Tap to start Claude | لا توجد جلسة (تتجول الشخصية حتى تلمس الشريط) | ![Tap to start Claude](screenshots/02-tap-to-start.png) |
| Building | ‏Claude يعمل | ![Building](screenshots/03-building.png) |
| Needs you | ‏Claude يطلب إذنك | ![Needs you](screenshots/04-needs-you.png) |
| Done | ‏Claude انتهى | ![Done](screenshots/05-done.png) |
| Listening | ‏Claude يستخدم الميكروفون | ![Listening](screenshots/18-listening.png) |

ميزة **Listening** تشمل الإملاء الصوتي ووضع الصوت. هي تتحقق فقط من أن Claude يستخدم الميكروفون، ولا تسجّل أي شيء، لذلك لا يطلب macOS إذنًا. وتبقى **Needs you** ظاهرة حتى لو كان الميكروفون يعمل.

### التحذيرات

| الحالة | متى تظهر | الشكل |
|---|---|---|
| Tired | امتلأت نافذة السياق (context) في الجلسة بنسبة 80% أو أكثر. جرّب `/compact`. | ![Tired](screenshots/06-tired.png) |
| Stressed | استهلكت 80% أو أكثر من حد الاستخدام لخمس ساعات أو الأسبوعي | ![Stressed](screenshots/07-stressed.png) |

مصدر التحذيرين هو الـ status line في Claude Code، وهو يعمل في جلسات الطرفية (Terminal) فقط وليس في تطبيق سطح المكتب. وإذا كان لديك status line خاص بك فلن يغيّره سكريبت التثبيت، ولن تتوفر هذه التحذيرات ولا نسبة استهلاك الباقة.

### لحظات صغيرة

| اللحظة | متى تظهر | الشكل |
|---|---|---|
| Napping | مرت دقيقتان دون أي نشاط. تستيقظ عندما يبدأ Claude العمل أو عند لمسها. | ![Napping](screenshots/08-napping.png) |
| Petting | عندما تربّت على الشخصية | ![Petting](screenshots/09-petting.png) |
| Morning yawn | أول مرة يكون فيها الشريط خاملًا كل صباح (من 6 إلى 11) | ![Morning yawn](screenshots/11-morning-yawn.png) |
| Stretch timer prompt | عمل Claude ساعة في المجموع وأصبح الآن خاملًا | ![Stretch timer prompt](screenshots/12-stretch-timer-prompt.png) |
| Stretch timer countdown | بعد أن تختار المدة | ![Stretch timer countdown](screenshots/13-stretch-timer-countdown.png) |
| Stretch break | انتهى المؤقت | ![Stretch break](screenshots/10-stretch-break.png) |

لمؤقت التمدد، المس **5m** أو **10m** أو **15m**. يظهر العد التنازلي حتى أثناء عمل Claude، وتتمدد الشخصية كل 30 ثانية عندما يكون الشريط خاملًا. إذا لمست **Skip** أو تجاهلت السؤال 20 ثانية، فسيسألك مرة أخرى بعد ساعة عمل جديدة. لإلغاء مؤقت يعمل: أيقونة شريط القوائم ← **Cancel stretch timer**.

## التحكم باللمس

- **لمسة** على الشريط: العودة إلى جلسة Claude.
- **لا توجد جلسة؟** المس مرة ليظهر **Tap to start Claude**، ثم المس مرة أخرى ليفتح Terminal ويشغّل `claude` في مجلدك الرئيسي.
- **التربيت:** مرّر إصبعك على الشخصية ذهابًا وإيابًا وهي غير مشغولة.
- **الضغط المطوّل** على الشخصية: يفتح شاشة التفاصيل. اضغط مطولًا مرة أخرى لإغلاقها.
- **أغلقت الشريط؟** المس الشخصية الصغيرة في الـ Control Strip لإعادته.

### شاشة التفاصيل

تعرض الموديل ومستوى الجهد (effort)، وحجم السياق المستخدم، واستهلاك الباقة لخمس ساعات وللأسبوع (أو عدد الـ tokens المكتوبة أو التكلفة عندما لا تتوفر نسبة الباقة)، والمشروع والـ branch ومدة الجلسة.

![Details](screenshots/14-details.png)

### تغيير الموديل أو الجهد

في شاشة التفاصيل، المس **MODEL**، ثم اختر **Model** أو **Effort**، ثم المس الخيار الذي تريده.

| الموديل | الجهد | بدون جلسة مفتوحة |
|---|---|---|
| ![Model picker](screenshots/15-model-picker.png) | ![Effort picker](screenshots/16-effort-picker.png) | ![Next session](screenshots/17-next-session.png) |

- مع وجود جلسة، يكتب التطبيق الأمر `/model` أو `/effort` في تبويب الطرفية الخاص بها. يعمل هذا في Terminal فقط، وعندما يكون Claude خاملًا. ويحفظ Claude Code اختيارك كإعداد افتراضي.
- بدون جلسة، يُطبَّق الاختيار على الجلسات التي تبدؤها من الشريط.
- في أول مرة يسألك macOS هل تسمح لـ Touchbar Claude بالتحكم في Terminal. يمكنك تغيير ذلك لاحقًا من System Settings ← Privacy & Security ← Automation.

## أيقونة شريط القوائم

- **سطر الحالة:** ما يفعله Claude الآن.
- **Show on Touch Bar** / **Hide from Touch Bar:** إظهار الشريط أو إخفاؤه.
- **Keep on Touch Bar:** يعيد الشريط مع كل تغيير في الحالة.
- **Pop up when status changes:** يعيد الشريط عندما يبدأ Claude العمل أو يحتاجك أو ينتهي أو يبدأ الاستماع.
- **Cancel stretch timer:** يظهر فقط أثناء عمل المؤقت.
- **Preview animation:** يعرض أي حالة دون الحاجة إلى جلسة.
- **Quit Touchbar Claude:** إغلاق التطبيق.

## التحديث

التطبيق لا يحدّث نفسه. من داخل مجلد المشروع:

<div dir="ltr">

```bash
git pull
```

```bash
./install.sh --login
```

</div>

احذف `--login` إذا لم ترغب في تشغيله مع تسجيل الدخول. ونفس الأمر يعيد بناء التطبيق وتشغيله بعد أن تعدّل الكود.

## إلغاء التثبيت

<div dir="ltr">

```bash
./install.sh --uninstall
```

</div>

يوقف التطبيق، ويزيل الـ hooks والـ status line الخاصين به، وعنصر التشغيل عند الدخول، ومجلد `~/.claude/claudebar`. ويبقى مجلد المشروع كما هو.

## المصدر والرخصة

المشروع من تطوير [Janelle Tan](https://github.com/nokzon) تحت اسم [nokzon/touchbar-claude](https://github.com/nokzon/touchbar-claude). تضيف هذه النسخة (fork) ميزات [pull request رقم 1](https://github.com/nokzon/touchbar-claude/pull/1) (بدء جلسة من الشريط، واختيار الموديل والجهد، والتحذيرات، واللحظات الصغيرة) وميزة **Listening**.

منشور تحت [رخصة MIT](LICENSE). إذا شاركت المشروع أو بنيت عليه، فأبقِ إشعار حقوق النشر وضع رابطًا للمشروع الأصلي. وتنطبق رخصة MIT على كل الإصدارات السابقة أيضًا. النص الإنجليزي للرخصة هو المرجع.

</div>
