cask "querly" do
  version "2.6.0,42"
  sha256 "267ff51edebc35394df23a5d47f9ee953f5592c00f1c6be0dd62d6630f9a285a"

  url "https://downloads.quietkit.app/querly/QueryVane-#{version.csv.first}.dmg"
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
