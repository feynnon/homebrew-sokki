cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.131"
  sha256 arm:   "ceaee2215bc6239f1234d2fa0192a5841d150c68dc55dcfa9f010219f612f2be",
         intel: "6ed36d15d1c45e23fca1d1e6fe2efaaa2d2ebae78ae695e580f7327251321794"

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
