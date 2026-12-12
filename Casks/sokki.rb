cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.156"
  sha256 arm:   "3076a6f7212c4e3d94563c820b21bbc28cee9777c0da8239b6d445fe0330f828",
         intel: "1aa61b375e3829aa0fccbd5e8cf0566f07dd1bc075fb9958e2517cc8fc7128dc"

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
