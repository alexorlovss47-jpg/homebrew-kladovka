cask "kladovka" do
  version "0.3.0"
  sha256 "225307f4a59fb4c3e566f18b87e22a283f60678eb017454d28693b1f9afdd4c4"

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
