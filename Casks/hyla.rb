cask "hyla" do
  version "3.37.1"
  sha256 arm:   "722364f87941e4a5b5173858a864e9b3819d616d45a0bbf974971d0651ee16cd",
         intel: "c496e15e87583faec3b32a3f0e701796bf5fe2d6e26830c52ca2af3d703599a0"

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
