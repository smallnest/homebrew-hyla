cask "hyla" do
  version "3.37.2"
  sha256 arm:   "88a05c7c08015c7008c0760f327e19b9e8c82ecfd45b512018b239c94b3db106",
         intel: "58139cfe9a6d5a6f8763970489bf4b1be5928b748a07098e8bdfb3e74189626f"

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
