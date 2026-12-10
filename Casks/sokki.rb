cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.146"
  sha256 arm:   "7930a59f1669a2ea6202e1fdea35fb456e9c3800cf443488046c5f0e1074ce04",
         intel: "b13a9e18bdf8e7a3e8df5ca6d6e61aaee99fb5bce53b45f3a71d636ebe3ad923"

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
