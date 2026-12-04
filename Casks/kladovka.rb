cask "kladovka" do
  version "0.2.0"
  sha256 "fbcf40203c2967c7d2f22a76640986c4d64837f995d914c6380d304fc666fff5"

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
