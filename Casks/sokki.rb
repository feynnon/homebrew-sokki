cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.142"
  sha256 arm:   "608ed508a7d48eba509955dfb494ea79dbed7fc23efcde6b2e427e273fee40cc",
         intel: "31304ae8ffea96347adbaa17bf9cb74edcc69929195e0efaaa65b77d1cb684e9"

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
