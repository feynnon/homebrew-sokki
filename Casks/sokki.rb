cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.157"
  sha256 arm:   "f5b7db8307846dbd034dc8f11ab3fd5763eabafa2919de03cdbaa52d9c5507f0",
         intel: "a465ac273a01814f7db44844e4144178fffed5806d72ffc0e9ad1193cbd33783"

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
