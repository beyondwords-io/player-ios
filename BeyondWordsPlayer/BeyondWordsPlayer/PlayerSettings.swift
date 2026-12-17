//
//  PlayerSettings.swift
//  BeyondWordsPlayer
//
//  Created by Nikola Hristov on 6.07.23.
//

public struct PlayerSettings: Codable {
    public var playerApiUrl: String? = nil
    public var projectId: Int? = nil
    public var contentId: String? = nil
    public var playlistId: Int? = nil
    public var sourceId: String? = nil
    public var sourceUrl: String? = nil
    public var accessTier: String? = nil
    public var segmentLimit: Int? = nil
    public var authProvider: String? = nil
    public var authToken: String? = nil
    public var playlist: [Identifier]? = nil
    public var summary: Bool? = nil
    public var loadContentAs: [String]? = nil
    public var contentVariant: String? = nil
    public var videoSizes: [String]? = nil
    public var continuousPlaybackMode: String? = nil
    public var showUserInterface: Bool? = nil
    public var playerStyle: String? = nil
    public var video: Bool? = nil
    public var embedMode: String? = nil
    public var variants: [String]? = nil
    public var playerTitle: String? = nil
    public var titleEnabled: Bool? = nil
    public var callToAction: String? = nil
    public var playerLanguage: String? = nil
    public var accessCtaText: String? = nil
    public var accessCtaUrl: String? = nil
    public var infoText: String? = nil
    public var disclosureText: String? = nil
    public var disclosureLink: String? = nil
    public var agentId: String? = nil
    public var agentName: String? = nil
    public var agentAvatar: String? = nil
    public var agentColor: String? = nil
    public var agentPlaceholder: String? = nil
    public var agentCtaText: String? = nil
    public var agentCtaUrl: String? = nil
    public var agentQuestionsLimit: Int? = nil
    public var agentVoice: Bool? = nil
    public var agentVoiceSecondsLimit: Int? = nil
    public var shortcuts: [String]? = nil
    public var showAgentWithoutContent: Bool? = nil
    public var skipButtonStyle: String? = nil
    public var playlistStyle: String? = nil
    public var playlistToggle: String? = nil
    public var mediaSession: String? = nil
    public var content: [Content]? = nil
    public var contentIndex: Int? = nil
    public var introsOutros: [IntroOutro]? = nil
    public var introsOutrosIndex: Int? = nil
    public var outroPlaybackMode: String? = nil
    public var pauseBetweenMedia: Int? = nil
    public var adverts: [Advert]? = nil
    public var advertIndex: Int? = nil
    public var minDurationForMidroll: Float? = nil
    public var minTimeUntilEndForMidroll: Float? = nil
    public var persistentAdImage: Bool? = nil
    public var persistentIndex: Int? = nil
    public var duration: Float? = nil
    public var currentTime: Float? = nil
    public var playbackState: String? = nil
    public var playbackRate: Float? = nil
    public var playbackRates: [Float]? = nil
    public var textColor: String? = nil
    public var backgroundColor: String? = nil
    public var iconColor: String? = nil
    public var theme: String? = nil
    public var radius: Float? = nil
    public var accentColor: String? = nil
    public var accentTextColor: String? = nil
    public var lightTheme: Theme? = nil
    public var darkTheme: Theme? = nil
    public var videoTheme: VideoTheme? = nil
    public var logoIconEnabled: Bool? = nil
    public var currentSegment: Segment? = nil
    public var widgetPosition: String? = nil
    public var widgetStyle: String? = nil
    public var loadedMedia: Media? = nil
    public var advertConsent: String? = nil
    public var analyticsConsent: String? = nil
    public var analyticsCustomUrl: String? = nil
    public var analyticsTag: String? = nil
    public var mediaCustomUrl: String? = nil
    public var bundleIdentifier: String? = nil
    public var vendorIdentifier: String? = nil
    
    public struct Identifier: Codable {
        public var contentId: String? = nil
        public var playlistId: Int? = nil
        public var sourceId: String? = nil
        public var sourceUrl: String? = nil
        
        public init(contentId: String? = nil, playlistId: Int? = nil, sourceId: String? = nil, sourceUrl: String? = nil) {
            self.contentId = contentId
            self.playlistId = playlistId
            self.sourceId = sourceId
            self.sourceUrl = sourceUrl
        }
    }

