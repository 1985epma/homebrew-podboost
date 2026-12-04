cask "podboost" do
  version "1.0.0"
  sha256 "3395dfe9f44df3c1fd7e697d4e88865981794d23003b5109d987f02640b7f290"

  url "https://github.com/1985epma/podboost/releases/download/v#{version}/PodBoost-#{version}.zip"
  name "PodBoost"
  desc "AirPods companion with battery, noise control, EQ and audio sharing"
  homepage "https://github.com/1985epma/podboost"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PodBoost.app"

  # PodBoost isn't notarized, so Gatekeeper would block every launch of the
  # downloaded app. Drop the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/PodBoost.app"]
  end

  zap trash: "~/Library/Application Support/PodBoost"

  caveats <<~EOS
    PodBoost isn't notarized by Apple; this cask removes the download
    quarantine so macOS lets it open. Requires macOS 14.2 or later.
  EOS
end
