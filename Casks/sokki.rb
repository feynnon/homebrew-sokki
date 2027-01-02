cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.180"
  sha256 arm:   "14ace7348a962ca42ee8b00d2bc12cfb24b47fc7692b4cc95dc54e5d24cfbc4e",
         intel: "e0762edca24ffece07da7f4b7f537292ba79d21e3506499b7ecba0c5b6683090"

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
