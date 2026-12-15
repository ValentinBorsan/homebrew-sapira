cask "sapira-media-player" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "eb00b3361734a3306aa9c5226c356ecc8586e14b00d25856fd48b74181fb5339",
         intel: "5ed2b5a2dfc613653e5d1e434f5119632c4dbb6cbfb5466a0aba345d5c34e0a6"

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
