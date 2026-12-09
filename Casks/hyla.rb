cask "hyla" do
  version "3.41.0"
  sha256 arm:   "873b27eae694c3b33dc95629c0ad9a142348fea1c81b205dc296c16a2cbddc4c",
         intel: "28d46e749e006838714e8512f8022b1c198e55737287666464d088f776c97bf4"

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
