import type { ReactNode } from "react";

/**
 * Worked diagrams for the System Analysis lessons (the exam asks to draw them).
 * Static SVG, no data from the database. Keyed by lesson number.
 */

const line = "#a1a1aa";
const box = "#27272a";
const txt = "#f4f4f5";
const accent = "#a78bfa";

function Card({ title, caption, children }: { title: string; caption: string; children: ReactNode }) {
  return (
    <figure className="rounded-xl border border-zinc-800 bg-zinc-950/60 p-3 space-y-2">
      <figcaption className="text-sm font-semibold text-zinc-200" dir="ltr">
        {title}
      </figcaption>
      <div className="overflow-x-auto" dir="ltr">
        {children}
      </div>
      <p className="text-xs leading-6 text-zinc-400" dir="rtl">
        {caption}
      </p>
    </figure>
  );
}

function Arrow() {
  return (
    <defs>
      <marker id="ar" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
        <path d="M0 0L10 5L0 10z" fill={line} />
      </marker>
    </defs>
  );
}

function Erd() {
  return (
    <Card
      title="ERD: Customer places Order (1:N)"
      caption="الخط بين الكيانين هو العلاقة. ناحية CUSTOMER فيها علامة 1، وناحية ORDER فيها الـcrow's foot يعني N. الدايرة جنب ORDER معناها modality: null يعني ممكن الطلب يوجد من غير عميل، والخط العمودي معناه not null. هنا الطلب لازم يتبع عميل."
    >
      <svg viewBox="0 0 560 190" className="w-full min-w-[460px] max-w-[620px]" role="img" aria-label="ERD customer order">
        <rect x="20" y="40" width="170" height="110" rx="6" fill={box} stroke={line} />
        <text x="105" y="64" textAnchor="middle" fill={txt} fontWeight="700" fontSize="14">CUSTOMER</text>
        <line x1="20" y1="74" x2="190" y2="74" stroke={line} />
        <text x="32" y="98" fill={accent} fontSize="13" textDecoration="underline">id (identifier)</text>
        <text x="32" y="120" fill={txt} fontSize="13">name</text>
        <rect x="370" y="40" width="170" height="110" rx="6" fill={box} stroke={line} />
        <text x="455" y="64" textAnchor="middle" fill={txt} fontWeight="700" fontSize="14">ORDER</text>
        <line x1="370" y1="74" x2="540" y2="74" stroke={line} />
        <text x="382" y="98" fill={accent} fontSize="13" textDecoration="underline">id (identifier)</text>
        <text x="382" y="120" fill={txt} fontSize="13">date</text>
        <text x="382" y="140" fill={txt} fontSize="13">total</text>
        <line x1="190" y1="95" x2="370" y2="95" stroke={line} strokeWidth="1.6" />
        <text x="280" y="86" textAnchor="middle" fill={txt} fontSize="13" fontStyle="italic">places</text>
        <line x1="198" y1="85" x2="198" y2="105" stroke={line} strokeWidth="1.6" />
        <text x="204" y="118" fill={line} fontSize="12">1</text>
        <path d="M370 95 L346 82 M370 95 L346 108 M370 95 L346 95" stroke={line} strokeWidth="1.6" fill="none" />
        <line x1="338" y1="85" x2="338" y2="105" stroke={line} strokeWidth="1.6" />
        <text x="318" y="124" fill={line} fontSize="12">N, not null</text>
      </svg>
    </Card>
  );
}

function UseCase() {
  return (
    <Card
      title="Use case diagram: ordering"
      caption="الـactor برّه حدود السيستم (المستطيل). كل use case بيعبّر عن هدف للـactor وبيتسمّى فعل + اسم. الـinclude معناها إن use case لازم دايمًا يستدعي التاني. ولو اتطلب منك use case واحد بس، اكتب كمان الوصف: trigger وpre-condition وnormal flow وalternative flows."
    >
      <svg viewBox="0 0 560 230" className="w-full min-w-[460px] max-w-[620px]" role="img" aria-label="use case diagram">
        <Arrow />
        <rect x="130" y="10" width="300" height="210" rx="8" fill="none" stroke={line} strokeDasharray="5 4" />
        <text x="280" y="30" textAnchor="middle" fill={line} fontSize="12">Order system</text>
        <circle cx="50" cy="90" r="12" fill="none" stroke={txt} />
        <path d="M50 102V140M30 115H70M50 140L34 168M50 140L66 168" stroke={txt} fill="none" />
        <text x="50" y="188" textAnchor="middle" fill={txt} fontSize="13">Customer</text>
        <circle cx="510" cy="90" r="12" fill="none" stroke={txt} />
        <path d="M510 102V140M490 115H530M510 140L494 168M510 140L526 168" stroke={txt} fill="none" />
        <text x="510" y="188" textAnchor="middle" fill={txt} fontSize="13">Clerk</text>
        <ellipse cx="280" cy="62" rx="85" ry="22" fill={box} stroke={line} />
        <text x="280" y="67" textAnchor="middle" fill={txt} fontSize="13">Place order</text>
        <ellipse cx="280" cy="130" rx="85" ry="22" fill={box} stroke={line} />
        <text x="280" y="135" textAnchor="middle" fill={txt} fontSize="13">Check stock</text>
        <ellipse cx="280" cy="192" rx="85" ry="20" fill={box} stroke={line} />
        <text x="280" y="197" textAnchor="middle" fill={txt} fontSize="13">Process payment</text>
        <line x1="62" y1="110" x2="196" y2="70" stroke={line} />
        <line x1="364" y1="130" x2="498" y2="110" stroke={line} />
        <line x1="280" y1="84" x2="280" y2="106" stroke={line} strokeDasharray="4 3" markerEnd="url(#ar)" />
        <text x="290" y="98" fill={accent} fontSize="11">«include»</text>
        <line x1="62" y1="120" x2="200" y2="186" stroke={line} />
      </svg>
    </Card>
  );
}

