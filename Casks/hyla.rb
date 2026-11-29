cask "hyla" do
  version "3.29.0"
  sha256 arm:   "4f2829602647e077cb0b651f763d204aebe618596dbb8d5c2ddb4f1b046f4a14",
         intel: "15485cbc4e733eba56b92d58a7bb23d91d1a8ece756daf08436a7e5e1b1dd7de"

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
