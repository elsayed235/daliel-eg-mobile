import React from "react";
import {
  AbsoluteFill,
  Img,
  interpolate,
  staticFile,
  useCurrentFrame,
} from "remotion";
import {
  C,
  Headline,
  Person,
  Pop,
  Pulse,
  Scene,
  back,
  card,
  clamp,
  ease,
} from "./ui";

const column: React.CSSProperties = {
  alignItems: "center",
  padding: "0 90px",
};

// 1 ─ "بتدوّر على دكتور؟ مطعم؟ صنايعي؟ ومش عارف تروح لمين؟"
const NEEDS = [
  { icon: "health.svg", label: "دكتور؟", at: 17 },
  { icon: "restaurant.svg", label: "مطعم؟", at: 47 },
  { icon: "craftsman.svg", label: "صنايعي؟", at: 71 },
];

/** A thin line that keeps rolling sideways, like a ribbon. */
const Wave: React.FC<{
  y: number;
  color: string;
  amp: number;
  speed: number;
  phase: number;
  width?: number;
}> = ({ y, color, amp, speed, phase, width = 6 }) => {
  const frame = useCurrentFrame();
  const pts: string[] = [];
  for (let x = -40; x <= 1120; x += 20) {
    const v =
      amp * Math.sin(x / 150 + phase + (frame * speed) / 30) +
      amp * 0.4 * Math.sin(x / 61 - (frame * speed) / 47);
    pts.push(`${x},${(amp * 2 + v).toFixed(1)}`);
  }
  return (
    <svg
      width={1080}
      height={amp * 4}
      style={{
        position: "absolute",
        left: 0,
        top: y - amp * 2,
        opacity: interpolate(frame, [0, 14], [0, 1], clamp),
      }}
    >
      <polyline
        points={pts.join(" ")}
        fill="none"
        stroke={color}
        strokeWidth={width}
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
};

// Small dots that drift slowly; positions are in the 1080x1920 scene box.
const HOOK_DOTS = [
  { x: 150, y: 250, r: 13, color: C.amber },
  { x: 900, y: 160, r: 10, color: C.teal },
  { x: 620, y: 330, r: 8, color: C.primary },
  { x: 960, y: 520, r: 9, color: C.amber },
  { x: 90, y: 1630, r: 10, color: C.teal },
  { x: 480, y: 1660, r: 12, color: C.amber },
  { x: 930, y: 1580, r: 9, color: C.primary },
  { x: 250, y: 1800, r: 8, color: C.primary },
];

export const Hook: React.FC<{ duration: number }> = ({ duration }) => {
  const frame = useCurrentFrame();
  return (
    <Scene duration={duration}>
      <Wave y={120} color="#D3E6E6" amp={46} speed={1} phase={0} />
      <Wave y={210} color="#E2E5EA" amp={34} speed={-0.8} phase={2} width={5} />
      <Wave y={1700} color="#E2E5EA" amp={40} speed={0.9} phase={1} width={5} />
      <Wave y={1800} color="#D3E6E6" amp={50} speed={-1} phase={3} />
      {HOOK_DOTS.map((d, i) => (
        <div
          key={i}
          style={{
            position: "absolute",
            left: d.x - d.r + 14 * Math.sin((frame + i * 23) / 26),
            top: d.y - d.r + 12 * Math.cos((frame + i * 31) / 22),
            width: d.r * 2,
            height: d.r * 2,
            borderRadius: d.r,
            background: d.color,
            opacity:
              0.55 * interpolate(frame, [2 + i * 2, 12 + i * 2], [0, 1], clamp),
          }}
        />
      ))}
      <AbsoluteFill
        style={{ ...column, justifyContent: "center", paddingBottom: 60 }}
      >
        <Pop at={0}>
          <Headline>بتدوّر على…</Headline>
        </Pop>
        <div style={{ marginTop: 90, width: "100%" }}>
          {NEEDS.map((n, i) => (
            <Pop key={n.label} at={n.at} bounce style={{ marginBottom: 44 }}>
              <div
                style={{
                  ...card,
                  display: "flex",
                  alignItems: "center",
                  gap: 44,
                  padding: "34px 50px",
                  marginInlineStart: i * 50,
                  marginInlineEnd: (2 - i) * 50,
                }}
              >
                <div
                  style={{
                    width: 150,
                    height: 150,
                    borderRadius: 40,
                    background: C.soft,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                  }}
                >
                  <Img
                    src={staticFile(n.icon)}
                    style={{ width: 92, height: 92 }}
                  />
                </div>
                <div style={{ fontSize: 84, fontWeight: 700 }}>{n.label}</div>
              </div>
            </Pop>
          ))}
        </div>
        <Pop at={93} style={{ marginTop: 70 }}>
          <Headline color={C.primary}>ومش عارف تروح لمين؟</Headline>
        </Pop>
      </AbsoluteFill>
    </Scene>
  );
};

// 2 ─ "دليل مدينتك. كل أماكن مدينتك، في تطبيق واحد."
const Logo: React.FC<{ at: number; width: number; pulse?: boolean }> = ({
  at,
  width,
  pulse = true,
}) => {
  const frame = useCurrentFrame();
  return (
    <div style={{ position: "relative", width, height: width * 1.355 }}>
      {pulse ? (
        <Pulse
          x={width / 2}
          y={width * 0.42}
          size={width * 1.15}
          from={at + 10}
          color={C.amber}
        />
      ) : null}
      <Img
        src={staticFile("logo.png")}
        style={{
          width,
          opacity: interpolate(frame, [at, at + 8], [0, 1], clamp),
          scale: interpolate(frame, [at, at + 20], [0.5, 1], {
            ...clamp,
            easing: back,
          }),
        }}
      />
    </div>
  );
};

export const Brand: React.FC<{ duration: number }> = ({ duration }) => (
  <Scene duration={duration}>
    <AbsoluteFill
      style={{ ...column, justifyContent: "center", paddingBottom: 60 }}
    >
      <Logo at={3} width={460} />
      <Pop at={39} style={{ marginTop: 130 }}>
        <Headline>كل أماكن مدينتك</Headline>
      </Pop>
      <Pop at={66} style={{ marginTop: 10 }}>
        <Headline color={C.primary}>في تطبيق واحد</Headline>
      </Pop>
    </AbsoluteFill>
  </Scene>
);

// 3 ─ "دوّر بالقسم، أو شوف الأقرب ليك على الخريطة. واتصل أو ابعت واتساب…"
const PHONE_W = 640;
const PHONE_H = 1210;
const SHOT_H = (PHONE_W * 2796) / 1290;
// Slide the screenshot up so the status bar and the greeting (which carries a
// real account name) stay out of frame.
const SHOT_TOP = -156;

const Swap: React.FC<{
  from: number;
  to: number;
  children: React.ReactNode;
}> = ({ from, to, children }) => {
  const frame = useCurrentFrame();
  return (
    <div
      style={{
        position: "absolute",
        inset: 0,
        opacity: interpolate(
          frame,
          [from, from + 8, to - 6, to],
          [0, 1, 1, 0],
          clamp,
        ),
        translate: `0px ${interpolate(frame, [from, from + 16], [36, 0], {
          ...clamp,
          easing: ease,
        })}px`,
      }}
    >
      {children}
    </div>
  );
};

const ActionButton: React.FC<{
  at: number;
  side: "left" | "right";
  background: string;
  children: React.ReactNode;
}> = ({ at, side, background, children }) => (
  <Pop
    at={at}
    bounce
    style={{ position: "absolute", bottom: 150, [side]: -105 }}
  >
    <div
      style={{
        width: 210,
        height: 210,
        borderRadius: 210,
        background,
        border: `10px solid ${C.white}`,
        boxShadow: "0 24px 50px rgba(17,17,17,.22)",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
      }}
    >
      {children}
    </div>
  </Pop>
);

export const Find: React.FC<{ duration: number }> = ({ duration }) => {
  const frame = useCurrentFrame();
  return (
    <Scene duration={duration}>
      <div
        style={{
          position: "absolute",
          top: 130,
          left: 80,
          right: 80,
          height: 240,
        }}
      >
        <Swap from={2} to={33}>
          <Headline>دوّر بالقسم</Headline>
        </Swap>
        <Swap from={33} to={87}>
          <Headline>
            أو شوف <span style={{ color: C.primary }}>الأقرب ليك</span>
            <br />
            على الخريطة
          </Headline>
        </Swap>
        <Swap from={87} to={duration + 10}>
          <Headline>
            اتصل أو واتساب
            <br />
            <span style={{ color: C.primary }}>بضغطة واحدة</span>
          </Headline>
        </Swap>
      </div>

      <div
        dir="ltr"
        style={{
          position: "absolute",
          top: 420,
          left: (1080 - PHONE_W) / 2 - 16,
          width: PHONE_W + 32,
          height: PHONE_H + 32,
          translate: `0px ${interpolate(frame, [0, 22], [140, 0], {
            ...clamp,
            easing: ease,
          })}px`,
        }}
      >
        <div
          style={{
            position: "absolute",
            inset: 0,
            borderRadius: 84,
            background: C.ink,
            boxShadow: "0 40px 90px rgba(17,17,17,.28)",
          }}
        />
        <div
          style={{
            position: "absolute",
            left: 16,
            top: 16,
            width: PHONE_W,
            height: PHONE_H,
            borderRadius: 68,
            overflow: "hidden",
            background: C.bg,
          }}
        >
          <Img
            src={staticFile("home.png")}
            style={{
              position: "absolute",
              top: SHOT_TOP,
              width: PHONE_W,
              height: SHOT_H,
            }}
          />
          <Img
            src={staticFile("map.png")}
            style={{
              position: "absolute",
              top: SHOT_TOP,
              width: PHONE_W,
              height: SHOT_H,
              opacity: interpolate(frame, [30, 40], [0, 1], clamp),
            }}
          />
          {/* the categories row on home */}
          <div
            style={{
              position: "absolute",
              left: 6,
              right: 6,
              top: 258,
              height: 86,
              borderRadius: 50,
              border: `6px solid ${C.primary}`,
              opacity: interpolate(frame, [8, 14, 26, 32], [0, 1, 1, 0], clamp),
            }}
          />
          {/* the selected pin on the map */}
          {frame >= 42 && frame < 90 ? (
            <Pulse x={491} y={321} size={190} from={42} />
          ) : null}
        </div>

        <ActionButton at={90} side="left" background={C.primary}>
          <Img
            src={staticFile("call.svg")}
            style={{
              width: 100,
              height: 94,
              filter: "brightness(0) invert(1)",
            }}
          />
        </ActionButton>
        <ActionButton at={98} side="right" background="#25D366">
          <Img
            src={staticFile("whatsapp.png")}
            style={{ width: 120, height: 120 }}
          />
        </ActionButton>
      </div>
    </Scene>
  );
};

// 4 ─ "وعروض وخصومات من الأماكن اللي حواليك، كل يوم فيه جديد."
const DEALS = [
  { off: "30%", label: "مطاعم وكافيهات", rotate: -4, at: 10 },
  { off: "50%", label: "ملابس وأحذية", rotate: 3, at: 20 },
  { off: "20%", label: "صيدليات وعيادات", rotate: -2, at: 30 },
];

export const Offers: React.FC<{ duration: number }> = ({ duration }) => (
  <Scene duration={duration}>
    <AbsoluteFill
      style={{ ...column, justifyContent: "center", paddingBottom: 60 }}
    >
      <Pop at={2}>
        <Headline>
          عروض <span style={{ color: C.primary }}>وخصومات</span>
        </Headline>
      </Pop>
      <Pop at={32} style={{ marginTop: 14 }}>
        <div
          style={{
            fontSize: 54,
            fontWeight: 600,
            color: C.text,
            textAlign: "center",
          }}
        >
          من الأماكن اللي حواليك
        </div>
      </Pop>
      <div style={{ marginTop: 100, width: "100%" }}>
        {DEALS.map((d) => (
          <Pop key={d.label} at={d.at} bounce style={{ marginBottom: 50 }}>
            <div
              style={{
                ...card,
                display: "flex",
                alignItems: "stretch",
                overflow: "hidden",
                height: 230,
                rotate: `${d.rotate}deg`,
              }}
            >
              <div
                dir="ltr"
                style={{
                  width: 300,
                  background: `linear-gradient(135deg, ${C.primary}, ${C.amber})`,
                  color: C.white,
                  fontSize: 104,
                  fontWeight: 700,
                  display: "flex",
                  alignItems: "center",
                  justifyContent: "center",
                }}
              >
                {d.off}
              </div>
              <div
                style={{
                  flex: 1,
                  display: "flex",
                  flexDirection: "column",
                  justifyContent: "center",
                  padding: "0 50px",
                  borderInlineStart: `6px dashed ${C.light}`,
                }}
              >
                <div
                  style={{ fontSize: 44, fontWeight: 600, color: C.primary }}
                >
                  خصم
                </div>
                <div style={{ fontSize: 58, fontWeight: 700 }}>{d.label}</div>
              </div>
            </div>
          </Pop>
        ))}
      </div>
      <Pop at={76} bounce style={{ marginTop: 40 }}>
        <div
          style={{
            background: C.ink,
            color: C.white,
            fontSize: 62,
            fontWeight: 700,
            padding: "26px 70px",
            borderRadius: 100,
          }}
        >
          كل يوم فيه جديد
        </div>
      </Pop>
    </AbsoluteFill>
  </Scene>
);

// 5 ─ "عندك حاجة عايز تبيعها؟ اعرضها في السوق، ووصّل لأهل مدينتك كلهم."
const CROP_W = 960;
const CROP_SCALE = CROP_W / 1290;

export const Sell: React.FC<{ duration: number }> = ({ duration }) => (
  <Scene duration={duration}>
    <AbsoluteFill
      style={{ ...column, justifyContent: "center", paddingBottom: 60 }}
    >
      <Pop at={3}>
        <Headline>
          عندك حاجة
          <br />
          عايز <span style={{ color: C.primary }}>تبيعها؟</span>
        </Headline>
      </Pop>

      {/* the real "بيع وشراء" card, cropped out of the home screen */}
      <Pop at={24} bounce style={{ marginTop: 110 }}>
        <div
          dir="ltr"
          style={{
            position: "relative",
            width: CROP_W,
            height: 310 * CROP_SCALE,
            overflow: "hidden",
            borderRadius: 60,
            boxShadow: "0 30px 70px rgba(242,100,18,.22)",
          }}
        >
          <Img
            src={staticFile("home.png")}
            style={{
              position: "absolute",
              top: -1040 * CROP_SCALE,
              width: CROP_W,
              height: 2796 * CROP_SCALE,
            }}
          />
          <Pulse x={215} y={115} size={170} from={44} />
        </div>
      </Pop>

      <Pop at={42} style={{ marginTop: 90 }}>
        <Headline size={80}>اعرضها في السوق</Headline>
      </Pop>

      <Pop at={76} style={{ marginTop: 60 }}>
        <div
          style={{
            fontSize: 60,
            fontWeight: 700,
            color: C.primary,
            textAlign: "center",
          }}
        >
          ووصّل لأهل مدينتك كلهم
        </div>
      </Pop>
      <div style={{ display: "flex", marginTop: 50 }}>
        {[0, 1, 2, 3, 4, 5].map((i) => (
          <Pop
            key={i}
            at={80 + i * 4}
            bounce
            style={{ marginInlineStart: i ? -22 : 0 }}
          >
            <Person i={i} size={150} />
          </Pop>
        ))}
      </div>
    </AbsoluteFill>
  </Scene>
);

// 6 ─ "وصاحب نشاط؟ ضيف مكانك، وخلّي الزباين هي اللي توصلك."
const Customer: React.FC<{
  i: number;
  at: number;
  fromX: number;
  toX: number;
  y: number;
}> = ({ i, at, fromX, toX, y }) => {
  const frame = useCurrentFrame();
  return (
    <div
      style={{
        position: "absolute",
        top: y,
        left: 540 - 65,
        opacity: interpolate(frame, [at, at + 8], [0, 1], clamp),
        translate: `${interpolate(frame, [at, at + 30], [fromX, toX], {
          ...clamp,
          easing: ease,
        })}px 0px`,
      }}
    >
      <Person i={i} size={130} />
    </div>
  );
};

export const Business: React.FC<{ duration: number }> = ({ duration }) => (
  <Scene duration={duration}>
    <AbsoluteFill style={{ ...column, paddingTop: 370 }}>
      <Pop at={3}>
        <Headline>صاحب نشاط؟</Headline>
      </Pop>
      <Pop at={36} style={{ marginTop: 10 }}>
        <Headline color={C.primary}>ضيف مكانك</Headline>
      </Pop>
      <Pop at={12} bounce style={{ marginTop: 130 }}>
        <div
          style={{
            ...card,
            width: 380,
            height: 380,
            borderRadius: 90,
            border: `8px solid ${C.light}`,
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
          }}
        >
          <Img
            src={staticFile("store-front.svg")}
            style={{ width: 230, height: 230 }}
          />
        </div>
      </Pop>
      <Pop at={62} style={{ marginTop: 240 }}>
        <div
          style={{
            fontSize: 66,
            fontWeight: 700,
            textAlign: "center",
            lineHeight: 1.35,
          }}
        >
          وخلّي الزباين
          <br />
          هي اللي <span style={{ color: C.primary }}>توصلك</span>
        </div>
      </Pop>
    </AbsoluteFill>
    <Pulse x={540} y={1010} size={620} from={40} color={C.amber} />
    <Customer i={0} at={58} fromX={-620} toX={-330} y={900} />
    <Customer i={1} at={62} fromX={620} toX={330} y={900} />
    <Customer i={2} at={66} fromX={-620} toX={-400} y={1070} />
    <Customer i={3} at={70} fromX={620} toX={400} y={1070} />
  </Scene>
);

// 7 ─ "دليل مدينتك. مدينتك كلها في إيدك. يلا نبدأ!"
//
// Kept flat on purpose: a plain background over the shared glows, no pulse and
// no shadows. Small icon tiles fill the space around the logo. There is no
// button: the app shows its real "get started" button over the last frame.
// Coordinates are in the 1080x1920 scene box; tiles may sit a little outside
// it, in the bands a tall phone shows.
const TILES = [
  {
    icon: "health.svg",
    x: 96,
    y: 150,
    size: 150,
    tint: C.soft,
    rot: -8,
    at: 40,
  },
  {
    icon: "store-front.svg",
    x: 800,
    y: 60,
    size: 170,
    tint: "#FFF1D9",
    rot: 7,
    at: 46,
  },
  {
    icon: "restaurant.svg",
    x: 880,
    y: 560,
    size: 120,
    tint: C.soft,
    rot: 10,
    at: 52,
  },
  {
    icon: "craftsman.svg",
    x: 60,
    y: 760,
    size: 130,
    tint: "#FFF1D9",
    rot: 6,
    at: 58,
  },
  {
    icon: "restaurant.svg",
    x: 130,
    y: 1480,
    size: 160,
    tint: "#FFF1D9",
    rot: 9,
    at: 64,
  },
  {
    icon: "health.svg",
    x: 820,
    y: 1400,
    size: 140,
    tint: C.soft,
    rot: -7,
    at: 70,
  },
  {
    icon: "craftsman.svg",
    x: 470,
    y: 1640,
    size: 120,
    tint: C.soft,
    rot: -5,
    at: 76,
  },
];
const DOTS = [
  { x: 330, y: 60, r: 14, color: C.amber },
  { x: 640, y: 300, r: 9, color: C.teal },
  { x: 960, y: 340, r: 12, color: C.primary },
  { x: 70, y: 480, r: 10, color: C.teal },
  { x: 980, y: 1000, r: 9, color: C.amber },
  { x: 60, y: 1240, r: 12, color: C.primary },
  { x: 560, y: 1500, r: 10, color: C.amber },
  { x: 990, y: 1700, r: 11, color: C.teal },
  { x: 330, y: 1780, r: 8, color: C.primary },
];

export const Outro: React.FC<{ duration: number }> = ({ duration }) => {
  const frame = useCurrentFrame();
  return (
    <Scene duration={duration} hold>
      <div
        style={{ position: "absolute", inset: "-240px 0", background: C.bg }}
      />
      {DOTS.map((d, i) => (
        <div
          key={i}
          style={{
            position: "absolute",
            left: d.x - d.r,
            top: d.y - d.r,
            width: d.r * 2,
            height: d.r * 2,
            borderRadius: d.r,
            background: d.color,
            opacity:
              0.55 *
              interpolate(frame, [34 + i * 4, 46 + i * 4], [0, 1], clamp),
          }}
        />
      ))}
      {TILES.map((t, i) => (
        <div
          key={i}
          style={{
            position: "absolute",
            left: t.x,
            top: t.y + 8 * Math.sin((frame + i * 17) / 16),
            width: t.size,
            height: t.size,
            borderRadius: t.size * 0.28,
            background: t.tint,
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            rotate: `${t.rot}deg`,
            opacity: interpolate(frame, [t.at, t.at + 8], [0, 1], clamp),
            scale: interpolate(frame, [t.at, t.at + 16], [0.6, 1], {
              ...clamp,
              easing: back,
            }),
          }}
        >
          <Img
            src={staticFile(t.icon)}
            style={{ width: t.size * 0.58, height: t.size * 0.58 }}
          />
        </div>
      ))}
      <AbsoluteFill
        style={{ ...column, justifyContent: "center", paddingBottom: 140 }}
      >
        <Logo at={2} width={400} pulse={false} />
        <Pop at={36} style={{ marginTop: 70 }}>
          <Headline>
            مدينتك كلها
            <br />
            <span style={{ color: C.primary }}>في إيدك</span>
          </Headline>
        </Pop>
      </AbsoluteFill>
    </Scene>
  );
};
