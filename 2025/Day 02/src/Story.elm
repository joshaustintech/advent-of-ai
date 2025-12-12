module Story exposing (..)

import Html exposing (Html, button, div, h2, p, text)
import Html.Attributes exposing (style)
import Html.Events exposing (onClick)
import Model exposing (Ending(..), Model, Msg(..), PlayerState, StoryNode(..))


storyContent : Model -> List (Html Msg)
storyContent model =
    case model.node of
        Start ->
            [ h2 [ style "color" "#8B0000" ] [ text "The Stolen Crystal" ]
            , p [] [ text ("Christmas Eve approaches! The Star Crystal powering Santa's sleigh has been stolen by " ++ model.villainName ++ ", an ice sorcerer.") ]
            , p [] [ text (model.companionName ++ " the elf pleads: \"Will you save Christmas?\"") ]
            , choiceBtn "Accept and visit the Village 🏘️" (Choose Village 0 [] [])
            , choiceBtn "Head straight to the Forest 🌲" (Choose Forest 0 [] [])
            ]

        Village ->
            [ h2 [ style "color" "#228B22" ] [ text "🏘️ Festive Village" ]
            , p [] [ text "The village glows with festive lights. A kind baker offers Cookies 🍪 and a Warm Cloak 🧥." ]
            , choiceBtn "Accept the gifts" (Choose Forest 15 [ "Cookies", "Warm Cloak" ] [])
            , choiceBtn "Decline and move on" (Choose Forest 5 [] [])
            ]

        Forest ->
            [ h2 [ style "color" "#0f4d0f" ] [ text "🌲 Enchanted Forest" ]
            , p [] [ text "Snow-laden pines surround you. Three paths beckon: a dark cave, a frozen lake, or a mountain peak." ]
            , choiceBtn "Explore the Cave 🕯️" (Choose Cave 0 [] [])
            , choiceBtn "Cross the Frozen Lake ❄️" (Choose Lake -5 [] [])
            , choiceBtn "Climb the Mountain ⛰️" (Choose Mountain 0 [] [])
            ]

        Cave ->
            [ h2 [ style "color" "#4B0082" ] [ text "🕯️ Dark Cave" ]
            , p [] [ text "A glowing Lantern 🏮 rests on an icy altar." ]
            , if List.member "Cookies" model.playerState.inventory then
                div []
                    [ p [] [ text "A cave spirit appears! You offer Cookies. It grants you the Lantern and a Magic Amulet ✨." ]
                    , choiceBtn "Accept gifts" (UseItem "Cookies" Workshop 10 [ "Lantern", "Magic Amulet" ] [ "cookie_giver", "explorer" ])
                    ]

              else
                div []
                    [ p [] [ text "You take the Lantern but sense unease." ]
                    , choiceBtn "Proceed" (Choose Workshop 0 [ "Lantern" ] [ "explorer" ])
                    ]
            ]

        Lake ->
            [ h2 [ style "color" "#87CEEB" ] [ text "❄️ Frozen Lake" ]
            , p [] [ text "The ice gleams. Crossing without warmth is perilous." ]
            , if List.member "Warm Cloak" model.playerState.inventory then
                div []
                    [ p [] [ text "Your cloak shields you! You find a Frost Gem 💎 in the ice." ]
                    , choiceBtn "Take Gem and cross" (Choose Workshop 0 [ "Frost Gem" ] [ "frost_walker" ])
                    ]

              else
                div []
                    [ p [] [ text "The cold bites hard!" ]
                    , choiceBtn "Cross anyway" (Choose Workshop -25 [] [])
                    ]
            ]

        Mountain ->
            [ h2 [ style "color" "#696969" ] [ text "⛰️ Snowy Peak" ]
            , p [] [ text "At the summit, a shrine holds a Blessed Sword ⚔️. Taking it summons an ice guardian!" ]
            , if List.member "Magic Amulet" model.playerState.inventory then
                div []
                    [ p [] [ text "The Amulet pacifies the guardian!" ]
                    , choiceBtn "Take Sword" (Choose Workshop 0 [ "Blessed Sword" ] [ "warrior" ])
                    ]

              else
                div []
                    [ p [] [ text "You fight bravely." ]
                    , choiceBtn "Defeat and take Sword" (Choose Workshop -30 [ "Blessed Sword" ] [ "warrior" ])
                    ]
            ]

        Workshop ->
            [ h2 [ style "color" "#FFD700" ] [ text "🎅 Santa's Workshop" ]
            , p [] [ text (model.companionName ++ " greets you! \"" ++ model.villainName ++ " is at the Ice Tower!\"") ]
            , if List.member "Lantern" model.playerState.inventory then
                p [] [ text "The Lantern reveals a Healing Potion 🧪!" ]

              else
                text ""
            , if List.member "Lantern" model.playerState.inventory then
                choiceBtn "Take Potion" (UseItem "Lantern" Tower 20 [ "Potion" ] [])

              else
                choiceBtn "Head to Tower" (Choose Tower 0 [] [])
            ]

        Tower ->
            [ h2 [ style "color" "#4682B4" ] [ text "🏰 Ice Tower" ]
            , p [] [ text (model.villainName ++ " stands before you! Ice golems rise!") ]
            , if List.member "Blessed Sword" model.playerState.inventory then
                choiceBtn "Strike with Blessed Sword" (UseItem "Blessed Sword" Finale 0 [ "Star Crystal" ] [])

              else if List.member "Frost Gem" model.playerState.inventory then
                choiceBtn "Use Frost Gem" (UseItem "Frost Gem" Finale -35 [ "Star Crystal" ] [])

              else
                choiceBtn "Fight desperately" (Choose Finale -50 [ "Star Crystal" ] [])
            ]

        Finale ->
            []


choiceBtn : String -> Msg -> Html Msg
choiceBtn label msg =
    button
        [ onClick msg
        , style "display" "block"
        , style "width" "100%"
        , style "margin" "10px 0"
        , style "padding" "14px"
        , style "background" "#228B22"
        , style "color" "white"
        , style "border" "none"
        , style "border-radius" "7px"
        , style "font-size" "15px"
        , style "cursor" "pointer"
        , style "box-shadow" "0 3px 6px rgba(0,0,0,0.25)"
        ]
        [ text label ]
