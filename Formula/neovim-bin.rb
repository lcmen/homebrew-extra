class NeovimBin < Formula
  desc "Prebuilt Neovim binary"
  homepage "https://neovim.io"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-macos-arm64.tar.gz"
      sha256 "465d836c7a5bf950f026c4f2debc4764f5699a26e56f431da098bcbbfeab2c70"
    else
      url "https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-macos-x86_64.tar.gz"
      sha256 "1a50e1483158dd5a12e7ebdbdef194848950e25589e948ddfa00ec02fd49c7b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-linux-arm64.tar.gz"
      sha256 "30a7b798b35426f6d3197c6b780f6f3860125c14f8cc12d10df1d43e60aee4eb"
    else
      url "https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-linux-x86_64.tar.gz"
      sha256 "bb488a65a18b75c4bf35f128ac91b962eab845ba0e89685f33609b70f6090a12"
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
