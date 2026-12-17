cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "53e847efb46de6f2ca97db5659061c11bc59b0206316b84a3bca0027fce9e53a",
         intel: "94a2716b5bdc2cfa435dfe3c76c414089dae7af966d7887bf994e337525ac547"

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
