cask "hyla" do
  version "3.30.0"
  sha256 arm:   "3cd379b8140f72956dc2ee635f8d4c0a1d353870bd53c4160286a5b644de924b",
         intel: "b842d9e2466269f62099e11c46f10982a7b014ce35d230621f493532c4773bdc"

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
