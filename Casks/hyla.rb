cask "hyla" do
  version "3.49.0"
  sha256 arm:   "1a473c5c825bae235cbe2b8f928e942f671b99b0c0ba791527c095a385c46353",
         intel: "cfdae105a71bc113e08039dbddc21db2dc4b83682b802d165fb163d4c130a476"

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
