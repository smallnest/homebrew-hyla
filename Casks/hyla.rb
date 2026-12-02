cask "hyla" do
  version "3.33.0"
  sha256 arm:   "8dd6dee0fcf784642c374bc5f3ed817ee87e7c26d391362ed656ba81031f19c6",
         intel: "fd9e76a9e1561cbacb0141d2e93c8134b8e208f0788a2013ddfa0c54d654a9af"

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
