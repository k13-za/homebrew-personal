cask "muffon" do
  version "2.3.0"

  name "muffon"
  desc "A music streaming client
        for desktop, which helps you listen to, discover
        and organize music in an advanced way"
  homepage "https://muffon.netlify.app"

  livecheck do
    url "https://github.com/staniel359/muffon/releases/latest"
    strategy :github_latest
  end

  on_arm do
    sha256 "10426fa083ace5202410290cc9b93a895b78a22704c7fc24f5d50d096a572c82"
    url "https://github.com/staniel359/muffon/releases/download/v#{version}/muffon-#{version}-mac-arm64.dmg"
  end

  on_intel do
    sha256 "25de8451046a9648482fbe6ebf58c0ffa9b8143d2b3cfe8012d9543113d69ad2"
    url "https://github.com/staniel359/muffon/releases/download/v#{version}/muffon-#{version}-mac-x64.dmg"
  end

  app "muffon.app"

  uninstall quit: "dev.thesolog.muffon"

  # Documentation: https://docs.brew.sh/Cask-Cookbook#stanza-zap
  zap trash: [
    "~/Library/Application Support/Muffon",
    "~/Library/Caches/dev.thesolog.muffon",
    "~/Library/Preferences/dev.thesolog.muffon.plist",
    "~/Library/Saved Application State/dev.thesolog.muffon.savedState",
  ]
end
