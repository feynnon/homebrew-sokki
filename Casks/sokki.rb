cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.168"
  sha256 arm:   "fbd7ab3702781507ca7b3cf7158712c08b4431242c4da8d9e4adeb321abc7814",
         intel: "ba594010ac29763d70870cfecbcf5b738cd82f96b8c4a699a88f37252a915ec6"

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
