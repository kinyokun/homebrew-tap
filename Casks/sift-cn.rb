cask "sift-cn" do
  version "0.20.0"
  sha256 "b62b89d1c7c2c949d87af6fe260aed752a5bdf6725edc7698452e1e84d377c89"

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
