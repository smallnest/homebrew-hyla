cask "hyla" do
  version "3.54.0"
  sha256 arm:   "2ba1d60d2cc57a06d9f9e484e63542a731f6ef0b7da55af9dd9ed95f871072ae",
         intel: "325b57003b3d0e483475c835714ea17a0014abb5e5395cd34deec2ceafe1596b"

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