    public struct Theme: Codable {
        public var backgroundColor: String? = nil
        public var textColor: String? = nil
        public var secondaryTextColor: String? = nil
        public var iconColor: String? = nil
        public var subtleColor: String? = nil
        public var linkColor: String? = nil
        public var highlightColor: String? = nil
        public var wordHighlightColor: String? = nil
        public var agentColor: String? = nil
        public var accentColor: String? = nil
        public var accentTextColor: String? = nil
        
        public init(backgroundColor: String? = nil, textColor: String? = nil, secondaryTextColor: String? = nil, iconColor: String? = nil, subtleColor: String? = nil, linkColor: String? = nil, highlightColor: String? = nil, wordHighlightColor: String? = nil, agentColor: String? = nil, accentColor: String? = nil, accentTextColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.textColor = textColor
            self.secondaryTextColor = secondaryTextColor
            self.iconColor = iconColor
            self.subtleColor = subtleColor
            self.linkColor = linkColor
            self.highlightColor = highlightColor
            self.wordHighlightColor = wordHighlightColor
            self.agentColor = agentColor
            self.accentColor = accentColor
            self.accentTextColor = accentTextColor
        }
    }
    
    public struct VideoTheme: Codable {
        public var backgroundColor: String? = nil
        public var textColor: String? = nil
        public var iconColor: String? = nil
        public var subtleColor: String? = nil
        
        public init(backgroundColor: String? = nil, textColor: String? = nil, iconColor: String? = nil, subtleColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.textColor = textColor
            self.iconColor = iconColor
            self.subtleColor = subtleColor
        }
    }
    
    public struct VideoSize: Codable {
        public var name: String? = nil
        public var description: String? = nil
        public var width: Int? = nil
        public var height: Int? = nil
        
        public init(name: String? = nil, description: String? = nil, width: Int? = nil, height: Int? = nil) {
            self.name = name
            self.description = description
            self.width = width
            self.height = height
        }
    }
    
    public struct Media: Codable {
        public var id: Int? = nil
        public var url: String? = nil
        public var contentType: String? = nil
        public var duration: Float? = nil
        public var format: String? = nil
        public var variant: String? = nil
        public var videoSize: VideoSize? = nil
        
        public init(id: Int? = nil, url: String? = nil, contentType: String? = nil, duration: Float? = nil, format: String? = nil, variant: String? = nil, videoSize: VideoSize? = nil) {
            self.id = id
            self.url = url
            self.contentType = contentType
            self.duration = duration
            self.format = format
            self.variant = variant
            self.videoSize = videoSize
        }
    }
    
    public struct Segment : Codable {
        public var segmentIndex: Int? = nil
        public var contentIndex: Int? = nil
        public var text: String? = nil
        public var marker: String? = nil
        public var xpath: String? = nil
        public var md5: String? = nil
        public var section: String? = nil
        public var startTime: Float? = nil
        public var duration: Float? = nil
        
        public init(segmentIndex: Int? = nil, contentIndex: Int? = nil, text: String? = nil, marker: String? = nil, xpath: String? = nil, md5: String? = nil, section: String? = nil, startTime: Float? = nil, duration: Float? = nil) {
            self.segmentIndex = segmentIndex
            self.contentIndex = contentIndex
            self.text = text
            self.marker = marker
            self.xpath = xpath
            self.md5 = md5
            self.section = section
            self.startTime = startTime
            self.duration = duration
        }
    }
    
    public struct Summarization: Codable {
        public var audio: [Media]? = nil
        public var video: [Media]? = nil
        
        public init(audio: [Media]? = nil, video: [Media]? = nil) {
            self.audio = audio
            self.video = video
        }
    }
    
    public struct Content : Codable {
        public var id: String? = nil
        public var title: String? = nil
        public var imageUrl: String? = nil
        public var sourceId: String? = nil
        public var sourceUrl: String? = nil
        public var adsEnabled: Bool? = nil
        public var duration: Float? = nil
        public var audio: [Media]? = nil
        public var video: [Media]? = nil
        public var segments: [Segment]? = nil
        public var summarization: Summarization? = nil
        
