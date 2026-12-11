cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "189204c060bc2d1f44154fa5c6a7f41bb584821fd29ea4f8fbf9ab5c07503533",
         intel: "cb3896319afa915b2ca99c2ba045351b6f8a5f3411a96409415379d48bcff382"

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
