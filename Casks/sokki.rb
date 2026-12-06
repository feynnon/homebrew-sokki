cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.124"
  sha256 arm:   "3ce237589552f6dcc5c634b5f9202c92f66cbb44bee473960f2f54dfcc32544c",
         intel: "2024536852091253695f8091de0adc8591ed2d4bf8151cd51a5d325bfcc25659"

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
