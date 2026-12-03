cask "kladovka" do
  version "0.1.10"
  sha256 "3a81d354439e11a0bd0c15168c897ab287cde2ab938acab9585f77d71b7e38b1"

  url "https://github.com/alexorlovss47-jpg/kladovka/releases/download/v#{version}/Kladovka_#{version}_universal.dmg"
  name "Kladovka"
  desc "Native macOS file manager with real byte-level copy progress"
  homepage "https://github.com/alexorlovss47-jpg/kladovka"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Kladovka.app"

  zap trash: [
    "~/Library/Application Support/com.kladovka.desktop",
    "~/Library/Caches/com.kladovka.desktop",
    "~/Library/Preferences/com.kladovka.desktop.plist",
    "~/Library/Saved Application State/com.kladovka.desktop.savedState",
  ]
end
