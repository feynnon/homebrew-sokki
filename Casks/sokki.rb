cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.165"
  sha256 arm:   "c9f59a5ca402237cde80acbabb98a551fa1a5bdec869538c9f72687b2e0e1e01",
         intel: "bcb41a646839234c69b8918bb0e3d82b09fb208be29a8ac19af3249817afb91d"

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
