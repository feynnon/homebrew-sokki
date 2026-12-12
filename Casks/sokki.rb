cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.155"
  sha256 arm:   "729498dee2c701bb479997cc0005b379d8e3ca8ed8fa4570274b0c746667784d",
         intel: "508e6ee31e3df3912a9df70545e684d52f0c67256ec32a65fc1f55a4ce116b76"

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
