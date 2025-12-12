module View exposing (..)

import Achievements
import Html exposing (Html, button, div, h1, h2, p, text)
import Html.Attributes exposing (style)
import Html.Events exposing (onClick)
import Model exposing (Ending(..), Model, Msg(..))
import Story
import Styles


view : Model -> Html Msg
view model =
    div
        [ style "margin" "0"
        , style "padding" "0"
        , style "min-height" "100vh"
        , style "font-family" "Georgia, serif"
        , style "position" "relative"
        , style "overflow" "hidden"
        , style "background" (Styles.backgroundGradient model.node)
        ]
        [ Styles.snowfall
        , div
            [ style "position" "relative"
            , style "z-index" "10"
            , style "max-width" "650px"
            , style "margin" "0 auto"
            , style "padding" "30px 20px"
            ]
            [ viewHeader model
            , viewContent model
            , viewAchievements model
            ]
        ]


viewHeader : Model -> Html Msg
viewHeader model =
    div
        [ style "background" "rgba(139,0,0,0.92)"
        , style "color" "white"
        , style "padding" "18px"
        , style "border-radius" "12px"
        , style "margin-bottom" "18px"
        , style "box-shadow" "0 4px 8px rgba(0,0,0,0.4)"
        ]
        [ h1 [ style "margin" "0 0 8px 0", style "text-align" "center", style "font-size" "28px" ]
            [ text "🎄 Christmas Quest 🎄" ]
        , div [ style "display" "flex", style "justify-content" "space-around", style "font-size" "16px" ]
            [ div [] [ text ("❤️ " ++ String.fromInt model.playerState.health) ]
            , div [] [ text ("🎒 " ++ inventoryDisplay model.playerState.inventory) ]
            ]
        ]


inventoryDisplay : List String -> String
inventoryDisplay inv =
    if List.isEmpty inv then
        "empty"

    else
        String.join ", " inv


viewContent : Model -> Html Msg
viewContent model =
    case model.ending of
        Just Victory ->
            viewEnding "🎅 Victory! 🎅" "You saved Christmas! The Star Crystal glows atop the tree. Santa and the elves rejoice! 🎁✨"

        Just Frozen ->
            viewEnding "❄️ Frozen ❄️" "The cold claimed you. Your quest ends in icy silence. Try again! 🥶"

        Just Defeated ->
            viewEnding "💔 Defeated 💔" "Your strength failed. Better luck next Christmas! ☃️"

        Nothing ->
            div
                [ style "background" "rgba(255,255,255,0.96)"
                , style "padding" "28px"
                , style "border-radius" "12px"
                , style "box-shadow" "0 6px 14px rgba(0,0,0,0.5)"
                , style "color" "#333"
                ]
                (Story.storyContent model)


viewEnding : String -> String -> Html Msg
viewEnding title msg =
    div
        [ style "background" "rgba(255,255,255,0.96)"
        , style "padding" "35px"
        , style "border-radius" "12px"
        , style "box-shadow" "0 6px 14px rgba(0,0,0,0.5)"
        , style "text-align" "center"
        ]
        [ h2 [ style "color" "#8B0000", style "margin-bottom" "18px" ] [ text title ]
        , p [ style "font-size" "17px", style "margin-bottom" "25px" ] [ text msg ]
        , button
            [ onClick Restart
            , style "padding" "14px 28px"
            , style "background" "#228B22"
            , style "color" "white"
            , style "border" "none"
            , style "border-radius" "7px"
            , style "font-size" "16px"
            , style "cursor" "pointer"
            ]
            [ text "🔄 Restart" ]
        ]


viewAchievements : Model -> Html Msg
viewAchievements model =
    let
        unlocked =
            Achievements.getUnlockedAchievements model.unlockedAchievements model.achievements
    in
    if List.isEmpty unlocked then
        text ""

    else
        div
            [ style "background" "rgba(255,255,255,0.9)"
            , style "padding" "15px"
            , style "border-radius" "10px"
            , style "margin-top" "18px"
            , style "box-shadow" "0 3px 6px rgba(0,0,0,0.3)"
            ]
            [ h2 [ style "margin" "0 0 10px 0", style "font-size" "18px", style "color" "#8B0000" ]
                [ text "🏆 Achievements" ]
            , div [] (List.map viewAchievement unlocked)
            ]


viewAchievement : Model.Achievement -> Html Msg
viewAchievement achievement =
    div [ style "margin" "5px 0", style "font-size" "14px" ]
        [ text (achievement.name ++ " - " ++ achievement.description) ]
