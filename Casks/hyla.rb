cask "hyla" do
  version "3.28.4"
  sha256 arm:   "1c233c4aea499f061b4a912b0c6b7241fa03ea30e2ecc5500a496d32231baea1",
         intel: "821fa21fa67c875023de1731d6d087dea68e14ea3bf11d09050aecf29ae90abe"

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
