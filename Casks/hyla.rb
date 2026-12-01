cask "hyla" do
  version "3.31.0"
  sha256 arm:   "7b70883dce95778afc07a0cd3078bea921477b3567fd6897cec1f1d8809a1a85",
         intel: "7708f9da24bfcc4cb2fb6ff0af35f121d73b76647a6498b8604fd92df3ccc300"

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
