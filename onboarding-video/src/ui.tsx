import React from "react";
import {
  AbsoluteFill,
  Easing,
  interpolate,
  staticFile,
  useCurrentFrame,
} from "remotion";
import { loadFont } from "@remotion/fonts";

// The app's own typeface and palette (lib/core/theme/colors/app_light_colors.dart).
export const FONT = "IBM Plex Sans Arabic";
export const C = {
  primary: "#F26412",
  deep: "#D9520A",
  soft: "#FFF2EA",
  light: "#FFE1CF",
  amber: "#FFA62B",
  teal: "#005A5B",
  ink: "#111111",
  text: "#6E6F75",
  bg: "#F1F2F4",
  white: "#FFFFFF",
};

for (const [file, weight] of [
  ["IBMPlexSansArabic-Medium.ttf", "500"],
  ["IBMPlexSansArabic-SemiBold.ttf", "600"],
  ["IBMPlexSansArabic-Bold.ttf", "700"],
] as const) {
  loadFont({ family: FONT, url: staticFile(file), weight }).catch(() => undefined);
}

export const clamp = {
  extrapolateLeft: "clamp",
  extrapolateRight: "clamp",
} as const;
export const ease = Easing.bezier(0.16, 1, 0.3, 1);
export const back = Easing.bezier(0.34, 1.56, 0.64, 1);

/** Fades and lifts its children in at `at` (frames, relative to the scene). */
export const Pop: React.FC<{
  at: number;
  children: React.ReactNode;
  style?: React.CSSProperties;
  dy?: number;
  bounce?: boolean;
}> = ({ at, children, style, dy = 40, bounce = false }) => {
  const frame = useCurrentFrame();
  return (
    <div
      style={{
        ...style,
        opacity: interpolate(frame, [at, at + 8], [0, 1], clamp),
        translate: `0px ${interpolate(frame, [at, at + 18], [dy, 0], {
          ...clamp,
          easing: ease,
        })}px`,
        scale: bounce
          ? interpolate(frame, [at, at + 16], [0.6, 1], {
              ...clamp,
              easing: back,
            })
          : 1,
      }}
    >
      {children}
    </div>
  );
};

/** One scene: fades in, and out again unless it is the last one. */
export const Scene: React.FC<{
  duration: number;
  children: React.ReactNode;
  hold?: boolean;
}> = ({ duration, children, hold = false }) => {
  const frame = useCurrentFrame();
  return (
    <AbsoluteFill
      dir="rtl"
      lang="ar"
      style={{
        fontFamily: FONT,
        color: C.ink,
        opacity: interpolate(
          frame,
          hold ? [0, 8] : [0, 8, duration - 8, duration],
          hold ? [0, 1] : [0, 1, 1, 0],
          clamp,
        ),
      }}
    >
      {children}
    </AbsoluteFill>
  );
};

export const Headline: React.FC<{
  children: React.ReactNode;
  color?: string;
  size?: number;
}> = ({ children, color = C.ink, size = 92 }) => (
  <div
    style={{
      fontSize: size,
      fontWeight: 700,
      lineHeight: 1.25,
      textAlign: "center",
      color,
    }}
  >
    {children}
  </div>
);

/** A soft ring that keeps pulsing outward: "tap here" / "look here". */
export const Pulse: React.FC<{
  x: number;
  y: number;
  size: number;
  from: number;
  color?: string;
}> = ({ x, y, size, from, color = C.primary }) => {
  const frame = useCurrentFrame();
  const t = ((frame - from) % 28) / 28;
  if (frame < from) return null;
  return (
    <div
      style={{
        position: "absolute",
        left: x - size / 2,
        top: y - size / 2,
        width: size,
        height: size,
        borderRadius: size,
        border: `8px solid ${color}`,
        opacity: 1 - t,
        scale: 0.5 + t * 0.9,
      }}
    />
  );
};

const PERSON_COLORS = [C.primary, C.teal, C.amber, "#7C5CFF", "#16A34A"];

export const Person: React.FC<{ i: number; size?: number }> = ({
  i,
  size = 120,
}) => (
  <div
    style={{
      width: size,
      height: size,
      borderRadius: size,
      background: PERSON_COLORS[i % PERSON_COLORS.length],
      border: `6px solid ${C.white}`,
      boxShadow: "0 12px 30px rgba(17,17,17,.12)",
      position: "relative",
      overflow: "hidden",
    }}
  >
    <div
      style={{
        position: "absolute",
        left: "32%",
        top: "18%",
        width: "36%",
        height: "36%",
        borderRadius: "50%",
        background: C.white,
      }}
    />
    <div
      style={{
        position: "absolute",
        left: "16%",
        top: "62%",
        width: "68%",
        height: "60%",
        borderRadius: "50%",
        background: C.white,
      }}
    />
  </div>
);

/** One flat backdrop shared by every scene. No glows: the orange belongs to
 * the content, not the background. */
export const Backdrop: React.FC = () => <AbsoluteFill style={{ background: C.bg }} />;

export const card: React.CSSProperties = {
  background: C.white,
  borderRadius: 48,
  boxShadow: "0 24px 60px rgba(17,17,17,.10)",
};
