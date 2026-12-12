cask "hyla" do
  version "3.44.0"
  sha256 arm:   "2c887a69989079e598c32b8eec84eeb4a21ffbfa71fc0e7cf172603c6227609a",
         intel: "d2fe5e120dddd23551cb44cf2d45ff4efa6d52483ed45fd5e1c940c757333ee3"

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
