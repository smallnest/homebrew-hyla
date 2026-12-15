cask "hyla" do
  version "3.47.0"
  sha256 arm:   "04a62cee72594bb6f92430dcc7445128f05ab02e13b855d3390b138f76f7cac0",
         intel: "2498b1d279369f5874627647cab47ddd4ed3758902ec2ec65943467402515b63"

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
