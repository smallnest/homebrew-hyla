cask "hyla" do
  version "3.28.2"
  sha256 arm:   "183596dab9857b195aa1657f41970d2fdf7fce2fb1d067690d669ca0ccb02ebc",
         intel: "21edc4e132e08bfd329375483b4a23df7bcbd09ab9a652d070408adbc8c17ef4"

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
