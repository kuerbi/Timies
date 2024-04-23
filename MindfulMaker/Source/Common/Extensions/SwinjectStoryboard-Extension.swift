//
//  SwinjectStoryboard-Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

import Foundation
import SwinjectStoryboard
import Swinject

extension SwinjectStoryboard {
    @objc class func setup() {
        // see: https://github.com/Swinject/Swinject/issues/213
        Container.loggingFunction = nil
        
        defaultContainer.register(MeditationRepository.self) { _ in
            MeditationRepositoryImpl()
        }.inObjectScope(.container)
        
        defaultContainer.register(StatsRepository.self) { _ in
            StatsRepositoryImpl()
        }.inObjectScope(.container)
        
        defaultContainer.register(AudioRepository.self) { r in
            return AudioRepositoryImpl()
        }
        
        defaultContainer.register(RealmRepository.self) { r in
            return RealmRepository()
        }
        
        defaultContainer.register(NoteRepository.self) { r in
            return NoteRepositoryImpl()
        }
        
        defaultContainer.register(AudioService.self) { r in
            let service = AudioServiceImpl()
            service.audioRepository = r.resolve(AudioRepository.self)
            return service
        }.inObjectScope(.container)
        
        defaultContainer.register((any TimiesDataService).self) { r in
            let vc = TimiesDataServiceImpl(
                repository: r.resolve(MeditationRepository.self)
            )
        
            return vc
        }
        
        
        defaultContainer.register(MeditationService.self) { r in
            let vc = MeditationServiceImpl(
                audioService: r.resolve(AudioService.self)!,
                summaryService: r.resolve(SummaryService.self)!,
                repository: r.resolve(MeditationRepository.self)!
            )
        
            return vc
        }.inObjectScope(.container)
        
        defaultContainer.register(SectionService.self) { r in
            let vc = SectionServiceImpl(
                meditationService: r.resolve(MeditationService.self)!,
                repository: r.resolve(AudioRepository.self)!
            )
            
            return vc
        }
        
        defaultContainer.register(NoteService.self) { r in
            return NoteServiceImpl(
                repository: r.resolve(NoteRepository.self)!
            )
        }
        
        defaultContainer.register(MeditationReasonRepository.self) { _ in
            MeditationReasonRepositoryImpl()
        }.inObjectScope(.container)
        
//        defaultContainer.register(SectionChangerSoundView.self) { r, section in
//            let v = SectionChangerSoundView(
//                section: section,
//                repository: r.resolve(AudioRepository.self)!
//            )
//            
//            return v
//        }
        
        defaultContainer.register(SessionRepository.self) { _ in
            SessionRepositoryImpl()
        }
        
        
        defaultContainer.register(YesNoDialogViewController.self) { r in
            let vc = YesNoDialogViewController()

            return vc
        }
        
        
        
        defaultContainer.register(SectionSoundSheetViewController.self) { r in
            let vc = SectionSoundSheetViewController()
            
            vc.service = r.resolve(SoundBowlSoundService.self)!
        
            return vc
        }
        
        defaultContainer.register(SoundBowlSoundService.self) { r in
            let vc = SoundBowlSoundService()
            
            return vc
        }
        
        defaultContainer.register(MusicSoundService.self) { r in
            let vc = MusicSoundService()
            
            return vc
        }
        
        
        defaultContainer.register(SectionSoundService.self) { r in
            let vc = SectionSoundServiceImpl(
                repository: r.resolve(AudioRepository.self)!
            )
            
            vc.parent = r.resolve(SectionService.self)!
        
            return vc
        }
        
        
        
        defaultContainer.register(SummaryService.self) { r in
            let vc = SummaryServiceImpl()
            
            vc.sessionRepository = r.resolve(SessionRepository.self)!
            vc.noteRepository =  r.resolve(NoteRepository.self)!
            
            return vc
        }.initCompleted { r, c in
            var child = c
            child.meditationService = r.resolve(MeditationService.self)!
        }
                
        defaultContainer.register(MoodService.self) { r in
            let vc = MoodServiceImpl()
            
            return vc
        }
        
        defaultContainer.register(InformerService.self) { r in
            let vc = InformerServiceImpl()
            
            return vc
        }
        
        defaultContainer.register(NoteViewController.self) { r in
            let vc = NoteViewController()
            
            vc.noteService = r.resolve(NoteService.self)
            vc.meditationService = r.resolve(MeditationService.self)
            
            return vc
        }
        
        defaultContainer.register(MoodViewController.self) { r in
            let vc = MoodViewController()
            
            vc.moodService = r.resolve(MoodService.self)
            
            return vc
        }
        
        defaultContainer.storyboardInitCompleted(RootViewController.self) { r, vc in
            vc.informerService = r.resolve(InformerService.self)
            vc.settingsService = r.resolve(SettingsService.self)
        }
        
        defaultContainer.storyboardInitCompleted(MeditationOverviewViewController.self) { r, vc in
            vc.timiesDataService = r.resolve((any TimiesDataService).self)
            vc.meditationService = r.resolve(MeditationService.self)
        }
        
        defaultContainer.storyboardInitCompleted(MeditationDetailViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
            vc.timiesDataService = r.resolve((any TimiesDataService).self)
        }
        
        defaultContainer.storyboardInitCompleted(MeditationViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
            vc.disruptMeditationAlert = r.resolve(YesNoDialogViewController.self)
        }
        
        defaultContainer.storyboardInitCompleted(HistoryViewController.self) { r, vc in
            vc.sessionRepository = r.resolve(SessionRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
            vc.moodService = r.resolve(MoodService.self)
        }
        
        defaultContainer.storyboardInitCompleted(StatsViewController.self) { r, vc in
            vc.statsRepository = r.resolve(StatsRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
        }
    
        defaultContainer.storyboardInitCompleted(MeditationPrefinishViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
            vc.summaryService = r.resolve(SummaryService.self)
            vc.noteService = r.resolve(NoteService.self)
            vc.moodService = r.resolve(MoodService.self)
        }
        
        defaultContainer.storyboardInitCompleted(ArchivedMeditationsViewController.self) { r, vc in
            vc.repository = r.resolve(MeditationRepository.self)
        }
        
        
    }
}
