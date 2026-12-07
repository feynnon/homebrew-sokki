cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.125"
  sha256 arm:   "1743a64e6e4002eebed6ed1ce4b4cc200c999f210c6655f207707d3a5ca8a0b7",
         intel: "a88e2b06c248f5b5213a9dae71b94a84e96d6a23ad7ba10306041ac0b1742403"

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
