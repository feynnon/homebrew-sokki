cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.137"
  sha256 arm:   "9a5167d48182f4b454a9551875258085a71e67005969761e79dcc324b7c42c38",
         intel: "482b96686f2ee17292ded8edaa9b7dcd404b5fe53a88222a9b253a701a9fd201"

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
