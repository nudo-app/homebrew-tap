class Nudo < Formula
  desc "nudo, a to-do list that lives where you work: one per repo or directory, from the terminal and for AI agents."
  homepage "https://github.com/nudo-app/nudo"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.1/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "0a4a4f1dc4dc47e486392ca2ef3bd9d1fa97cd154e5aade9dd5aada2a5c87154"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.1/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "8302b80b0aa65aa17e54bd265058db26e5d2d244a138f39e212ec6444250d0b6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.1/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e608dce82abf1f0e00ec9ea81714d1c1fb684ec8af101f8c0db64adc89e8fbb8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.1/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "69de58ae00d23321e478e4ec78b0c8b4a250a6362ddebe6681aa113dd95ac75c"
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
