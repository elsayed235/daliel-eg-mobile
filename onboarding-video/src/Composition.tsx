import React from "react";
import { AbsoluteFill, Composition, Sequence, staticFile } from "remotion";
import { Audio } from "@remotion/media";
import { Backdrop } from "./ui";
import { Brand, Business, Find, Hook, Offers, Outro, Sell } from "./scenes";

// Scene starts follow the recorded voice (frames at 30fps), measured from the
// word timestamps of public/voice.mp3.
const BAND = 240;

export const Onboarding: React.FC = () => {
  return (
    <AbsoluteFill>
      <Backdrop />
      <Audio src={staticFile("voice.mp3")} />
      {/* Background bed: "Digital Clouds" by Alejandro Magaña (Mixkit free
          licence), already trimmed, levelled (~-31 LUFS) and faded. */}
      <Audio src={staticFile("music.mp3")} />
      {/* The scenes are laid out for 1080x1920. The frame is 1080x2400 so the
          film fills tall phones edge to edge; the extra 240px above and below
          is backdrop only, which a 9:16 screen simply crops away. */}
      <div style={{ position: "absolute", left: 0, top: BAND, width: 1080, height: 1920 }}>
      <Sequence name="1 Hook" from={0} durationInFrames={140}>
        <Hook duration={140} />
      </Sequence>
      <Sequence name="2 Brand" from={138} durationInFrames={116}>
        <Brand duration={116} />
      </Sequence>
      <Sequence name="3 Find" from={252} durationInFrames={168}>
        <Find duration={168} />
      </Sequence>
      <Sequence name="4 Offers" from={418} durationInFrames={121}>
        <Offers duration={121} />
      </Sequence>
      <Sequence name="5 Sell" from={537} durationInFrames={137}>
        <Sell duration={137} />
      </Sequence>
      <Sequence name="6 Business" from={672} durationInFrames={110}>
        <Business duration={110} />
      </Sequence>
      <Sequence name="7 Outro" from={780} durationInFrames={150}>
        <Outro duration={150} />
      </Sequence>
      </div>
    </AbsoluteFill>
  );
};

export const MyComposition = () => {
  return (
    <Composition
      id="Onboarding"
      component={Onboarding}
      durationInFrames={930}
      fps={30}
      width={1080}
      height={1920 + BAND * 2}
    />
  );
};
