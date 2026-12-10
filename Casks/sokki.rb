cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.143"
  sha256 arm:   "cc526de6f3c4ea00f0fd10b05a8cdbc03fa2481a89caa4d2f5ca00ac788c0b30",
         intel: "f85412039bfda65ce0c864f467f1127e2b4847f3aadad66604afccc1cc1eb774"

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
