cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.159"
  sha256 arm:   "dd1e8ed0658492854f203db6bb8ac6329679c92acdd11cbb92320afe7c37dad8",
         intel: "863767cc6e15fd2143281e62e75ffd652ec8e2d281297b654adadc82d12034e8"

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
