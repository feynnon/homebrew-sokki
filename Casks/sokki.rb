cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.174"
  sha256 arm:   "31f11dc14320f734d5c7064650b915541c0e67a58bda9269bdaf35dfbe68a919",
         intel: "60528a3adb7aa35e02a747d109f75896d0fb4d0e4619581c591e6ea9b09111c1"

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
