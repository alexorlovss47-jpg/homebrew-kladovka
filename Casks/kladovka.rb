cask "kladovka" do
  version "0.3.2"
  sha256 "3ede0a2d8c770dc8832f83e8f2f9022d884b4e58aa9b54ef256720abf3d89e93"

  url "https://github.com/alexorlovss47-jpg/kladovka/releases/download/v#{version}/Kladovka_#{version}_universal.dmg"
  name "Kladovka"
  desc "Native macOS file manager with real byte-level copy progress"
  homepage "https://github.com/alexorlovss47-jpg/kladovka"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Kladovka.app"

  zap trash: [
    "~/Library/Application Support/com.kladovka.desktop",
    "~/Library/Caches/com.kladovka.desktop",
    "~/Library/Preferences/com.kladovka.desktop.plist",
    "~/Library/Saved Application State/com.kladovka.desktop.savedState",
  ]
end
