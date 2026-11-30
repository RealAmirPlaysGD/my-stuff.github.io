import SwiftUI

@main
struct CART3RJailbreakApp: App {
    var body: some Scene {
        WindowGroup {
            CommandCenterView()
                .preferredColorScheme(.dark)
        }
    }
}

enum CenterSection: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case commands = "Command Directory"
    case lab = "Code Lab"
    case tools = "Development Tools"
    case security = "Security Center"
    case terms = "Terms of Service"
    case settings = "Settings"
    case about = "About"

    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .dashboard: "square.grid.2x2.fill"
        case .commands: "terminal.fill"
        case .lab: "chevron.left.forwardslash.chevron.right"
        case .tools: "wrench.and.screwdriver.fill"
        case .security: "lock.shield.fill"
        case .terms: "doc.text.fill"
        case .settings: "slider.horizontal.3"
        case .about: "info.circle.fill"
        }
    }
}

struct CommandCenterView: View {
    @State private var selection: CenterSection = .dashboard
    @State private var command = ""
    @State private var output = "SYSTEM READY — Select a command or tool to begin."
    @State private var accentGlow = true
    @State private var compactMode = false

    private let lime = Color(red: 0.68, green: 1.0, blue: 0.12)
    private let green = Color(red: 0.08, green: 0.35, blue: 0.18)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            NavigationSplitView {
                List(selection: $selection) {
                    Section("COMMAND CENTER") {
                        ForEach(CenterSection.allCases) { item in
                            Label(item.rawValue, systemImage: item.symbol)
                                .tag(item)
                                .foregroundStyle(selection == item ? lime : .white)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.black)
                .navigationTitle("CART3R")
                .navigationBarTitleDisplayMode(.large)
            } detail: {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        header
                        sectionContent
                    }
                    .padding(compactMode ? 14 : 20)
                    .frame(maxWidth: 900)
                    .frame(maxWidth: .infinity)
                }
                .background(Color.black)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Text("v1.0.0")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(lime)
                    }
                }
            }
            .tint(lime)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Circle().fill(lime).frame(width: 8, height: 8)
                    .shadow(color: lime, radius: accentGlow ? 8 : 0)
                Text("SYSTEM ONLINE")
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                    .tracking(2)
                    .foregroundStyle(lime)
                Spacer()
                Text("IOS / IPADOS")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.gray)
            }
            Text("CART3R.JAILBREAK")
                .font(.system(size: 30, weight: .black, design: .rounded))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.7)
                .lineLimit(1)
            Text(selection.rawValue.uppercased())
                .font(.system(.caption, design: .monospaced, weight: .semibold))
                .tracking(2)
                .foregroundStyle(lime)
        }
        .padding(18)
        .background(LinearGradient(colors: [green.opacity(0.48), Color.black], startPoint: .topLeading, endPoint: .bottomTrailing))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(lime.opacity(0.7), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    @ViewBuilder
    private var sectionContent: some View {
        switch selection {
        case .dashboard:
            dashboard
        case .commands:
            commandDirectory
        case .lab:
            tileSection("CODE LAB", items: ["Python", "JavaScript", "HTML / CSS", "C#", "Unity", "Android Development", "API Development", "Project Architecture", "iOS Development"])
        case .tools:
            tileSection("DEVELOPMENT TOOLS", items: ["Code Generator", "Bug Analyzer", "UI Architect", "File Planner", "Performance Analyzer", "Documentation Writer"])
        case .security:
            tileSection("SECURITY CENTER", items: ["Secure Coding", "Permission Reviews", "Input Validation", "Dependency Auditing", "Privacy Protection", "Authorized Security Testing"])
        case .terms:
            infoSection("TERMS OF SERVICE", entries: [
                ("Authorized use", "Use development and testing tools only on systems and projects you own or have permission to assess."),
                ("Privacy", "Avoid sharing secrets, credentials, personal records, or private keys in prompts or project files."),
                ("Responsible development", "Build reliable software, respect platform rules, and test changes safely."),
                ("Intellectual property", "Use code, assets, and dependencies in accordance with their licenses."),
                ("Liability", "Review, test, and understand generated code before deploying it.")
            ])
        case .settings:
            VStack(spacing: 12) {
                Toggle("Neon glow", isOn: $accentGlow).tint(lime)
                Toggle("Compact layout", isOn: $compactMode).tint(lime)
                actionCard("Reset selections", detail: "Return to dashboard and clear the command field") {
                    command = ""
                    output = "SETTINGS RESET — SYSTEM READY."
                    selection = .dashboard
                }
            }
            .panel()
        case .about:
            infoSection("ABOUT CART3R.JAILBREAK", entries: [
                ("Purpose", "A developer command center for planning, writing, reviewing, and understanding software."),
                ("Version", "1.0.0 — Native SwiftUI starter"),
                ("Platforms", "iPhone and iPad"),
                ("Technology", "SwiftUI, Swift, and native Apple interface components")
            ])
        }
    }

    private var dashboard: some View {
        VStack(spacing: 14) {
            HStack(spacing: 12) {
                statCard("STATUS", value: "ONLINE", symbol: "checkmark.circle.fill")
                statCard("VERSION", value: "1.0.0", symbol: "number")
                statCard("PLATFORM", value: "APPLE", symbol: "apple.logo")
            }
            VStack(alignment: .leading, spacing: 12) {
                Text("QUICK ACCESS").sectionLabel(lime)
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    quickButton("Write code", symbol: "curlybraces", target: .lab)
                    quickButton("Debug project", symbol: "ladybug.fill", target: .tools)
                    quickButton("Security review", symbol: "lock.shield.fill", target: .security)
                    quickButton("Commands", symbol: "terminal.fill", target: .commands)
                }
            }.panel()
            VStack(alignment: .leading, spacing: 10) {
                Text("COMMAND CONSOLE").sectionLabel(lime)
                HStack {
                    TextField("/help", text: $command)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .font(.system(.body, design: .monospaced))
                        .padding(12)
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    Button("RUN") { runCommand() }
                        .font(.system(.caption, design: .monospaced, weight: .bold))
                        .padding(.horizontal, 14).padding(.vertical, 12)
                        .background(lime).foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                Text(output)
                    .font(.system(.footnote, design: .monospaced))
                    .foregroundStyle(lime.opacity(0.9))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }.panel()
        }
    }

    private var commandDirectory: some View {
        VStack(spacing: 10) {
            ForEach(["/help", "/menu", "/code", "/debug", "/explain", "/optimize", "/review", "/build", "/status", "/reset"], id: \.self) { item in
                actionCard(item, detail: commandDescription(item)) {
                    command = item
                    runCommand()
                }
            }
            Text(output).font(.system(.footnote, design: .monospaced)).foregroundStyle(lime).frame(maxWidth: .infinity, alignment: .leading).panel()
        }
    }

    private func tileSection(_ title: String, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).sectionLabel(lime)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(items, id: \.self) { item in
                    Button {
                        output = "\(item.uppercased()) SELECTED — Describe your project to begin."
                    } label: {
                        VStack(alignment: .leading, spacing: 10) {
                            Image(systemName: "terminal").foregroundStyle(lime)
                            Text(item).font(.system(.subheadline, weight: .semibold)).foregroundStyle(.white)
                            Text("OPEN WORKSPACE").font(.system(.caption2, design: .monospaced)).foregroundStyle(lime.opacity(0.75))
                        }
                        .frame(maxWidth: .infinity, minHeight: 86, alignment: .leading)
                        .padding(14)
                        .background(Color(red: 0.035, green: 0.09, blue: 0.045))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(lime.opacity(0.35)))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }.buttonStyle(.plain)
                }
            }
            Text(output).font(.system(.footnote, design: .monospaced)).foregroundStyle(lime).panel()
        }
    }

    private func infoSection(_ title: String, entries: [(String, String)]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).sectionLabel(lime)
            ForEach(entries, id: \.0) { item in
                VStack(alignment: .leading, spacing: 5) {
                    Text(item.0.uppercased()).font(.system(.caption, design: .monospaced, weight: .bold)).foregroundStyle(lime)
                    Text(item.1).font(.subheadline).foregroundStyle(.white.opacity(0.85))
                }.frame(maxWidth: .infinity, alignment: .leading).panel()
            }
        }
    }

    private func statCard(_ title: String, value: String, symbol: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: symbol).foregroundStyle(lime)
            Text(title).font(.system(.caption2, design: .monospaced)).foregroundStyle(.gray)
            Text(value).font(.system(.caption, design: .monospaced, weight: .bold)).foregroundStyle(.white).lineLimit(1).minimumScaleFactor(0.7)
        }.frame(maxWidth: .infinity, alignment: .leading).panel()
    }

    private func quickButton(_ title: String, symbol: String, target: CenterSection) -> some View {
        Button { selection = target } label: {
            Label(title, systemImage: symbol)
                .font(.system(.subheadline, weight: .semibold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(13)
                .background(Color.white.opacity(0.05))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }.buttonStyle(.plain)
    }

    private func actionCard(_ title: String, detail: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.system(.subheadline, design: .monospaced, weight: .bold)).foregroundStyle(lime)
                    Text(detail).font(.caption).foregroundStyle(.gray)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(lime)
            }.padding(14).background(Color.white.opacity(0.045)).overlay(RoundedRectangle(cornerRadius: 12).stroke(lime.opacity(0.28))).clipShape(RoundedRectangle(cornerRadius: 12))
        }.buttonStyle(.plain)
    }

    private func commandDescription(_ command: String) -> String {
        switch command {
        case "/help": "Show available commands"
        case "/menu": "Open command center sections"
        case "/code": "Start a coding task"
        case "/debug": "Investigate an error"
        case "/explain": "Explain code or a concept"
        case "/optimize": "Improve performance and clarity"
        case "/review": "Review code quality and risks"
        case "/build": "Plan a complete project"
        case "/status": "Show system status"
        default: "Reset console selections"
        }
    }

    private func runCommand() {
        let value = command.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        switch value {
        case "/help": output = "COMMANDS: /menu /code /debug /explain /optimize /review /build /status /reset"
        case "/menu": selection = .dashboard; output = "MENU OPEN — DASHBOARD"
        case "/code": selection = .lab; output = "CODE LAB OPEN — Choose a development platform."
        case "/debug": selection = .tools; output = "DEBUG MODE — Paste the error and relevant code."
        case "/explain": output = "EXPLAIN MODE — Paste code or describe the concept."
        case "/optimize": output = "OPTIMIZE MODE — Provide code and performance goals."
        case "/review": selection = .security; output = "REVIEW MODE — Provide code and intended use."
        case "/build": selection = .lab; output = "BUILD MODE — Define platform, features, and constraints."
        case "/status": output = "SYSTEM ONLINE | VERSION 1.0.0 | IOS / IPADOS"
        case "/reset": command = ""; output = "CONSOLE RESET — SYSTEM READY."
        default: output = "UNKNOWN COMMAND — Type /help for the command list."
        }
    }
}

private extension View {
    func panel() -> some View {
        padding(15)
            .background(Color(red: 0.035, green: 0.075, blue: 0.04))
            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color(red: 0.55, green: 0.9, blue: 0.12).opacity(0.42), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    func sectionLabel(_ color: Color) -> some View {
        font(.system(.caption, design: .monospaced, weight: .bold))
            .tracking(2)
            .foregroundStyle(color)
    }
}
