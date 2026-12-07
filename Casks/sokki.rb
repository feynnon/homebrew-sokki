cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.126"
  sha256 arm:   "59e107b11ab08cf22da37b3193f64a1525fb3d03d0666b4eef8ac6a59a4172dd",
         intel: "f55ef8ffaf2e685eb77eef9166539188328d4be25bce941ff23180d33ca0bb15"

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
