module Procedural exposing (..)

import Model exposing (Achievement, ProceduralData)
import Random


generate : Random.Seed -> ProceduralData
generate seed =
    let
        ( companionName, seed1 ) =
            Random.step companionGenerator seed

        ( villainName, seed2 ) =
            Random.step villainGenerator seed1

        ( achievements, _ ) =
            Random.step achievementsGenerator seed2
    in
    { companionName = companionName
    , villainName = villainName
    , achievements = achievements
    }


companionGenerator : Random.Generator String
companionGenerator =
    Random.uniform "Jingles" [ "Twinkle", "Sparkle", "Snowbell", "Merry", "Jolly" ]


villainGenerator : Random.Generator String
villainGenerator =
    Random.uniform "Frostbane" [ "Icicle", "Blizzard", "Coldheart", "Winterstorm", "Glacius" ]


achievementsGenerator : Random.Generator (List Achievement)
achievementsGenerator =
    Random.map5
        (\a1 a2 a3 a4 a5 -> [ a1, a2, a3, a4, a5 ])
        achievementGen1
        achievementGen2
        achievementGen3
        achievementGen4
        achievementGen5


achievementGen1 : Random.Generator Achievement
achievementGen1 =
    Random.uniform
        { id = "cookie_giver", name = "🍪 Cookie Giver", description = "Shared cookies with a spirit" }
        [ { id = "cookie_giver", name = "🍪 Generous Soul", description = "Gave cookies to those in need" } ]


achievementGen2 : Random.Generator Achievement
achievementGen2 =
    Random.uniform
        { id = "frost_walker", name = "❄️ Frost Walker", description = "Crossed the frozen lake" }
        [ { id = "frost_walker", name = "❄️ Ice Strider", description = "Braved the frozen waters" } ]


achievementGen3 : Random.Generator Achievement
achievementGen3 =
    Random.uniform
        { id = "warrior", name = "⚔️ Brave Warrior", description = "Defeated the ice guardian" }
        [ { id = "warrior", name = "⚔️ Hero of Winter", description = "Conquered the mountain guardian" } ]


achievementGen4 : Random.Generator Achievement
achievementGen4 =
    Random.uniform
        { id = "explorer", name = "🕯️ Cave Explorer", description = "Discovered the dark cave's secrets" }
        [ { id = "explorer", name = "🕯️ Treasure Seeker", description = "Found hidden treasures in the cave" } ]


achievementGen5 : Random.Generator Achievement
achievementGen5 =
    Random.uniform
        { id = "savior", name = "🎅 Christmas Savior", description = "Saved Christmas!" }
        [ { id = "savior", name = "🎅 Hero of Christmas", description = "Rescued Christmas from darkness" } ]
