cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "bb072aebcf10e2741aeb6bdde3fb6e6461d5fb55f614f154cdd6c2311df32f30",
         intel: "3ea7ee04cace628d263797f5a2302de02df9164c3494a4e8677c1ba08f1947f0"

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
