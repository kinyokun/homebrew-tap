cask "sift-cn" do
  version "0.11.0"
  sha256 "2063ee9dbc31f8163f74b2bf847bab3e25f1b09b888b3926ec383629522c75c9"

  url "https://ghfast.top/https://github.com/kinyokun/sift/releases/download/v#{version}/Sift_#{version}_universal.dmg"
  name "Sift"
  desc "Fast photo culling for JPEG, HEIF and RAW (China mirror)"
  homepage "https://github.com/kinyokun/sift"

  auto_updates true
  conflicts_with cask: "sift"
  depends_on macos: :big_sur

  app "Sift.app"

  zap trash: [
    "~/Library/Application Support/app.sift.culler",
    "~/Library/Caches/app.sift.culler",
    "~/Library/Preferences/app.sift.culler.plist",
    "~/Library/Saved Application State/app.sift.culler.savedState",
  ]
end
