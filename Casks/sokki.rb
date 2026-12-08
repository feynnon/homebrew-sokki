cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.134"
  sha256 arm:   "6585d0ab83430708df3f3df6d3b8d5c75a35c5b69b1e4df27f3acba8dcc51605",
         intel: "b4de7899318919dbc7dea75d990934f8b330e2493c6777dc5c135d842c947bcc"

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
