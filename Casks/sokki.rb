cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.138"
  sha256 arm:   "ef3eb3e2378f46cfc7bed82d2bc6586a37b1604538427e2246e718ef61a1fdd6",
         intel: "bc3421e4396ff7b39783588396bae253470d25050199ab27d0738abe2507bf5c"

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
