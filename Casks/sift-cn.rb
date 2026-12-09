cask "sift-cn" do
  version "0.15.0"
  sha256 "aacc2c09ec66fc23ae0e404ab051c6e02b628cee0d8c4be7a3320af132a7222a"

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
