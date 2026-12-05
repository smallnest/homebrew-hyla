cask "hyla" do
  version "3.37.5"
  sha256 arm:   "6470116b4d94571b2b9c5b7ea1ce04b7467a446fa0949fbc4d06f8778c9db22b",
         intel: "40cd610a8105f15af9b3b96d4dbe4f87134600ae27743b6ea9dc2bfb79faa4d2"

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
