import Cocoa
import CoreAudio

// Tells whether Claude is using the microphone (dictation or voice mode).
// It only asks Core Audio which processes have an input running: nothing is recorded or read,
// so macOS asks for no microphone permission. Needs macOS 14; older systems just report false.

enum MicWatcher {
    /// True while a Claude process (desktop app, Claude Code, or something one of them started)
    /// is taking input from a microphone. Other apps, including "Hey Siri", don't count.
    static func claudeIsListening(sessionPids: Set<pid_t>) -> Bool {
        let system = AudioObjectID(kAudioObjectSystemObject)
        var address = global(kAudioHardwarePropertyProcessObjectList)
        var size: UInt32 = 0
        guard AudioObjectGetPropertyDataSize(system, &address, 0, nil, &size) == noErr, size > 0 else { return false }
        var processes = [AudioObjectID](repeating: 0, count: Int(size) / MemoryLayout<AudioObjectID>.size)
        guard AudioObjectGetPropertyData(system, &address, 0, nil, &size, &processes) == noErr else { return false }

        return processes.prefix(Int(size) / MemoryLayout<AudioObjectID>.size).contains { process in
            guard number(process, kAudioProcessPropertyIsRunningInput) != 0 else { return false }
            return isClaude(pid_t(bitPattern: number(process, kAudioProcessPropertyPID)), sessionPids: sessionPids)
        }
    }

    /// Checks the process and its ancestors, so a recorder started by Claude Code counts too.
    private static func isClaude(_ pid: pid_t, sessionPids: Set<pid_t>) -> Bool {
        var p = pid
        for _ in 0..<20 where p > 1 {
            if sessionPids.contains(p) { return true }
            if NSRunningApplication(processIdentifier: p)?.bundleIdentifier?.hasPrefix("com.anthropic.") == true { return true }
            var buffer = [CChar](repeating: 0, count: 4096)
            if proc_pidpath(p, &buffer, UInt32(buffer.count)) > 0 {
                let path = String(cString: buffer)
                // The Claude Code binary (".../claude" or ".../claude/versions/2.x") and the desktop app.
                if path.hasSuffix("/claude") || path.contains("/claude/versions/") || path.contains("/Claude.app/") { return true }
            }
            p = StatusModel.parentPid(p)
        }
        return false
    }

    private static func global(_ selector: AudioObjectPropertySelector) -> AudioObjectPropertyAddress {
        AudioObjectPropertyAddress(mSelector: selector, mScope: kAudioObjectPropertyScopeGlobal,
                                   mElement: kAudioObjectPropertyElementMain)
    }

    private static func number(_ object: AudioObjectID, _ selector: AudioObjectPropertySelector) -> UInt32 {
        var address = global(selector)
        var value: UInt32 = 0
        var size = UInt32(MemoryLayout<UInt32>.size)
        return AudioObjectGetPropertyData(object, &address, 0, nil, &size, &value) == noErr ? value : 0
    }
}
