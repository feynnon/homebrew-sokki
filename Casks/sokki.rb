cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.135"
  sha256 arm:   "538990587eaad6a0f0e109aba2da836d30aea1125ea239a5a0372f5c02ee8a6c",
         intel: "94256f210a8b737f7fab6f2fe1f98650a2c16da5cdc8dfb1f009e14971ed55d4"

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
