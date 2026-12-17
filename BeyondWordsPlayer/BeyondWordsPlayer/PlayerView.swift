//
//  PlayerView.swift
//  BeyondWordsPlayer
//
//  Created by Nikola Hristov on 6.07.23.
//

import UIKit
import WebKit

public class PlayerView: UIView {
    
    public weak var delegate: PlayerDelegate?
    
    public var verbose = false
    
    public lazy var webViewContainer = {
        UIView()
    }()
    
    public lazy var webView = {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        let contentController = WKUserContentController()
        contentController.add(bridge, name: bridge.name)
        configuration.userContentController = contentController
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.navigationDelegate = self
        webView.scrollView.bounces = false
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.backgroundColor = .clear
        if #available(iOS 16.4, *) {
#if DEBUG
            webView.isInspectable = true
#endif
        }
#if SWIFT_PACKAGE
        guard let playerHTMLPath = Bundle.module.path(forResource: "player", ofType: "html") else {
            fatalError("player.html not found!")
        }
#else
        guard let playerHTMLPath = Bundle(for: PlayerView.self).path(forResource: "player", ofType: "html") else {
            fatalError("player.html not found!")
        }
#endif
        guard let playerHTMLPage = try? String(contentsOfFile: playerHTMLPath) else {
            fatalError("player.html could not be loaded!")
        }
        let baseURL = URL(string: "https://beyondwords.io")
        webView.loadHTMLString(playerHTMLPage, baseURL: baseURL)
        return webView;
    }()
    
    private lazy var webViewContainerHeightConstraint = {
        let heightConstraint = webViewContainer.heightAnchor.constraint(equalToConstant: 0)
        heightConstraint.isActive = true
        return heightConstraint
    }()
    
    private lazy var bridge = {
        let bridge = Bridge("PlayerViewBridge")
        bridge.delegate = self
        return bridge
    }()
    
    private let jsonEncoder = JSONEncoder()
    
    private var pendingCommands: [String] = []
    
    private var ready = false
    
    override init(frame: CGRect) {
        super.init(frame: .zero)
        commonInit()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit()
    }
    
    deinit {
        if (self.verbose) { print("BeyondWordsPlayer:deinit") }
        webView.stopLoading()
        webView.configuration.userContentController.removeScriptMessageHandler(forName: bridge.name)
    }
    
    private func commonInit() {
        if (self.verbose) { print("BeyondWordsPlayer:init") }
        
        clipsToBounds = true
        
        webViewContainer.translatesAutoresizingMaskIntoConstraints = false
        addSubview(webViewContainer)
        webViewContainer.topAnchor.constraint(equalTo: topAnchor).isActive = true
        webViewContainer.leftAnchor.constraint(equalTo: leftAnchor).isActive = true
        webViewContainer.rightAnchor.constraint(equalTo: rightAnchor).isActive = true
        
        let heightConstraint = heightAnchor.constraint(equalTo: webViewContainer.heightAnchor)
        heightConstraint.priority = .defaultLow
        heightConstraint.isActive = true
        
        webView.translatesAutoresizingMaskIntoConstraints = false
        webViewContainer.addSubview(webView)
        webView.topAnchor.constraint(equalTo: webViewContainer.topAnchor).isActive = true
        webView.leftAnchor.constraint(equalTo: webViewContainer.leftAnchor).isActive = true
        webView.rightAnchor.constraint(equalTo: webViewContainer.rightAnchor).isActive = true
        webView.bottomAnchor.constraint(equalTo: webViewContainer.bottomAnchor).isActive = true
    }
    
    private func onReady() {
        ready = true
        pendingCommands.forEach { exec($0) }
        pendingCommands.removeAll()
    }
    
    private func onResize(width: Float, height: Float) {
        webViewContainerHeightConstraint.constant = CGFloat(height)
    }
    
    private func onEvent(event: PlayerEvent, settings: PlayerSettings) {
        if (self.verbose) { print("BeyondWordsPlayer:onEvent: \(event)") }
        delegate?.player(self, onEvent: event, settings: settings)
    }
    
    private func setProp(_ name: String, value: Encodable) {
        guard let encodedValue = try? jsonEncoder.encode(value) else { return }
        guard let encodedStringValue = String(data: encodedValue, encoding: .utf8) else { return }
        exec(String(
            format: "%@ = %@",
            name,
            encodedStringValue
        ))
    }
    
    private func callFunction(_ name: String, args: Array<Encodable>) {
        guard let encodedArgs = try? args.map({ try jsonEncoder.encode($0) }) else { return }
        guard let encodedStringArgs = try? encodedArgs.map({
            guard let encodedStringArg = String(data: $0, encoding: .utf8) else { throw NSError() }
            return encodedStringArg
        }) else { return }
        exec(String(
            format: "%@(%@)",
            name,
            encodedStringArgs.joined(separator: ",")
        ))
    }
    
    private func exec(_ command: String) {
        if (!ready) {
            pendingCommands.append(command)
        } else {
            if (self.verbose) { print("BeyondWordsPlayer:exec: \(command)") }
            webView.evaluateJavaScript(command) { (result, error) in
                if let error {
                    print("BeyondWordsPlayer:error: \(error)")
                }
            }
        }
    }
}

