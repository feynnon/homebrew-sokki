cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.140"
  sha256 arm:   "b23de2f890945161f2110d46757875677b7901ba4750882d51c4b82586522f40",
         intel: "4d7b666d5dcdf4bc124117047c318639bff1cc5f8122aa0fdb89bdb18df0eb05"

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
