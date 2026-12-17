cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.169"
  sha256 arm:   "d3a081ae073c92c1dcf069d8461f9384bd9cb24ec775fa9ca87b0c809df36bb7",
         intel: "05b78104eb26443f644adcbc41d8396b3f9a001bbf0039176c3254ed084d0db4"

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
