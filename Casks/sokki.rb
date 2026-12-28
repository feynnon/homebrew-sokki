cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.177"
  sha256 arm:   "3b1355986cb8d4e2a8bae174b83e4b6565f7aac78bb0a47e8232734d5bdb6e24",
         intel: "027ec245988cf594391e8e1067bd9e174fa8f3f61919a7b31ebe190ef38cbee2"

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
