cask "hyla" do
  version "3.28.3"
  sha256 arm:   "ea12c54fbf93bec300e92ad7a7435c7cff472727b77418e8051e48043f118e67",
         intel: "168f1e69c6edd5f58b4b52aef84c6b58cf010a78b5d014453bfacafc20ddf977"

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
