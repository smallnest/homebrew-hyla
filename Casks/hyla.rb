cask "hyla" do
  version "3.32.0"
  sha256 arm:   "4be24f79472e8c747fc6476dc0685acccb0d6b8863e7df8540cf18d2e0a8913c",
         intel: "ccfb207cd28aae28830272749026f5bcd7da957e2909260c21614cf9e44fdc5a"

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
