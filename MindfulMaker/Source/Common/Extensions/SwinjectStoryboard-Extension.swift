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
        
        defaultContainer.register(AudioService.self) { r in
            let service = AudioServiceImpl()
            service.audioRepository = r.resolve(AudioRepository.self)
            return service
        }.inObjectScope(.container)
        
        defaultContainer.register(MeditationService.self) { r in
            let vc = MeditationServiceImpl(
                audioService: r.resolve(AudioService.self)!,
                repository: r.resolve(MeditationRepository.self)!
            )
        
            return vc
        }.inObjectScope(.container)
        
        defaultContainer.register(MeditationReasonRepository.self) { _ in
            MeditationReasonRepositoryImpl()
        }.inObjectScope(.container)
        
        defaultContainer.register(SectionChangerSoundView.self) { r, section in
            let v = SectionChangerSoundView(
                section: section,
                repository: r.resolve(AudioRepository.self)!
            )
            
            return v
        }
        
        defaultContainer.register(SessionRepository.self) { _ in
            SessionRepositoryImpl()
        }
        
        
        defaultContainer.register(DisruptMeditationAlertViewController.self) { r in
            let vc = DisruptMeditationAlertViewController()

            vc.meditationService = r.resolve(MeditationService.self)

            return vc
        }
                
        
        defaultContainer.storyboardInitCompleted(MeditationOverviewViewController.self) { r, vc in
            vc.repository = r.resolve(MeditationRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
        }
        
        
        defaultContainer.storyboardInitCompleted(MeditationDetailViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
        }
        
        
        defaultContainer.storyboardInitCompleted(MeditationViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
            vc.disruptMeditationAlert = r.resolve(DisruptMeditationAlertViewController.self)
        }
        
        defaultContainer.storyboardInitCompleted(HistoryViewController.self) { r, vc in
            vc.sessionRepository = r.resolve(SessionRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
        }

        defaultContainer.storyboardInitCompleted(StatsViewController.self) { r, vc in
            vc.statsRepository = r.resolve(StatsRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
        }
    
        defaultContainer.storyboardInitCompleted(MeditationPrefinishViewController.self) { r, vc in
            vc.meditationService = r.resolve(MeditationService.self)
        }
        
        
        defaultContainer.storyboardInitCompleted(ArchivedMeditationsViewController.self) { r, vc in
            vc.repository = r.resolve(MeditationRepository.self)
        }
        
        
    }
}
