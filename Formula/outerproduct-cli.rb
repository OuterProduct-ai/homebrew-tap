class OuterproductCli < Formula
  desc "The OuterProduct Command Line Interface"
  homepage "https://outerproduct.com"
  version "0.9.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.9/outerproduct-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e52fb8d39590869d3d25fa0ef7c0b8c4382044e5fcc26f84360a4f40e7e4e1d1"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.9/outerproduct-cli-x86_64-apple-darwin.tar.gz"
      sha256 "96fd36e0e3d799b408a20db7a8ec859fb8d73c2ea05966bab5ea16b304a683c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://release.outerproduct.com/v0.9.9/outerproduct-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3eb073b7aa963efc46526d532cdc1365cd72bf3f39dd61563d3d45b24688458b"
    end
    if Hardware::CPU.intel?
      url "https://release.outerproduct.com/v0.9.9/outerproduct-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "402adf88671e6a628e3299c6c0e58a8c2baa0699557a7ce99daa6ef4352f7a40"
    end
  end
  license "LicenseRef-Proprietary"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "op"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "op"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
