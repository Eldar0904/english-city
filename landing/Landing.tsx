import { useState } from "react";
import { BookOpen, Check, ChevronDown, Headphones, Menu, Mic, Play, RotateCcw, Sparkles } from "lucide-react";
import "@fontsource-variable/golos-text";
import { Link, asset } from "./links";
import "./landing.css";

const courses = [
  { slug: "first-steps-a1", level: "A1", title: "Алғашқы қадамдар", description: "Танысу, алғашқы сөздер мен қарапайым сөйлемдер. Ағылшын тілін нөлден бастаңыз.", image: "first-meeting.webp", tag: "Нөлден бастау" },
  { slug: "elementary-a2", level: "A2", title: "Күнделікті өмірге қажет тіл", description: "Таныс тақырыптарда сөйлесіп, сөздік қорыңызды кеңейтіңіз.", image: "elementary-a2.webp", tag: "Негізді бекіту" },
  { slug: "everyday-english-b1", level: "B1", title: "Еркін әңгімеге бір қадам", description: "Демалыс, жұмыс және өмірлік тәжірибе туралы ойыңызды жеткізіңіз.", image: "almaty-conversation-v2.webp", tag: "Сөйлесу дағдысы" },
];

const questions = [
  ["Ағылшын тілін мүлде білмесем де бастай аламын ба?", "Иә. A1 деңгейіндегі курс алғашқы сөздерден басталады. Алдымен тегін сабақты көріп, оқу форматын байқап көріңіз."],
  ["Сабақтар белгілі бір уақытта өте ме?", "Бейнесабақтар платформада қолжетімді. Өзіңізге ыңғайлы уақытта оқып, түсінбеген тұсты қайта қарай аласыз."],
  ["Тапсырмаларды кім тексереді?", "Тест пен сөздік тапсырмалары автоматты түрде тексеріледі. Жазба жұмысы мен айтылымға оқытушы пікір қалдырады."],
  ["Жазылымға не кіреді?", "Белсенді жазылым барлық курсқа қолжетімділік береді. Бейнесабақтар, тапсырмалар және айтылым жаттығулары бір платформада жинақталған."],
  ["Төлемді қалай жасаймын?", "Тарифті таңдап, Kaspi QR арқылы төлеңіз де, платформада төлем туралы өтінім қалдырыңыз. Төлем тексерілгеннен кейін қолжетімділік ашылады."],
];

