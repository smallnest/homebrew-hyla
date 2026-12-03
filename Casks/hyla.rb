cask "hyla" do
  version "3.37.4"
  sha256 arm:   "e6cc0c7e08bd95e73a46f1a996b0b4a65610d000a1a3e78191c697e995f18d9e",
         intel: "c633add8481cc0da4286b279b4a633a778b7839a62082ea4deb9bda5ea936a4e"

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
