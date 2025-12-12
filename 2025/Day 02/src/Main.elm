module Main exposing (main)

import Achievements
import Browser
import Model exposing (Ending(..), Model, Msg(..), StoryNode(..))
import Player
import Procedural
import Random
import View


main : Program () Model Msg
main =
    Browser.element
        { init = init
        , view = View.view
        , update = update
        , subscriptions = \_ -> Sub.none
        }


init : () -> ( Model, Cmd Msg )
init _ =
    let
        proceduralData =
            Procedural.generate (Random.initialSeed 42)
    in
    ( { node = Start
      , playerState = Player.init
      , companionName = proceduralData.companionName
      , villainName = proceduralData.villainName
      , achievements = proceduralData.achievements
      , unlockedAchievements = []
      , ending = Nothing
      }
    , Cmd.none
    )


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        Restart ->
            init ()

        Choose nextNode healthDelta newItems achievementIds ->
            let
                updatedPlayer =
                    model.playerState
                        |> Player.updateHealth healthDelta
                        |> Player.addItems newItems

                newUnlocked =
                    Achievements.checkUnlocks nextNode updatedPlayer model.unlockedAchievements model.achievements
                        |> (\u -> u ++ achievementIds)
                        |> List.foldl
                            (\id acc ->
                                if List.member id acc then
                                    acc

                                else
                                    acc ++ [ id ]
                            )
                            []

                ending =
                    determineEnding nextNode updatedPlayer
            in
            ( { model
                | node = nextNode
                , playerState = updatedPlayer
                , unlockedAchievements = newUnlocked
                , ending = ending
              }
            , Cmd.none
            )

        UseItem item nextNode healthDelta newItems achievementIds ->
            if Player.hasItem item model.playerState then
                let
                    updatedPlayer =
                        model.playerState
                            |> Player.removeItem item
                            |> Player.updateHealth healthDelta
                            |> Player.addItems newItems

                    newUnlocked =
                        Achievements.checkUnlocks nextNode updatedPlayer model.unlockedAchievements model.achievements
                            |> (\u -> u ++ achievementIds)
                            |> List.foldl
                                (\id acc ->
                                    if List.member id acc then
                                        acc

                                    else
                                        acc ++ [ id ]
                                )
                                []

                    ending =
                        determineEnding nextNode updatedPlayer
                in
                ( { model
                    | node = nextNode
                    , playerState = updatedPlayer
                    , unlockedAchievements = newUnlocked
                    , ending = ending
                  }
                , Cmd.none
                )

            else
                ( model, Cmd.none )


determineEnding : StoryNode -> Player.PlayerState -> Maybe Ending
determineEnding node playerState =
    if Player.isDead playerState then
        Just Frozen

    else if node == Finale && Player.hasItem "Star Crystal" playerState then
        Just Victory

    else
        Nothing
