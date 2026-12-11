cask "hyla" do
  version "3.43.0"
  sha256 arm:   "ccae3b1bfc0f54b1913e7ee308d4759a3e13b35e755b87f871a3b2c87a4e038c",
         intel: "e4fdd93c14d365d41529a97a4b18e748e899a7884fd84ce897602be5596e6f56"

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
