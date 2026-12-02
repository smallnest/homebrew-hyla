cask "hyla" do
  version "3.36.0"
  sha256 arm:   "d54aa92fb4657ea534d7bbce5d7fa1f654a893c99ba1c0b7a64909404bb282aa",
         intel: "0be056ee289f614a0cb85f77a274df4d8959104d0cec32197e822f77b7f32982"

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
