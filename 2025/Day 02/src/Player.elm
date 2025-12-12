module Player exposing (..)


type alias PlayerState =
    { health : Int
    , inventory : List String
    }


init : PlayerState
init =
    { health = 100
    , inventory = []
    }


updateHealth : Int -> PlayerState -> PlayerState
updateHealth delta state =
    { state | health = max 0 (state.health + delta) }


addItems : List String -> PlayerState -> PlayerState
addItems items state =
    { state | inventory = state.inventory ++ items }


removeItem : String -> PlayerState -> PlayerState
removeItem item state =
    { state | inventory = List.filter (\i -> i /= item) state.inventory }


hasItem : String -> PlayerState -> Bool
hasItem item state =
    List.member item state.inventory


isDead : PlayerState -> Bool
isDead state =
    state.health <= 0