extension PlayerView : WKNavigationDelegate {
    public func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if navigationAction.navigationType == .linkActivated,
           let url = navigationAction.request.url,
           UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
            decisionHandler(.cancel)
            return
        }
        
        decisionHandler(.allow)
    }
}

extension PlayerView : BridgeDelegate {
    func bridge(_ bridge: Bridge, didReceive message: BridgeMessage) {
        if (self.bridge != bridge) { return }
        
        switch (message.type) {
        case "ready":
            onReady()
        case "resize":
            onResize(width: message.width!, height: message.height!)
        case "event":
            onEvent(event: message.event!, settings: message.settings!)
        default:
            print("BeyondWordsPlayer:PlayerViewBridge Unknown message received \(message.type)")
        }
    }
}

extension PlayerView {
    public func load(_ playerSettings: PlayerSettings) {
        var playerSettingsCopy = playerSettings
        playerSettingsCopy.bundleIdentifier = Bundle.main.bundleIdentifier
        playerSettingsCopy.vendorIdentifier = UIDevice.current.identifierForVendor?.uuidString
        playerSettingsCopy.playbackRates = playerSettingsCopy.playbackRates ?? [0.5, 0.6, 0.7, 0.8, 0.9, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 2]
        callFunction("load", args: [playerSettingsCopy])
    }
    
    public func destroy() {
        callFunction("destroy", args: [])
    }
    
    public func setCurrentSegment(segmentMarker: String? = nil, segmentXPath: String? = nil, segmentMD5: String? = nil) {
        callFunction("setCurrentSegment", args: [segmentMarker, segmentXPath, segmentMD5])
    }
    
    public func setPlayerApiUrl(_ playerApiUrl: String) {
        setProp("player.playerApiUrl", value: playerApiUrl)
    }
    
    public func setProjectId(_ projectId: Int) {
        setProp("player.projectId", value: projectId)
    }
    
    public func setContentId(_ contentId: String) {
        setProp("player.contentId", value: contentId)
    }
    
    public func setPlaylistId(_ playlistId: Int) {
        setProp("player.playlistId", value: playlistId)
    }
    
    public func setSourceId(_ sourceId: String) {
        setProp("player.sourceId", value: sourceId)
    }
    
    public func setSourceUrl(_ sourceUrl: String) {
        setProp("player.sourceUrl", value: sourceUrl)
    }
    
    public func setAccessTier(_ accessTier: String) {
        setProp("player.accessTier", value: accessTier)
    }

    public func setSegmentLimit(_ segmentLimit: Int) {
        setProp("player.segmentLimit", value: segmentLimit)
    }
    
    public func setAuthProvider(_ authProvider: String) {
        setProp("player.authProvider", value: authProvider)
    }
    
    public func setAuthToken(_ authToken: String) {
        setProp("player.authToken", value: authToken)
    }

    public func setPlaylist(_ playlist: [PlayerSettings.Identifier]) {
        setProp("player.playlist", value: playlist)
    }
    
    public func setSummary(_ summary: Bool) {
        setProp("player.summary", value: summary)
    }
    
    public func setLoadContentAs(_ loadContentAs: [String]) {
        setProp("player.loadContentAs", value: loadContentAs)
    }
    
    public func setShowUserInterface(_ showUserInterface: Bool) {
        setProp("player.showUserInterface", value: showUserInterface)
    }
    
    public func setPlayerStyle(_ playerStyle: String) {
        callFunction("setPlayerStyle", args: [playerStyle])
    }
    
