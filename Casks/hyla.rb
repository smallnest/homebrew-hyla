cask "hyla" do
  version "3.39.0"
  sha256 arm:   "482cb202570efd8819c1b53370c3d3cf3b11e4f5a1dff7a0e2938d48abc20fb8",
         intel: "e588c246f595207eb7af7ff394cbf57a3d7f0e78ff32e7d79d0d1742a25f3d96"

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
