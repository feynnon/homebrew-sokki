cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.148"
  sha256 arm:   "c7d7058a1665b1bdcdbbceb90c240fcd2f627f59c3f8a81d7b08ffbe1dc52ed5",
         intel: "50fe89d6d29d77cc128b6e321b5975a9bf507ad49375092e04edc94f00540720"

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
