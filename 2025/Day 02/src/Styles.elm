module Styles exposing (..)

import Html exposing (Html, div, node, text)
import Html.Attributes exposing (class)
import Model exposing (StoryNode(..))


backgroundGradient : StoryNode -> String
backgroundGradient node =
    case node of
        Start ->
            "linear-gradient(135deg, #1e3c72 0%, #2a5298 100%)"

        Village ->
            "linear-gradient(135deg, #8B0000 0%, #DC143C 100%)"

        Forest ->
            "linear-gradient(135deg, #0f2027 0%, #203a43 50%, #2c5364 100%)"

        Cave ->
            "linear-gradient(135deg, #2c003e 0%, #512da8 100%)"

        Lake ->
            "linear-gradient(135deg, #e0f7fa 0%, #80deea 100%)"

        Mountain ->
            "linear-gradient(135deg, #616161 0%, #9e9e9e 100%)"

        Workshop ->
            "linear-gradient(135deg, #d32f2f 0%, #c62828 100%)"

        Tower ->
            "linear-gradient(135deg, #4fc3f7 0%, #0288d1 100%)"

        Finale ->
            "linear-gradient(135deg, #ffd700 0%, #ff8c00 100%)"


snowfallCSS : String
snowfallCSS =
    """.snow {
  position: fixed;
  top: -10px;
  z-index: 9999;
  width: 7px;
  height: 7px;
  background: white;
  border-radius: 50%;
  opacity: 0.85;
  filter: blur(1px);
  animation: fall linear infinite;
}
.snow:nth-child(2) { left: 3%; animation-duration: 11s; animation-delay: 0s; }
.snow:nth-child(3) { left: 8%; animation-duration: 10s; animation-delay: 1s; }
.snow:nth-child(4) { left: 13%; animation-duration: 13s; animation-delay: 0.3s; }
.snow:nth-child(5) { left: 18%; animation-duration: 9s; animation-delay: 1.5s; }
.snow:nth-child(6) { left: 23%; animation-duration: 12s; animation-delay: 0.8s; }
.snow:nth-child(7) { left: 28%; animation-duration: 10.5s; animation-delay: 2s; }
.snow:nth-child(8) { left: 33%; animation-duration: 11.5s; animation-delay: 0.5s; }
.snow:nth-child(9) { left: 38%; animation-duration: 9.5s; animation-delay: 1.2s; }
.snow:nth-child(10) { left: 43%; animation-duration: 13s; animation-delay: 0s; }
.snow:nth-child(11) { left: 48%; animation-duration: 10s; animation-delay: 1.8s; }
.snow:nth-child(12) { left: 53%; animation-duration: 12s; animation-delay: 0.6s; }
.snow:nth-child(13) { left: 58%; animation-duration: 11s; animation-delay: 2.2s; }
.snow:nth-child(14) { left: 63%; animation-duration: 9.5s; animation-delay: 1s; }
.snow:nth-child(15) { left: 68%; animation-duration: 10.5s; animation-delay: 0.4s; }
.snow:nth-child(16) { left: 73%; animation-duration: 12.5s; animation-delay: 1.6s; }
.snow:nth-child(17) { left: 78%; animation-duration: 11s; animation-delay: 0.2s; }
.snow:nth-child(18) { left: 83%; animation-duration: 13s; animation-delay: 1.4s; }
.snow:nth-child(19) { left: 88%; animation-duration: 9s; animation-delay: 0.7s; }
.snow:nth-child(20) { left: 93%; animation-duration: 10s; animation-delay: 2s; }
.snow:nth-child(21) { left: 97%; animation-duration: 12s; animation-delay: 0.9s; }
@keyframes fall {
  0% { transform: translateY(0) translateX(0); }
  20% { transform: translateY(20vh) translateX(8px); }
  40% { transform: translateY(40vh) translateX(-6px); }
  60% { transform: translateY(60vh) translateX(10px); }
  80% { transform: translateY(80vh) translateX(-4px); }
  100% { transform: translateY(100vh) translateX(0); }
}"""


snowfall : Html msg
snowfall =
    div []
        (node "style" [] [ text snowfallCSS ]
            :: List.map (\_ -> div [ class "snow" ] []) (List.range 1 20)
        )
