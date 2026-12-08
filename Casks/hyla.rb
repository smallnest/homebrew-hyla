cask "hyla" do
  version "3.37.6"
  sha256 arm:   "79d76081313b41002a75dabd2fc0665ae8028d5d105e78c6c021a92d7f255e24",
         intel: "cf19f1e50fe8351879dc356fff13c9b82b592a77f2d79bccc613133cdad74e32"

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