    public func setVideo(_ video: Bool) {
        setProp("player.video", value: video)
    }
    
    public func setEmbedMode(_ embedMode: String) {
        setProp("player.embedMode", value: embedMode)
    }
    
    public func setVariants(_ variants: [String]) {
        setProp("player.variants", value: variants)
    }
    
    public func setPlayerTitle(_ playerTitle: String) {
        setProp("player.playerTitle", value: playerTitle)
    }
    
    public func setTitleEnabled(_ titleEnabled: Bool) {
        setProp("player.titleEnabled", value: titleEnabled)
    }
    
    public func setCallToAction(_ callToAction: String) {
        setProp("player.callToAction", value: callToAction)
    }
    
    public func setPlayerLanguage(_ playerLanguage: String) {
        setProp("player.playerLanguage", value: playerLanguage)
    }
    
    public func setAccessCtaText(_ accessCtaText: String) {
        setProp("player.accessCtaText", value: accessCtaText)
    }
    
    public func setAccessCtaUrl(_ accessCtaUrl: String) {
        setProp("player.accessCtaUrl", value: accessCtaUrl)
    }
    
    public func setInfoText(_ infoText: String) {
        setProp("player.infoText", value: infoText)
    }
    
    public func setDisclosureText(_ disclosureText: String) {
        setProp("player.disclosureText", value: disclosureText)
    }
    
    public func setDisclosureLink(_ disclosureLink: String) {
        setProp("player.disclosureLink", value: disclosureLink)
    }
    
    public func setAgentId(_ agentId: String) {
        setProp("player.agentId", value: agentId)
    }
    
    public func setAgentName(_ agentName: String) {
        setProp("player.agentName", value: agentName)
    }
    
    public func setAgentAvatar(_ agentAvatar: String) {
        setProp("player.agentAvatar", value: agentAvatar)
    }
    
    public func setAgentColor(_ agentColor: String) {
        setProp("player.agentColor", value: agentColor)
    }
    
    public func setAgentPlaceholder(_ agentPlaceholder: String) {
        setProp("player.agentPlaceholder", value: agentPlaceholder)
    }
    
    public func setAgentCtaText(_ agentCtaText: String) {
        setProp("player.agentCtaText", value: agentCtaText)
    }
    
    public func setAgentCtaUrl(_ agentCtaUrl: String) {
        setProp("player.agentCtaUrl", value: agentCtaUrl)
    }
    
    public func setAgentQuestionsLimit(_ agentQuestionsLimit: Int) {
        setProp("player.agentQuestionsLimit", value: agentQuestionsLimit)
    }
    
    public func setAgentVoice(_ agentVoice: Bool) {
        setProp("player.agentVoice", value: agentVoice)
    }
    
    public func setAgentVoiceSecondsLimit(_ agentVoiceSecondsLimit: Int) {
        setProp("player.agentVoiceSecondsLimit", value: agentVoiceSecondsLimit)
    }
    
    public func setShortcuts(_ shortcuts: [String]) {
        setProp("player.shortcuts", value: shortcuts)
    }
    
    public func setShowAgentWithoutContent(_ showAgentWithoutContent: Bool) {
        setProp("player.showAgentWithoutContent", value: showAgentWithoutContent)
    }
    
    public func setSkipButtonStyle(_ skipButtonStyle: String) {
        setProp("player.skipButtonStyle", value: skipButtonStyle)
    }
    
    public func setPlaylistStyle(_ playlistStyle: String) {
        setProp("player.playlistStyle", value: playlistStyle)
    }
    
    public func setPlaylistToggle(_ playlistToggle: String) {
        setProp("player.playlistToggle", value: playlistToggle)
    }
    
    public func setMediaSession(_ mediaSession: String) {
        setProp("player.mediaSession", value: mediaSession)
    }
    
    public func setContent(_ content: [PlayerSettings.Content]) {
        setProp("player.content", value: content)
    }
    
    public func setContentIndex(_ contentIndex: Int) {
        setProp("player.contentIndex", value: contentIndex)
    }
    
    public func setContinuousPlaybackMode(_ continuousPlaybackMode: String) {
        setProp("player.continuousPlaybackMode", value: continuousPlaybackMode)
    }

    public func setIntrosOutros(_ introsOutros: [PlayerSettings.IntroOutro]) {
        setProp("player.introsOutros", value: introsOutros)
    }
    
