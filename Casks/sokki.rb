cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.158"
  sha256 arm:   "0cd8b62ec602bf7c4aea7f74d84f24a749f6b0655b05c7fd474f175a83c57d47",
         intel: "58507defb7ef52d47f0cbf111772bf13c5202ae4eb013ab1fa827247078111e7"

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
