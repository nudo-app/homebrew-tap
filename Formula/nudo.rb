class Nudo < Formula
  desc "Task management for people, agents and software factories: a CLI, a terminal UI and a self-hosted server."
  homepage "https://github.com/nudo-app/nudo"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "804efb4774ae80bbe877ebaa442c027f25d5ffc31c2ab67345c87fc096341a2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "7caa0fc5d1eccce820859431c158aec7dfad8af0f24e1b8c50f87769908c5262"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c2820aa019328903efc5523165865feed8c017a77f6aa96d05a2cdefc1e214fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "87b22dbcf9d90934fdbe505724a4a2bf6a74606590b9162596efd1d4dab9fde2"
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
