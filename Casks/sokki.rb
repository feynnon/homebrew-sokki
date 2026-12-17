cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.164"
  sha256 arm:   "b0c4ff305803f987609b958e147e724dfc831058eb54db129d94a0c3c867aa41",
         intel: "2e3e79df35cc70c8ed0e6ba3e8d5b897c05ed61cd69e3d1989f1c38dbd425e46"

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
