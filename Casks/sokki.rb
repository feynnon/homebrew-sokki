cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.132"
  sha256 arm:   "669132cc7083760be47ab6c0198ae91fe58f4dd3bb5a8ac103415ae5a6c3a948",
         intel: "96eb66af6e9ec7209cfe1a43ce966a6a6bfcc80de8d630c94462f8ec8ccb988d"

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
