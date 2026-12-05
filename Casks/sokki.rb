cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.121"
  sha256 arm:   "57c3a9297c8c3b3db1510732f242c32c0fff4e1195c538a45682f218eb2f6f63",
         intel: "429dffccdd0cd666340c3789957df7b53c96bdbfb4f5d8255f752f7b15cd9de5"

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
