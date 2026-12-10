class NeovimBin < Formula
  desc "Prebuilt Neovim binary"
  homepage "https://neovim.io"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-macos-arm64.tar.gz"
      sha256 "e7370c530d093f0e3091fb49a0251f541bfa2dcadc09f39acc78521e0f011c47"
    else
      url "https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-macos-x86_64.tar.gz"
      sha256 "3762e9267659514fd361f3bed754be47ac28b416c4fa83098c88ff2a286eee79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-arm64.tar.gz"
      sha256 "2b7008f7f7dbf794b5d9e9a21422d629b4e46df98954b67eca1e0700c21f98b8"
    else
      url "https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz"
      sha256 "c5729f72f4e1928b5a986237f6b9e0751471724734389c3d6110dab857a805a0"
    end
  end

  conflicts_with "neovim", because: "neovim also ships neovim binary"

  def install
    chmod 0755, "bin/nvim"

    libexec.install "bin", "lib", "share"
    bin.install_symlink libexec/"bin/nvim"
  end

  test do
    assert_path_exists bin/"nvim"
  end
end
