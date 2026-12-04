cask "podboost" do
  version "1.0.0"
  sha256 "3395dfe9f44df3c1fd7e697d4e88865981794d23003b5109d987f02640b7f290"

  url "https://github.com/1985epma/podboost/releases/download/v#{version}/PodBoost-#{version}.zip"
  name "PodBoost"
  desc "AirPods companion with battery, noise control, EQ, audio sharing and firmware checks"
  homepage "https://github.com/1985epma/podboost"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "PodBoost.app"

  zap trash: "~/Library/Application Support/PodBoost"

  caveats <<~EOS
    PodBoost is not notarized by Apple, so macOS blocks the first launch.
    Open System Settings › Privacy & Security and click "Open Anyway".
    Requires macOS 14.2 or later.
  EOS
end
