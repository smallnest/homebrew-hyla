cask "hyla" do
  version "3.42.2"
  sha256 arm:   "9a46c75ad3661600ba677716ad59880b4545ec30f4208d65edb0471f9d7647fe",
         intel: "a51d5cb42ac13988c9b4b61a62f12f86df15ce3b3311c3c7950f0418e9c8654d"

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
