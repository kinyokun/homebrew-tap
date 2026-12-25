cask "sift" do
  version "0.21.0"
  sha256 "208232dea50a064d435f3815ac884f14d79783c24205d502ffb37794cb2e1450"

  url "https://github.com/kinyokun/sift/releases/download/v#{version}/Sift_#{version}_universal.dmg"
  name "Sift"
  desc "Fast photo culling for JPEG, HEIF and RAW"
  homepage "https://github.com/kinyokun/sift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "sift-cn"
  depends_on macos: :big_sur

  app "Sift.app"

  zap trash: [
    "~/Library/Application Support/app.sift.culler",
    "~/Library/Caches/app.sift.culler",
    "~/Library/Preferences/app.sift.culler.plist",
    "~/Library/Saved Application State/app.sift.culler.savedState",
  ]
end
