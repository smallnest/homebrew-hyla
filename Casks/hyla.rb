cask "hyla" do
  version "3.37.0"
  sha256 arm:   "2cf729de071dfc7d0ce7022998b9f2a30a5f4b2d13c72ce0c7b3866be43d0b8c",
         intel: "96a39c6db3de445f177772a459fa0935bf4b8276236ef3c408447d1a748d2241"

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
