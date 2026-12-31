cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.179"
  sha256 arm:   "2b82b63eae3d25a5763238a7a158da40a1e897ae25ae83f1762e1aa3098f9479",
         intel: "a3ecd6493153f56504f6cab455fe44b18d8c825508760ce4c0b1490c121e287c"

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
