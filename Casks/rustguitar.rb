cask "rustguitar" do
  version "0.1.28"
  sha256 "fa0ccc9c1c1a1b0cdf54944c78ca2748025f632b81ba796d37a9fa54f9b39df0"

  url "https://github.com/askitcommv-bit/rustguitar/releases/download/v#{version}/RustGuitar-v#{version}-macOS.dmg"
  name "RustGuitar"
  desc "Tablature editor and player, a Rust rewrite of TuxGuitar"
  homepage "https://github.com/askitcommv-bit/rustguitar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "RustGuitar.app"

  zap trash: [
    "~/Library/Application Support/RustGuitar",
    "~/Library/Preferences/fun.askit.RustGuitar.plist",
    "~/Library/Saved Application State/fun.askit.RustGuitar.savedState",
  ]
end
