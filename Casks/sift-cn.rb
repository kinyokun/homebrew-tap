cask "sift-cn" do
  version "0.22.1"
  sha256 "a7eabdc58e1b4507e68a20cec557d8c9f601dd5f130c3076d710a4b94c6de4e0"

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
