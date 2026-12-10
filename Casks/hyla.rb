cask "hyla" do
  version "3.42.0"
  sha256 arm:   "dc78239768db1c95e5dd46f96654ad670c9fa1514f377b1ce0e0a35290931f2e",
         intel: "332f09cb3258d9f9ed994c320efd8a5cbcaa5fc97d0cc25fd5fdddad67b4bcc7"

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
