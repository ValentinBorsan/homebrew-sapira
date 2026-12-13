cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "187f19d17b3d85255ff92230322d47f2b99a872de14e0928df0be369ce55d430",
         intel: "1de0656f0ed0ec8c97aeb3b8c21ea5e3dac4f7f647ad556027c47e5b800c7c7b"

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