    public func setIntrosOutrosIndex(_ introsOutrosIndex: Int) {
        setProp("player.introsOutrosIndex", value: introsOutrosIndex)
    }
    
    public func setOutroPlaybackMode(_ outroPlaybackMode: String) {
        setProp("player.outroPlaybackMode", value: outroPlaybackMode)
    }
    
    public func setPauseBetweenMedia(_ pauseBetweenMedia: Int) {
        setProp("player.pauseBetweenMedia", value: pauseBetweenMedia)
    }
    
    public func setAdverts(_ adverts: [PlayerSettings.Advert]) {
        setProp("player.adverts", value: adverts)
    }
    
    public func setAdvertIndex(_ advertIndex: Int) {
        setProp("player.advertIndex", value: advertIndex)
    }
    
    public func setMinDurationForMidroll(_ minDurationForMidroll: Float) {
        setProp("player.minDurationForMidroll", value: minDurationForMidroll)
    }

    public func setMinTimeUntilEndForMidroll(_ minTimeUntilEndForMidroll: Float) {
        setProp("player.minTimeUntilEndForMidroll", value: minTimeUntilEndForMidroll)
    }
    
    public func setPersistentAdImage(_ persistentAdImage: Bool) {
        setProp("player.persistentAdImage", value: persistentAdImage)
    }
    
    public func setPersistentIndex(_ persistentIndex: Int) {
        setProp("player.persistentIndex", value: persistentIndex)
    }
    
    public func setCurrentTime(_ currentTime: Float) {
        setProp("player.currentTime", value: currentTime)
    }
    
    public func setPlaybackState(_ playbackState: String) {
        setProp("player.playbackState", value: playbackState)
    }
    
    public func setPlaybackRate(_ playbackRate: Float) {
        setProp("player.playbackRate", value: playbackRate)
    }
    
    public func setPlaybackRates(_ playbackRates: [Float]) {
        setProp("player.playbackRates", value: playbackRates)
    }
    
    public func setTextColor(_ textColor: String) {
        setProp("player.textColor", value: textColor)
    }
    
    public func setBackgroundColor(_ backgroundColor: String) {
        setProp("player.backgroundColor", value: backgroundColor)
    }
    
    public func setIconColor(_ iconColor: String) {
        setProp("player.iconColor", value: iconColor)
    }
    
    public func setTheme(_ theme: String) {
        setProp("player.theme", value: theme)
    }
    
    public func setRadius(_ radius: Float) {
        setProp("player.radius", value: radius)
    }
    
    public func setAccentColor(_ accentColor: String) {
        setProp("player.accentColor", value: accentColor)
    }
    
    public func setAccentTextColor(_ accentTextColor: String) {
        setProp("player.accentTextColor", value: accentTextColor)
    }
    
    public func setLightTheme(_ lightTheme: PlayerSettings.Theme) {
        setProp("player.lightTheme", value: lightTheme)
    }
    
    public func setDarkTheme(_ darkTheme: PlayerSettings.Theme) {
        setProp("player.darkTheme", value: darkTheme)
    }
    
    public func setVideoTheme(_ videoTheme: PlayerSettings.VideoTheme) {
        setProp("player.videoTheme", value: videoTheme)
    }
    
    public func setLogoIconEnabled(_ logoIconEnabled: Bool) {
        setProp("player.logoIconEnabled", value: logoIconEnabled)
    }
    
    public func setAdvertConsent(_ advertConsent: String) {
        setProp("player.advertConsent", value: advertConsent)
    }
    
    public func setAnalyticsConsent(_ analyticsConsent: String) {
        setProp("player.analyticsConsent", value: analyticsConsent)
    }
    
    public func setAnalyticsCustomUrl(_ analyticsCustomUrl: String) {
        setProp("player.analyticsCustomUrl", value: analyticsCustomUrl)
    }
    
    public func setAnalyticsTag(_ analyticsTag: String) {
        setProp("player.analyticsTag", value: analyticsTag)
    }

    public func setMediaCustomUrl(_ mediaCustomUrl: String) {
        setProp("player.mediaCustomUrl", value: mediaCustomUrl)
    }
    
    public func setCaptureErrors(_ captureErrors: Bool) {
        setProp("player.captureErrors", value: captureErrors)
    }
}
