cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.136"
  sha256 arm:   "7d4f9a81f0fb023563a1b3c6519771a3ae3b356bccf764fb38679e1b585b6e6e",
         intel: "8d24b6b4d1b2d93a95ec1a505c62215ebf74967c3dde64446e24ae84bcc3dd47"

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
