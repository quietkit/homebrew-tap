cask "forge" do
  version "1.0.7"
  sha256 "6d519987e3c5752d44adffe0f5a695bcd958a9ad8de121f3e0dc4cd81ac57f6d"

  url "https://downloads.quietkit.app/forge/Forge-#{version}-universal.dmg"
  name "HttpVane"
  desc "Fast, lightweight API client for .http files"
  homepage "https://forge.quietkit.app/"

  livecheck do
    url "https://downloads.quietkit.app/forge/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Forge.app"

  zap trash: [
    "~/.forge",
    "~/Library/Application Support/app.quietkit.forge",
    "~/Library/Caches/app.quietkit.forge",
    "~/Library/WebKit/app.quietkit.forge",
  ]
end
