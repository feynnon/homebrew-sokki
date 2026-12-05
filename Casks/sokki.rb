cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.123"
  sha256 arm:   "ee18b26bac07114f871ba8101494ab45781cf96780be174d819f97fac14ea0e8",
         intel: "70ecb3c5043f0ac610a405a39a855f98399f5f43dd2cfaadb7d42eddb3af1bf4"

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
