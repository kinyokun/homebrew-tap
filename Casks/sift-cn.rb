cask "sift-cn" do
  version "0.8.0"
  sha256 "428ce0515b6a12f6f9932f3b7c8c3f74968c8cce770fbbc190b44e50b4fb485f"

  url "https://ghfast.top/https://github.com/kinyokun/sift/releases/download/v#{version}/Sift_#{version}_universal.dmg", verified: "ghfast.top/"
  name "Sift"
  desc "Fast photo culling for JPEG, HEIF and RAW (China mirror)"
  homepage "https://github.com/kinyokun/sift"

  auto_updates true
  conflicts_with cask: "sift"
  depends_on macos: ">= :big_sur"

  app "Sift.app"

  zap trash: [
    "~/Library/Application Support/app.sift.culler",
    "~/Library/Caches/app.sift.culler",
    "~/Library/Preferences/app.sift.culler.plist",
    "~/Library/Saved Application State/app.sift.culler.savedState",
  ]
end
