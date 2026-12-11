cask "littlenotebucket" do
  version "1.0.0"
  sha256 "b4bdee50e6021e54466f2708f3b9c3b23f6fb04baae71812e14ed35445c670a6"

  url "https://github.com/MacBachi/LittleNoteBucket/releases/download/v#{version}/LittleNoteBucket.zip"
  name "LittleNoteBucket"
  desc "Plain-text scratchpad with tabs that keeps nothing on disk"
  homepage "https://github.com/MacBachi/LittleNoteBucket"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "LittleNoteBucket.app"

  zap trash: [
    "~/Library/Preferences/io.github.macbachi.littlenotebucket.plist",
    "~/Library/Saved Application State/io.github.macbachi.littlenotebucket.savedState",
  ]
end
