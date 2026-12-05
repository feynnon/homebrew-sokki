cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.122"
  sha256 arm:   "422e59d1a9c4c6e7fd6d1424649106a76dfb150a7abbc16c16bb469e7a7affc6",
         intel: "b4abea6e4c91c700bb0148c4bd53831791cd2f4311758de95aa9c223bafe5b6a"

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
