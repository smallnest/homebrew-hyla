cask "hyla" do
  version "3.37.3"
  sha256 arm:   "49652e8956c8854ddc297132c9656d7c2b50bdc403517e4a8d6cad2d472b1c5c",
         intel: "049adb8641c51d3ffe33426140d63d91aa73c0718528f73818d1ca7bc8462fa2"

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