        public init(id: String? = nil, title: String? = nil, imageUrl: String? = nil, sourceId: String? = nil, sourceUrl: String? = nil, adsEnabled: Bool? = nil, duration: Float? = nil, audio: [Media]? = nil, video: [Media]? = nil, segments: [Segment]? = nil, summarization: Summarization? = nil) {
            self.id = id
            self.title = title
            self.imageUrl = imageUrl
            self.sourceId = sourceId
            self.sourceUrl = sourceUrl
            self.adsEnabled = adsEnabled
            self.duration = duration
            self.audio = audio
            self.video = video
            self.segments = segments
            self.summarization = summarization
        }
    }
    
    public struct IntroOutro: Codable {
        public var placement: String? = nil
        public var audio: [Media]? = nil
        public var video: [Media]? = nil
        
        public init(placement: String? = nil, audio: [Media]? = nil, video: [Media]? = nil) {
            self.placement = placement
            self.audio = audio
            self.video = video
        }
    }
    
    public struct Advert: Codable {
        public var id: Int? = nil
        public var type: String? = nil
        public var placement: String? = nil
        public var clickThroughUrl: String? = nil
        public var vastUrl: String? = nil
        public var textColor: String? = nil
        public var backgroundColor: String? = nil
        public var iconColor: String? = nil
        public var audio: [Media]? = nil
        public var video: [Media]? = nil
        
        public init(id: Int? = nil, type: String? = nil, placement: String? = nil, clickThroughUrl: String? = nil, vastUrl: String? = nil, textColor: String? = nil, backgroundColor: String? = nil, iconColor: String? = nil, audio: [Media]? = nil, video: [Media]? = nil) {
            self.id = id
            self.type = type
            self.placement = placement
            self.clickThroughUrl = clickThroughUrl
            self.vastUrl = vastUrl
            self.textColor = textColor
            self.backgroundColor = backgroundColor
            self.iconColor = iconColor
            self.audio = audio
            self.video = video
        }
    }
    
