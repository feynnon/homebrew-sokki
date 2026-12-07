cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.130"
  sha256 arm:   "cccdd570941b5be856ed8b46907077206096450f5043a0887d8cd92087eb1d91",
         intel: "a6d1266f1864a15481329ffb4e419b9f534d90554c8d21ec5f67fab9a62547d8"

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
