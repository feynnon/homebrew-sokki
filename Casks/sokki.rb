cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.166"
  sha256 arm:   "a18630ad78c54088398f55178b1cbd1f923efd113dc781ab58abf323cdcdb39d",
         intel: "8b3e9a9791a24cb500430245696e9e797a7df710724d158dda501d9a87a9b2eb"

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
