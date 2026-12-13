cask "hyla" do
  version "3.45.0"
  sha256 arm:   "6dec0ca9b56b1f2ec4a60ba7df68414ef8def32e2b35426d68a92d44b7c2a514",
         intel: "4766714bf1004f574c36122b847ee1c4586451e94434caeaecaff658eecc0027"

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
