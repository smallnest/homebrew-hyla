cask "hyla" do
  version "3.51.0"
  sha256 arm:   "3f9b0fd79d200c301027827a557abef0cbbc3a1a0fef1cc8c80dba5ea3281b39",
         intel: "f785d1f7bd12025c8b181f5d1247c3ec47958b88484d1f4b173107713fac0d86"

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
