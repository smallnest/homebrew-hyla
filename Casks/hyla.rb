cask "hyla" do
  version "3.40.0"
  sha256 arm:   "b1f0ed812087efaed27d88733b10415c3fd365e66086080b716060c73f583a1a",
         intel: "27d252a977495fa7e0f56069bf4648057eb83d0f9dafca512924c7747765019a"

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
