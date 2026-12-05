cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.120"
  sha256 arm:   "4c85a218551959b6dc116d849918980bfdc94e248d446f3d598b38d409272c42",
         intel: "9a6729901c469e97b21138a98a3a443b69db7d941e95031a6ddbfdb6b87d4d91"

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