export default function Landing() {
  const trialUrl = "/courses/first-steps-a1";
  const enter = () => {};


  return (
    <div className="ec-landing" lang="kk">
      <a className="ec-skip" href="#landing-main">Негізгі мазмұнға өту</a>
      <header className="ec-header ec-wrap">
        <Link className="ec-brand" to="/" aria-label="English City — басты бет"><img src={asset("logo-mark.png")} width={40} height={40} alt="" /><span lang="en">English City<span className="ec-brand-dot">.</span></span></Link>
        <nav className="ec-nav" aria-label="Басты мәзір"><a href="#how">Қалай оқимыз</a><a href="#courses">Курстар</a><a href="#membership">Жазылым</a></nav>
        <div className="ec-header-actions"><Link className="ec-login" to="/platform" onClick={enter}>Платформаға кіру</Link>
          <details className="ec-mobile-menu"><summary aria-label="Мәзір"><Menu size={22} /></summary><nav aria-label="Мобильді мәзір"><a href="#how" onClick={(event) => { event.currentTarget.closest("details")?.removeAttribute("open"); }}>Қалай оқимыз</a><a href="#practice" onClick={(event) => { event.currentTarget.closest("details")?.removeAttribute("open"); }}>Байқап көру</a><a href="#courses" onClick={(event) => { event.currentTarget.closest("details")?.removeAttribute("open"); }}>Курстар</a><a href="#membership" onClick={(event) => { event.currentTarget.closest("details")?.removeAttribute("open"); }}>Жазылым</a></nav></details>
        </div>
      </header>

      <main id="landing-main">
        <div className="ec-hero-backdrop"><section className="ec-hero ec-wrap">
          <div className="ec-hero-copy">
            <p className="ec-kicker"><span />ОНЛАЙН АҒЫЛШЫН МЕКТЕБІ</p>
            <h1>Ағылшынша<br /><em>сенімді</em><br />сөйлеңіз.</h1>
            <p className="ec-intro">Өмірде қолданатын ағылшын тілі. Бейнесабақтар, айтылым жаттығулары және оқытушы пікірі — өз қарқыныңызбен.</p>
            <div className="ec-actions"><Link className="ec-button ec-primary" to={trialUrl} onClick={enter}><Play size={17} fill="currentColor" />Тегін сабақ көру</Link><a className="ec-text-link" href="#practice">Осы жерде байқап көру</a></div>
            <p className="ec-fine"><Check size={16} />Төлемсіз. Алғашқы сабаққа тіркелу қажет емес.</p>
          </div>
          <div className="ec-hero-visual">
            <div className="ec-photo-frame"><img className="ec-hero-photo" src={asset("images/english-city/everyday-conversation.webp")} srcSet={`${asset("images/english-city/everyday-conversation-small.webp")} 720w, ${asset("images/english-city/everyday-conversation.webp")} 1440w`} sizes="(max-width: 760px) 100vw, 50vw" alt="Терезе жанында әңгімелесіп отырған жастар" width={1440} height={630} fetchPriority="high" /></div>
            <div className="ec-speech" aria-hidden="true"><span className="ec-speech-icon"><Mic size={24} /></span><div><span>Тыңдаңыз. Қайталаңыз.</span><strong>Өз дауысыңызды естіңіз.</strong><div className="ec-wave">{[14, 24, 17, 33, 22, 40, 30, 19, 35, 26, 16, 32, 20, 13, 24, 17, 29, 14].map((height, i) => <i key={i} style={{ height }} />)}</div></div></div>
            <span className="ec-visual-stamp"><Sparkles size={17} />Кішкентай қадам.<br />Жаңа мүмкіндік.</span>
          </div>
        </section></div>

        <div className="ec-proof ec-wrap"><span><BookOpen size={21} />A1–B2 деңгейлері</span><span><Headphones size={21} />Бейнесабақтар мен жаттығулар</span><span><Mic size={21} />Айтылымға кері байланыс</span></div>

        <PracticePreview trialUrl={trialUrl} onEnter={enter} />

        <section className="ec-section ec-wrap" id="how">
          <div className="ec-section-head"><div><p className="ec-kicker">ОҚУ ФОРМАТЫ</p><h2>Білу аз.<br /><em>Қолданып үйреніңіз.</em></h2></div><p>Жаттап қана қоймай, тыңдап, айтып, жазып көріңіз. Әр сабақ — тілді өмірде қолдануға дайындық.</p></div>
          <div className="ec-methods">{[
            { icon: Play, title: "Көріңіз және түсініңіз", text: "Бейнесабақты өз уақытыңызда көріңіз. Жаңа тақырыпқа асықпай, қажет тұсты қайта тыңдаңыз." },
            { icon: Mic, title: "Дауыстап жаттығыңыз", text: "Үлгі айтылымды тыңдап, өз дауысыңызды жазыңыз. Тест пен сөздік тапсырмаларымен біліміңізді бекітіңіз." },
            { icon: Check, title: "Пікір алып, алға жылжыңыз", text: "Жазба жұмысы мен айтылымды тексеруге жіберіңіз. Оқытушының пікірімен келесі қадамыңызды анықтаңыз." },
          ].map(({ icon: Icon, title, text }) => <article key={title}><span className="ec-method-icon"><Icon size={25} /></span><h3>{title}</h3><p>{text}</p></article>)}</div>
        </section>

        <section className="ec-course-section" id="courses"><div className="ec-wrap ec-section">
          <div className="ec-section-head"><div><p className="ec-kicker">ӨЗ ДЕҢГЕЙІҢІЗДЕН БАСТАҢЫЗ</p><h2>Сізге лайық<br /><em>бастау бар.</em></h2></div><Link className="ec-text-link" to="/courses" onClick={enter}>Барлық курсты көру</Link></div>
          <div className="ec-course-grid">{courses.map((course) => <Link className="ec-course" key={course.slug} to={`/courses/${course.slug}`} onClick={enter}><div className="ec-course-image"><img src={asset(`images/english-city/${course.image}`)} alt="" width={720} height={420} loading="lazy" /><span>{course.level}</span></div><div className="ec-course-body"><p className="ec-course-tag">{course.tag}</p><h3>{course.title}</h3><p>{course.description}</p><span className="ec-course-cta">Курспен танысу</span></div></Link>)}</div>
        </div></section>

        <section className="ec-membership ec-wrap ec-section" id="membership">
          <div><p className="ec-kicker">БІР ЖАЗЫЛЫМ — БАРЛЫҚ КУРС</p><h2>Оқуға көңіл бөліңіз.<br /><em>Қалғаны бір жерде.</em></h2><p className="ec-membership-text">Бір курспен шектелмеңіз. Деңгейіңізге сай тақырыпты таңдап, барлық ашық материалмен жұмыс істеңіз.</p><ul>{["Барлық курс пен деңгейге қолжетімділік", "Айтылым және жазба жұмысына пікір", "Өз қарқыныңызбен оқу", "Kaspi QR арқылы төлем"].map((text) => <li key={text}><Check size={18} />{text}</li>)}</ul></div>
          <div className="ec-price-card"><span className="ec-price-label">ӨЗІҢІЗГЕ УАҚЫТ БӨЛІҢІЗ</span><h3>Бүгін бір сабақтан<br />бастаңыз.</h3><div className="ec-price-slot"><p className="ec-price-note">Өзіңізге қолайлы жазылымды таңдаңыз.</p></div><p>Алдымен оқу форматын тегін байқап көріңіз. Жазылымды кейін таңдай аласыз.</p><Link className="ec-button ec-light" to={trialUrl} onClick={enter}>Алғашқы сабақты ашу</Link><Link className="ec-price-link" to="/pricing" onClick={enter}>Барлық тарифті салыстыру</Link></div>
        </section>

        <section className="ec-faq ec-wrap ec-section" id="faq"><div><p className="ec-kicker">СҰРАҚТАР ҚАЛДЫ МА?</p><h2>Бастамас бұрын<br /><em>біліп алыңыз.</em></h2></div><div>{questions.map(([question, answer]) => <details key={question}><summary>{question}<ChevronDown size={20} /></summary><p>{answer}</p></details>)}</div></section>
        <section className="ec-final"><div className="ec-wrap"><p className="ec-kicker">КЕЛЕСІ ҚАДАМ — СІЗДЕН</p><h2>Ағылшын тіліңізге<br />бүгін мүмкіндік беріңіз.</h2><Link className="ec-button ec-primary" to={trialUrl} onClick={enter}><Play size={17} fill="currentColor" />Тегін сабақтан бастау</Link></div></section>
      </main>
      <footer className="ec-footer ec-wrap"><Link className="ec-brand" to="/" aria-label="English City — басты бет"><img src={asset("logo-mark.png")} width={34} height={34} alt="" /><span lang="en">English City.</span></Link><p>Өз қарқыныңыз. Өз мүмкіндігіңіз.</p><Link to="/platform" onClick={enter}>Платформаға кіру</Link><span>© {new Date().getFullYear()} English City</span></footer>
    </div>
  );
}

