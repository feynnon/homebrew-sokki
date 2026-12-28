cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.176"
  sha256 arm:   "a1cbb42a8090751fb80a2596ed92aea48b76575c1cdc29ec0bcc856660d0119d",
         intel: "78d8b800820c1c24cd3510f46c5256e90097bbdc1aecd4da8e451659f4f769cc"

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
