cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.173"
  sha256 arm:   "c31bc2a3fd76cae55ddf461f759a600ece342a17d0659904dc99a146b5060d6b",
         intel: "5d2d02c5f6630c92e2c60e3df016959fbb86ef992a9a4540e8a4df4629597040"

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
