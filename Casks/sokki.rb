cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.162"
  sha256 arm:   "d22e7094fc61ec31ebb203e167eefefb9579ee0a4093c2d8acb5b711e320b21b",
         intel: "e245edbe2320f523d99a93b93b319ddd9e96ac4f6ed72e7f4837fd63290aa328"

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
