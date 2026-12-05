cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.119"
  sha256 arm:   "fec5cb341125c1b478eaa2c64b465ca78a71292d38beb9491b5f7d52a4520500",
         intel: "394fafe82366bfcc4a4e85e5ac4632e4ea3f52e2ded78979284c6733e749111a"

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
