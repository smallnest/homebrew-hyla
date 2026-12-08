cask "hyla" do
  version "3.38.0"
  sha256 arm:   "318db6c805380aa33714fec6509571c4c6e77118f25d45e3bd8b59212f61a96c",
         intel: "e6157f4d8e030fa4a79bbbfd6623b74cd8e9e541db90c9ed4dc5fd52e25034af"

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
