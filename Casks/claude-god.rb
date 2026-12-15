cask 'claude-god' do
  version '2.30.1'
  sha256 '8733b720d265e7b33bd4a103f7a2bf063422f49cee14ab232897e3e7bc37a76f'

  url "https://github.com/Lcharvol/Claude-God/releases/download/v#{version}/ClaudeGod.dmg"
  name 'Claude God'
  desc 'Monitor your Claude AI usage from the macOS menu bar'
  homepage 'https://github.com/Lcharvol/Claude-God'

  depends_on macos: :ventura

  app 'Claude God.app'

  postflight_steps do
    run '/usr/bin/xattr', args: ['-cr', '{{appdir}}/Claude God.app']
  end

  zap trash: [
    '~/Library/Preferences/com.lcharvol.claude-god.plist'
  ]
end
