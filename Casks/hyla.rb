cask "hyla" do
  version "3.46.0"
  sha256 arm:   "437f304ca464327452448c32a2f2530f74db473f488aa335eed6f3bca83ddaa1",
         intel: "677d3d15a3318fe85dd1552ca3e7c945f369f1cb9a75f12ab60f1c05e88357dc"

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