function Dfd() {
  return (
    <Card
      title="DFD: context diagram and level 1"
      caption="فوق: الـcontext diagram فيه process واحدة بس (السيستم كله) وكيانات خارجية وData flows، ومفيش data stores. تحت: الـlevel 1 بيفتح الـprocess لعمليات أصغر وبيظهر الـdata store. الـbalancing: نفس الـflows اللي داخلة وخارجة من الـcontext لازم تظهر في الـlevel 1، مفيش حاجة تتزود ولا تتشال."
    >
      <svg viewBox="0 0 600 400" className="w-full min-w-[500px] max-w-[660px]" role="img" aria-label="DFD context and level 1">
        <Arrow />
        <text x="10" y="18" fill={line} fontSize="12">Context diagram (level 0)</text>
        <rect x="20" y="70" width="110" height="50" fill={box} stroke={line} />
        <text x="75" y="100" textAnchor="middle" fill={txt} fontSize="13">Customer</text>
        <circle cx="300" cy="95" r="48" fill={box} stroke={line} />
        <text x="300" y="92" textAnchor="middle" fill={txt} fontSize="12">0</text>
        <text x="300" y="108" textAnchor="middle" fill={txt} fontSize="12">Order system</text>
        <rect x="470" y="70" width="110" height="50" fill={box} stroke={line} />
        <text x="525" y="100" textAnchor="middle" fill={txt} fontSize="13">Warehouse</text>
        <line x1="130" y1="85" x2="252" y2="85" stroke={line} markerEnd="url(#ar)" />
        <text x="190" y="78" textAnchor="middle" fill={accent} fontSize="11">order</text>
        <line x1="252" y1="108" x2="130" y2="108" stroke={line} markerEnd="url(#ar)" />
        <text x="190" y="122" textAnchor="middle" fill={accent} fontSize="11">confirmation</text>
        <line x1="348" y1="85" x2="470" y2="85" stroke={line} markerEnd="url(#ar)" />
        <text x="410" y="78" textAnchor="middle" fill={accent} fontSize="11">pick list</text>
        <line x1="470" y1="108" x2="348" y2="108" stroke={line} markerEnd="url(#ar)" />
        <text x="410" y="122" textAnchor="middle" fill={accent} fontSize="11">stock status</text>
        <line x1="10" y1="160" x2="590" y2="160" stroke={line} strokeDasharray="3 4" />
        <text x="10" y="180" fill={line} fontSize="12">Level 1</text>
        <rect x="20" y="250" width="110" height="50" fill={box} stroke={line} />
        <text x="75" y="280" textAnchor="middle" fill={txt} fontSize="13">Customer</text>
        <circle cx="230" cy="275" r="42" fill={box} stroke={line} />
        <text x="230" y="272" textAnchor="middle" fill={txt} fontSize="12">1</text>
        <text x="230" y="288" textAnchor="middle" fill={txt} fontSize="11">Take order</text>
        <circle cx="390" cy="275" r="42" fill={box} stroke={line} />
        <text x="390" y="272" textAnchor="middle" fill={txt} fontSize="12">2</text>
        <text x="390" y="288" textAnchor="middle" fill={txt} fontSize="11">Check stock</text>
        <rect x="470" y="250" width="110" height="50" fill={box} stroke={line} />
        <text x="525" y="280" textAnchor="middle" fill={txt} fontSize="13">Warehouse</text>
        <line x1="130" y1="265" x2="188" y2="265" stroke={line} markerEnd="url(#ar)" />
        <text x="158" y="257" textAnchor="middle" fill={accent} fontSize="11">order</text>
        <line x1="188" y1="288" x2="130" y2="288" stroke={line} markerEnd="url(#ar)" />
        <text x="158" y="303" textAnchor="middle" fill={accent} fontSize="11">confirmation</text>
        <line x1="272" y1="275" x2="348" y2="275" stroke={line} markerEnd="url(#ar)" />
        <text x="310" y="267" textAnchor="middle" fill={accent} fontSize="11">order lines</text>
        <line x1="432" y1="265" x2="470" y2="265" stroke={line} markerEnd="url(#ar)" />
        <line x1="470" y1="288" x2="432" y2="288" stroke={line} markerEnd="url(#ar)" />
        <text x="451" y="318" textAnchor="middle" fill={accent} fontSize="11">pick list / stock status</text>
        <line x1="150" y1="190" x2="310" y2="190" stroke={line} />
        <line x1="150" y1="214" x2="310" y2="214" stroke={line} />
        <line x1="170" y1="190" x2="170" y2="214" stroke={line} />
        <text x="240" y="206" textAnchor="middle" fill={txt} fontSize="12">D1 Orders</text>
        <line x1="215" y1="234" x2="215" y2="216" stroke={line} markerEnd="url(#ar)" />
        <line x1="245" y1="216" x2="245" y2="234" stroke={line} markerEnd="url(#ar)" />
      </svg>
    </Card>
  );
}

const BY_LESSON: Record<string, () => ReactNode> = {
  "4": UseCase,
  "5": Dfd,
  "6": Erd,
};

export function SaDiagrams({ subjectSlug, lessonNumber }: { subjectSlug: string; lessonNumber: string }) {
  if (subjectSlug !== "system-analysis-it302") return null;
  const View = BY_LESSON[lessonNumber];
  if (!View) return null;
  return (
    <div className="mt-4 space-y-2">
      <p className="text-xs font-semibold text-zinc-300" dir="rtl">
        رسمة المثال (للتدرّب: غطّيها وحاول ترسمها بنفسك على ورقة)
      </p>
      <View />
    </div>
  );
}
