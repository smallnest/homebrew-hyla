cask "hyla" do
  version "3.31.1"
  sha256 arm:   "080c7f04616afeb9a6abe59c80337b0aae6d162247ea36b1e9b44c2a77639098",
         intel: "783291ca4c2bd7e9fdbb3f7a52d642c39b1f783e3e56b594249aa198444e4d74"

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
