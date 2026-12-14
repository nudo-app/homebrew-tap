class Nudo < Formula
  desc "nudo, a to-do list that lives where you work: one per repo or directory, from the terminal and for AI agents."
  homepage "https://github.com/nudo-app/nudo"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "ae9f07ff1b8a2fbd1c2b09282da250014da653688646fa7f420e9c301bcff6a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "fa33e96cf986d4f0c3f31e62f8e609b2761b55f93af954c5abc9627a8fefd7d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1b518769e18983bb72022857ab1fb1b25d450391e6590ca97a5423d1a28bab9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.2.0/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f0d350a7b4e8ca3edc41db8cb9639f248b5a091a5ac81f562e2aaa7ab4ff101b"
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
