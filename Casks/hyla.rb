cask "hyla" do
  version "3.30.1"
  sha256 arm:   "1797d6b3f665b1b9214933de2e6864f1abf591a588ce8c156892ae83d6a69c90",
         intel: "8901c52c637a89abe9f30d1899ddad7113091d64cf72d4a250080bae6d4f58e5"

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
