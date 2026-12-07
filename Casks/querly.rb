cask "querly" do
  version "2.2.0,37"
  sha256 "787ab735e75820421573d4baf25f9c712d0892ceb5cdd2069de54c81fea44ceb"

  url "https://downloads.quietkit.app/querly/Querly-#{version.csv.first}.dmg"
  name "Querly"
  desc "Native database client"
  homepage "https://querly.quietkit.app/"

  livecheck do
    url "https://downloads.quietkit.app/querly/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app in place; brew shouldn't fight it.
  auto_updates true
  depends_on macos: :sonoma

  app "Querly.app"

  zap trash: [
    "~/Library/Application Support/com.querly.app",
    "~/Library/Caches/com.querly.app",
    "~/Library/Preferences/com.querly.app.plist",
  ]
end
