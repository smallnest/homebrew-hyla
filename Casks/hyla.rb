cask "hyla" do
  version "3.34.0"
  sha256 arm:   "847a373ec2dcb95be3b1e8ae17b55a59eb03fa1f496bc631cea95cf5db674295",
         intel: "cbea0ea6d2360b8fa0e013d8927cdfade7ef8e7400ce890ea812a0a2d78057cd"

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
