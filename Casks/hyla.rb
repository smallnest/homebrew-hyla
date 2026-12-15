cask "hyla" do
  version "3.48.0"
  sha256 arm:   "9d6277cd0501d5482e63d5562dafb3f4584e2fa86f92eaded51f3502fed59479",
         intel: "0a3ac99e0e1e75f3e4a0379c49a0a7e65f1b61f3503f7822e2fc747812b59db8"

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
