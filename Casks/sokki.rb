cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.163"
  sha256 arm:   "197f7767eb57cb7a68290e52a20747600be85b86a4de09c2dcadee380ace41b0",
         intel: "483b3d8b1c5ed6c542fdf435c96a97c8b7576fa7b9e9a2e2a7c6092abdad7f0f"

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
