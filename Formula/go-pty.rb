class GoPty < Formula
  desc "Terminal multiplexer for Go applications"
  homepage "https://github.com/lcmen/go-pty"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lcmen/go-pty/releases/download/v0.3.3/go-pty-darwin-arm64"
      sha256 "60000fcd5384cd21b21cde75ff00924750c4602b61e0c7147b8d4737df56c84b"
    else
      url "https://github.com/lcmen/go-pty/releases/download/v0.3.3/go-pty-darwin-amd64"
      sha256 "9ccaf42b45e7fdb15017f93c58e352222c953730d3073dc78244c7008ba8d5ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lcmen/go-pty/releases/download/v0.3.3/go-pty-linux-arm64"
      sha256 "97397493a071dd1fbea0fb2bddd2df1b493954474c0165c8e31305fe4ed0a1ee"
    else
      url "https://github.com/lcmen/go-pty/releases/download/v0.3.3/go-pty-linux-amd64"
      sha256 "1a270253e68308340c658ba99a00d5e85db25ec45bf0b7c104368e89788530ed"
    end
  end

  def install
    asset_name = Dir["go-pty-*"].first

    chmod 0755, asset_name
    bin.install asset_name => "go-pty"
  end

  test do
    assert_path_exists bin/"go-pty"
  end
end
