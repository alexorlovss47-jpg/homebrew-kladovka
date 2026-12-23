cask "kladovka" do
  version "0.3.1"
  sha256 "555da94170ba9a231efc7c9cef328d700710c4a488b14d813aa97c7b648b8095"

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
