cask "hyla" do
  version "3.50.0"
  sha256 arm:   "cd9a8bb6ee5b115700854c180ebe249d66b7b806b6c8de0cef61cd365e443a0a",
         intel: "6229ce4805d827aafad435cfdfadb303649db97d1c378d94c51a8c61c9d8eb09"

  on_arm do
    url "https://github.com/smallnest/hyla/releases/download/v#{version}/hyla-#{version}-arm64.dmg"
  end

  on_intel do
    url "https://github.com/smallnest/hyla/releases/download/v#{version}/hyla-#{version}-amd64.dmg"
  end

  name "Hyla"
  desc "Terminal for coding agents"
  homepage "https://github.com/smallnest/hyla"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Hyla.app"

  zap trash: [
    "~/.config/hyla",
    "~/Library/Application Support/hyla",
  ]
end
