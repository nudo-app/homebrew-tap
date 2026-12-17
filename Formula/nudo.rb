class Nudo < Formula
  desc "nudo, a to-do list that lives where you work: one per repo or directory, from the terminal and for AI agents."
  homepage "https://github.com/nudo-app/nudo"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "e109d198565fb47c2777411a12760e388464da69632b470787a7478d229bba14"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "195f8833e70841ea5dbf3d6b2820c1744c98915586c7d483e64ea36e871b1849"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "551ace3b9a877591f154da5829865c5742fc156ce56924a721860dd9a138721c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.0/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "33b869191c068bd01bd5cdf6d03de38713c9899cd2374f31f081b16f790e1504"
    end
  end
  license "AGPL-3.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "nudo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudo"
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
