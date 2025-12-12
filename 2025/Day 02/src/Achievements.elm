module Achievements exposing (..)

import Model exposing (Achievement, PlayerState, StoryNode(..))


checkUnlocks : StoryNode -> PlayerState -> List String -> List Achievement -> List String
checkUnlocks node playerState currentUnlocked allAchievements =
    let
        newUnlocks =
            List.filterMap
                (\achievement ->
                    if shouldUnlock achievement node playerState && not (List.member achievement.id currentUnlocked) then
                        Just achievement.id

                    else
                        Nothing
                )
                allAchievements
    in
    currentUnlocked ++ newUnlocks


shouldUnlock : Achievement -> StoryNode -> PlayerState -> Bool
shouldUnlock achievement node playerState =
    case achievement.id of
        "cookie_giver" ->
            not (List.member "Cookies" playerState.inventory) && node == Workshop

        "frost_walker" ->
            node == Workshop && List.member "Frost Gem" playerState.inventory

        "warrior" ->
            List.member "Blessed Sword" playerState.inventory

        "explorer" ->
            List.member "Lantern" playerState.inventory || List.member "Magic Amulet" playerState.inventory

        "savior" ->
            node == Finale && List.member "Star Crystal" playerState.inventory

        _ ->
            False


getUnlockedAchievements : List String -> List Achievement -> List Achievement
getUnlockedAchievements unlockedIds allAchievements =
    List.filter (\a -> List.member a.id unlockedIds) allAchievements
