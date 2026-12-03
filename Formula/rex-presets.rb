class RexPresets < Formula
  desc "Reusable Lua presets for the Rex terminal multiplexer"
  homepage "https://github.com/nicolaair/rex-presets"
  url "https://github.com/nicolaair/rex-presets/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "01ad74604ccf99e4d2a4dacad9b8557d898a06b12c88e90818fb461b103cf54a"
  license "MIT"

  def install
    pkgshare.install "rex_presets"
    pkgshare.install "rex_presets.lua"
    bin.install "bin/rex-presets-tracker"
    bin.install "bin/rex-presets"
  end

  service do
    run [opt_bin/"rex-presets-tracker"]
    keep_alive true
    log_path var/"log/rex-presets-tracker.log"
    error_log_path var/"log/rex-presets-tracker.log"
  end

  def caveats
    text = <<~EOS
      Enable presets with `rex-presets add agents typography`.
      Run `rex-presets list` to see available presets and groups.

      For unseen-first `alt+cmd+.`, run: brew services start rex-presets
      Run the tracker on the same machine and as the same user as the Rex server
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux the service is a systemd user unit; to keep it running while you are logged out, run: loginctl enable-linger $USER
      EOS
    end
    text
  end

  test do
    assert_path_exists pkgshare/"rex_presets.lua"
    assert_path_exists pkgshare/"rex_presets/lib/client.lua"
    assert_path_exists pkgshare/"rex_presets/scripts/attention_tracker.lua"
    assert_predicate bin/"rex-presets-tracker", :executable?
    assert_predicate bin/"rex-presets", :executable?
    system bin/"rex-presets", "list"
  end
end
