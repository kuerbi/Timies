//
//  MeditationReasonRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 07.07.23.
//

import Foundation

class MeditationReasonRepositoryImpl: RealmRepository, MeditationReasonRepository {
    let meditationReasonList: [MeditationReason] = [        
        MeditationReason(id: "0-en", lang: "en", title: "Stress Reduction", description: "Meditation helps me relax and reduces the impact of stress on my mind and body. It allows me to unwind, release tension, and find a sense of inner calm."),
        
        MeditationReason(id: "1-en", lang: "en", title: "Improved Focus and Clarity", description: "Regular meditation sharpens my focus and enhances mental clarity. It helps me filter out distractions and stay present, leading to increased productivity and efficiency."),
        
        MeditationReason(id: "2-en", lang: "en", title: "Emotional Well-being", description: "Through meditation, I can better understand and manage my emotions. It cultivates a sense of emotional stability, allowing me to respond to challenging situations with greater equanimity and compassion."),
        
        MeditationReason(id: "3-en", lang: "en", title: "Increased Self-Awareness", description: "Meditation serves as a mirror to my thoughts, feelings, and patterns of behavior. It helps me develop self-awareness, enabling personal growth, and empowering me to make conscious choices."),
        
        MeditationReason(id: "4-en", lang: "en", title: "Enhanced Creativity", description: "By quieting my mind and allowing thoughts to flow freely, meditation unlocks my creative potential. It opens up new avenues of inspiration and fosters innovative thinking."),
        
        MeditationReason(id: "5-en", lang: "en", title: "Improved Sleep Quality", description: "Regular meditation promotes a peaceful state of mind, making it easier for me to fall asleep and enjoy a restful night's sleep. It helps me let go of the day's worries and encourages relaxation."),
        
        MeditationReason(id: "6-en", lang: "en", title: "Stress Resilience", description: "Through meditation, I develop resilience in the face of life's challenges. It equips me with the tools to navigate difficult circumstances, bounce back from setbacks, and maintain a positive outlook."),
        
        MeditationReason(id: "7-en", lang: "en", title: "Physical Health Benefits", description: "Meditation has been shown to have various physical health benefits. It can lower blood pressure, boost the immune system, reduce inflammation, and contribute to overall well-being."),
        
        MeditationReason(id: "8-en", lang: "en", title: "Increased Mindfulness", description: "Meditation cultivates mindfulness, which is the practice of being fully present in the moment. It allows me to appreciate life's simple joys, savor experiences, and engage more deeply with the world around me."),
        
        MeditationReason(id: "9-en", lang: "en", title: "Spiritual Connection", description: "For those seeking a spiritual path, meditation can deepen the connection with their inner self or higher power. It provides a space for introspection, self-discovery, and a sense of transcendence."),
    ]
    
    func initReasons() {
        meditationReasonList.forEach { meditationReason in
            if let object = realm.object(ofType: ReasonObject.self, forPrimaryKey: meditationReason.id) {
                
            } else {
                try! realm.write {
                    realm.add(MeditationReasonDTO.fromDomain(meditationReason)!.toObject()!)
                }
            }
        }
    }

    func getReasons() -> [MeditationReason] {
        return meditationReasonList
    }
}
