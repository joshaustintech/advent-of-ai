module Model exposing (..)


type alias Model =
    { node : StoryNode
    , playerState : PlayerState
    , companionName : String
    , villainName : String
    , achievements : List Achievement
    , unlockedAchievements : List String
    , ending : Maybe Ending
    }


type alias PlayerState =
    { health : Int
    , inventory : List String
    }


type StoryNode
    = Start
    | Village
    | Forest
    | Cave
    | Lake
    | Mountain
    | Workshop
    | Tower
    | Finale


type Ending
    = Victory
    | Frozen
    | Defeated


type alias Achievement =
    { id : String
    , name : String
    , description : String
    }


type Msg
    = Choose StoryNode Int (List String) (List String)
    | UseItem String StoryNode Int (List String) (List String)
    | Restart


type alias ProceduralData =
    { companionName : String
    , villainName : String
    , achievements : List Achievement
    }
