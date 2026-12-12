cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "0f2b1d822a08097580ce8201045b6a51bb1d1e1ed81676b855fb46934ae61e4b",
         intel: "755ae49731ac31f5c8aa8d925d9e216fa811aa856999fce749def46d66cc70c4"

  url "https://download.sapiraplayer.com/dl/v#{version}/Sapira-Media-Player-#{version}-#{arch}.dmg"
  name "Sapira Media Player"
  desc "Open-source audio and video player"
  homepage "https://sapiraplayer.com/"

  app "Sapira Media Player.app"

  caveats <<~EOS
    Sapira is currently ad-hoc signed, not Apple-notarized.
    macOS Gatekeeper may reject this application. This cask does not bypass Gatekeeper.
    See https://sapiraplayer.com/ for supported installation options.
  EOS
end
