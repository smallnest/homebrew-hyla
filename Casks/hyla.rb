cask "hyla" do
  version "3.33.1"
  sha256 arm:   "556f0ba8882b28523e8a1f1a5af75bd85d28eae6aed2bf11063b791cadb8cbe6",
         intel: "0ae9b984ee0071887cf9bb83609e059e628714c7c1df0d4bfcd820780326aa4b"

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