    public init(playerApiUrl: String? = nil, projectId: Int? = nil, contentId: String? = nil, playlistId: Int? = nil, sourceId: String? = nil, sourceUrl: String? = nil, accessTier: String? = nil, segmentLimit: Int? = nil, authProvider: String? = nil, authToken: String? = nil, playlist: [Identifier]? = nil, summary: Bool? = nil, loadContentAs: [String]? = nil, contentVariant: String? = nil, videoSizes: [String]? = nil, continuousPlaybackMode: String? = nil, showUserInterface: Bool? = nil, playerStyle: String? = nil, video: Bool? = nil, embedMode: String? = nil, variants: [String]? = nil, playerTitle: String? = nil, titleEnabled: Bool? = nil, callToAction: String? = nil, playerLanguage: String? = nil, accessCtaText: String? = nil, accessCtaUrl: String? = nil, infoText: String? = nil, disclosureText: String? = nil, disclosureLink: String? = nil, agentId: String? = nil, agentName: String? = nil, agentAvatar: String? = nil, agentColor: String? = nil, agentPlaceholder: String? = nil, agentCtaText: String? = nil, agentCtaUrl: String? = nil, agentQuestionsLimit: Int? = nil, agentVoice: Bool? = nil, agentVoiceSecondsLimit: Int? = nil, shortcuts: [String]? = nil, showAgentWithoutContent: Bool? = nil, skipButtonStyle: String? = nil, playlistStyle: String? = nil, playlistToggle: String? = nil, mediaSession: String? = nil, content: [Content]? = nil, contentIndex: Int? = nil, introsOutros: [IntroOutro]? = nil, introsOutrosIndex: Int? = nil, outroPlaybackMode: String? = nil, pauseBetweenMedia: Int? = nil, adverts: [Advert]? = nil, advertIndex: Int? = nil, minDurationForMidroll: Float? = nil, minTimeUntilEndForMidroll: Float? = nil, persistentAdImage: Bool? = nil, persistentIndex: Int? = nil, duration: Float? = nil, currentTime: Float? = nil, playbackState: String? = nil, playbackRate: Float? = nil, playbackRates: [Float]? = nil, textColor: String? = nil, backgroundColor: String? = nil, iconColor: String? = nil, theme: String? = nil, radius: Float? = nil, accentColor: String? = nil, accentTextColor: String? = nil, lightTheme: Theme? = nil, darkTheme: Theme? = nil, videoTheme: VideoTheme? = nil, logoIconEnabled: Bool? = nil, currentSegment: Segment? = nil, widgetPosition: String? = nil, widgetStyle: String? = nil, loadedMedia: Media? = nil, advertConsent: String? = nil, analyticsConsent: String? = nil, analyticsCustomUrl: String? = nil, analyticsTag: String? = nil, mediaCustomUrl: String? = nil, bundleIdentifier: String? = nil, vendorIdentifier: String? = nil) {
        self.playerApiUrl = playerApiUrl
        self.projectId = projectId
        self.contentId = contentId
        self.playlistId = playlistId
        self.sourceId = sourceId
        self.sourceUrl = sourceUrl
        self.accessTier = accessTier
        self.segmentLimit = segmentLimit
        self.authProvider = authProvider
        self.authToken = authToken
        self.playlist = playlist
        self.summary = summary
        self.loadContentAs = loadContentAs
        self.contentVariant = contentVariant
        self.videoSizes = videoSizes
        self.continuousPlaybackMode = continuousPlaybackMode
        self.showUserInterface = showUserInterface
        self.playerStyle = playerStyle
        self.video = video
        self.embedMode = embedMode
        self.variants = variants
        self.playerTitle = playerTitle
        self.titleEnabled = titleEnabled
        self.callToAction = callToAction
        self.playerLanguage = playerLanguage
        self.accessCtaText = accessCtaText
        self.accessCtaUrl = accessCtaUrl
        self.infoText = infoText
        self.disclosureText = disclosureText
        self.disclosureLink = disclosureLink
        self.agentId = agentId
        self.agentName = agentName
        self.agentAvatar = agentAvatar
        self.agentColor = agentColor
        self.agentPlaceholder = agentPlaceholder
        self.agentCtaText = agentCtaText
        self.agentCtaUrl = agentCtaUrl
        self.agentQuestionsLimit = agentQuestionsLimit
        self.agentVoice = agentVoice
        self.agentVoiceSecondsLimit = agentVoiceSecondsLimit
        self.shortcuts = shortcuts
        self.showAgentWithoutContent = showAgentWithoutContent
        self.skipButtonStyle = skipButtonStyle
        self.playlistStyle = playlistStyle
        self.playlistToggle = playlistToggle
        self.mediaSession = mediaSession
        self.content = content
        self.contentIndex = contentIndex
        self.introsOutros = introsOutros
        self.introsOutrosIndex = introsOutrosIndex
        self.outroPlaybackMode = outroPlaybackMode
        self.pauseBetweenMedia = pauseBetweenMedia
        self.adverts = adverts
        self.advertIndex = advertIndex
        self.minDurationForMidroll = minDurationForMidroll
        self.minTimeUntilEndForMidroll = minTimeUntilEndForMidroll
        self.persistentAdImage = persistentAdImage
        self.persistentIndex = persistentIndex
        self.duration = duration
        self.currentTime = currentTime
        self.playbackState = playbackState
        self.playbackRate = playbackRate
        self.playbackRates = playbackRates
        self.textColor = textColor
        self.backgroundColor = backgroundColor
        self.iconColor = iconColor
        self.theme = theme
        self.radius = radius
        self.accentColor = accentColor
        self.accentTextColor = accentTextColor
        self.lightTheme = lightTheme
        self.darkTheme = darkTheme
        self.videoTheme = videoTheme
        self.logoIconEnabled = logoIconEnabled
        self.currentSegment = currentSegment
        self.widgetPosition = widgetPosition
        self.widgetStyle = widgetStyle
        self.loadedMedia = loadedMedia
        self.advertConsent = advertConsent
        self.analyticsConsent = analyticsConsent
        self.analyticsCustomUrl = analyticsCustomUrl
        self.analyticsTag = analyticsTag
        self.mediaCustomUrl = mediaCustomUrl
        self.bundleIdentifier = bundleIdentifier
        self.vendorIdentifier = vendorIdentifier
    }
}
