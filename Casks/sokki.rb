cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.133"
  sha256 arm:   "60ee0b3c4318d0adf76fa5480ee5bac8a75df1f9b45df972ec17e66327da75fc",
         intel: "177dfefcb4734485b3ad50f49ad63a25e8d0766787aef2189b6fea2f1907acd7"

  url "https://github.com/feynnon/sokki/releases/download/v#{version}/Sokki-#{version}-#{arch}.zip"
  name "Sokki"
  desc "Local dictation and meeting notes"
  homepage "https://sokki.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sokki.app"

  zap trash: [
    "~/Library/Application Support/org.sokki.app",
    "~/Library/Caches/org.sokki.app",
    "~/Library/Logs/org.sokki.app",
    "~/Library/Preferences/org.sokki.app.plist",
    "~/Library/Saved Application State/org.sokki.app.savedState",
    "~/Library/WebKit/org.sokki.app",
  ]
end
