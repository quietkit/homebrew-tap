cask "querly" do
  version "2.6.1,43"
  sha256 "ff16d1d72d327a3b3711b789110a5745af9550bd72a73d329283d412bfee84f9"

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