function PracticePreview({ trialUrl, onEnter }: { trialUrl: string; onEnter: () => void }) {
  const [answer, setAnswer] = useState<number | null>(null);
  const choices = ["Танысқаныма қуаныштымын.", "Ертең кездескенше.", "Қалыңыз қалай?"];
  return (
    <section className="ec-practice ec-wrap ec-section" id="practice" aria-labelledby="practice-title">
      <div className="ec-practice-copy"><p className="ec-kicker">АЛҒАШҚЫ ҚАДАМДЫ ОСЫНДА ЖАСАҢЫЗ</p><h2 id="practice-title">Бір сөйлем.<br /><em>Бір жаңа мүмкіндік.</em></h2><p>Танысуға қажет қарапайым тіркестен бастаңыз. Жауапты таңдаңыз да, бірден түсіндірмесін көріңіз.</p><span className="ec-practice-note"><BookOpen size={18} />A1 · Танысу · Үлгі тапсырма</span></div>
      <div className="ec-practice-card"><div className="ec-practice-heading"><span>СӨЗДЕН — ӘҢГІМЕГЕ</span><span>Аудармасын табыңыз</span></div><p className="ec-practice-phrase" lang="en">Nice to meet you.</p><fieldset><legend>Бұл тіркес нені білдіреді?</legend>{choices.map((choice, index) => <button type="button" key={choice} aria-pressed={answer === index} onClick={() => setAnswer(index)} className={answer === index ? "is-selected" : ""}><span>{String.fromCharCode(65 + index)}</span>{choice}{answer === index && <Check size={18} />}</button>)}</fieldset>
        <div className="ec-practice-feedback" role="status" aria-live="polite" aria-atomic="true">{answer === null ? <p>Бір нұсқаны таңдаңыз. Қателесу — үйренудің бір бөлігі.</p> : <p><strong>{answer === 0 ? "Дұрыс!" : "Тағы байқап көріңіз."}</strong> {answer === 0 ? "Бұл тіркесті адаммен алғаш танысқанда айтамыз." : "Бұл тіркесті адаммен алғаш танысқанда қолданамыз. Қай нұсқа сәйкес келеді?"}</p>}</div>
        <div className="ec-practice-bottom">{answer !== null && <button className="ec-retry" type="button" onClick={() => setAnswer(null)}><RotateCcw size={16} />Қайта бастау</button>}<Link to={trialUrl} onClick={onEnter}>Толық сабақты көру</Link></div>
      </div>
    </section>
  );
}
