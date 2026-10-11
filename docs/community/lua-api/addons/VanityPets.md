# VanityPets

[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)

Collectibles tab listing vanity pets (known and unknown) with a model preview and summon/dismiss.

*Files:* `VanityPets.lua`, `VanityPets.xml`, `toc.xml` · 336 lines of Lua

## Server-driven state it needs

- CollectiblesLib.GetVanityPetList() (nSpellId, strName, bIsKnown...), GameLib.GetPlayerPets() to detect the currently summoned pet, CollectiblesLib.HasPurchasedAllStorePets()
- Events: AbilityBookChange (rebuild list), StoreLinksRefresh

## Notable logic

- Summon calls GameLib.SummonVanityPet(id) (ClientSummonVanityPet per trace), is skipped while the player IsCasting(), and closes the Collectibles window.
- The Summon button is enabled only for bIsKnown pets. A pet counts as summoned when a unit in GetPlayerPets() has the same name.
- The pet list refreshes on AbilityBookChange, so newly learned pet spells should arrive as ability book updates (inferred).
- 'Purchase more pets' shows when StoreLink Pets is valid and not all store pets are owned.

## Events it listens to

| Event | Trigger | Server message(s) |
|---|---|---|
| [AbilityBookChange](../events/A.md#ev-abilitybookchange) | traced (direct) | ServerActionSetClearCache, ServerAbilityPoints, ServerSpellUpdate |
| [GenericEvent_CollectablesClose](../events/G.md#ev-genericevent-collectablesclose) | addon (Lua generic event) |  |
| [GenericEvent_CollectablesReady](../events/G.md#ev-genericevent-collectablesready) | addon (Lua generic event) |  |
| [GenericEvent_VanityPetsChecked](../events/G.md#ev-genericevent-vanitypetschecked) | unknown |  |
| [GenericEvent_VanityPetsUnchecked](../events/G.md#ev-genericevent-vanitypetsunchecked) | unknown |  |
| [StoreLinksRefresh](../events/S.md#ev-storelinksrefresh) | traced (direct) | ServerStoreFinalise |

## Events it fires (Event_FireGenericEvent)

[GenericEvent_CloseCollectablesWindow](../events/G.md#ev-genericevent-closecollectableswindow), [GenericEvent_RegisterCollectableWindow](../events/G.md#ev-genericevent-registercollectablewindow), [GenericEvent_RequestCollectablesReady](../events/G.md#ev-genericevent-requestcollectablesready)

## API calls

| Library / type | Function | Calls | Client message sent (trace) |
|---|---|---|---|
| [Apollo](../libraries/Apollo.md) | [BeginDragDrop](../libraries/Apollo.md#fn-begindragdrop) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [GetString](../libraries/Apollo.md#fn-getstring) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [LoadForm](../libraries/Apollo.md#fn-loadform) | 2 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterAddon](../libraries/Apollo.md#fn-registeraddon) | 1 |  |
| [Apollo](../libraries/Apollo.md) | [RegisterEventHandler](../libraries/Apollo.md#fn-registereventhandler) | 6 |  |
| [ApolloColor](../libraries/ApolloColor.md) | [new](../libraries/ApolloColor.md#fn-new) | 2 |  |
| [Button](../libraries/Button.md) | [SetCheck](../libraries/Button.md#m-setcheck) | 2 |  |
| [CollectiblesLib](../libraries/CollectiblesLib.md) | [GetVanityPetList](../libraries/CollectiblesLib.md#fn-getvanitypetlist) | 1 |  |
| [CollectiblesLib](../libraries/CollectiblesLib.md) | [HasPurchasedAllStorePets](../libraries/CollectiblesLib.md#fn-haspurchasedallstorepets) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetCostumeToCreatureId](../libraries/CostumeWindow.md#m-setcostumetocreatureid) | 1 |  |
| [CostumeWindow](../libraries/CostumeWindow.md) | [SetModelSequence](../libraries/CostumeWindow.md#m-setmodelsequence) | 1 |  |
| [EditBox](../libraries/EditBox.md) | [ClearText](../libraries/EditBox.md#m-cleartext) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerPets](../libraries/GameLib.md#fn-getplayerpets) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [GetPlayerUnit](../libraries/GameLib.md#fn-getplayerunit) | 1 |  |
| [GameLib](../libraries/GameLib.md) | [SummonVanityPet](../libraries/GameLib.md#fn-summonvanitypet) | 1 | ClientSummonVanityPet |
| [Global](../libraries/Global.md) | [Event_FireGenericEvent](../libraries/Global.md#fn-event-firegenericevent) | 3 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [IsLinkValid](../libraries/StorefrontLib.md#fn-islinkvalid) | 1 |  |
| [StorefrontLib](../libraries/StorefrontLib.md) | [OpenLink](../libraries/StorefrontLib.md#fn-openlink) | 1 |  |
| [Unit](../libraries/Unit.md) | [IsCasting](../libraries/Unit.md#m-iscasting) | 1 |  |
| [Window](../libraries/Window.md) | [ArrangeChildrenVert](../libraries/Window.md#m-arrangechildrenvert) | 1 |  |
| [Window](../libraries/Window.md) | [Destroy](../libraries/Window.md#m-destroy) | 1 |  |
| [Window](../libraries/Window.md) | [DestroyChildren](../libraries/Window.md#m-destroychildren) | 1 |  |
| [Window](../libraries/Window.md) | [Enable](../libraries/Window.md#m-enable) | 3 |  |
| [Window](../libraries/Window.md) | [FindChild](../libraries/Window.md#m-findchild) | 33 |  |
| [Window](../libraries/Window.md) | [GetChildren](../libraries/Window.md#m-getchildren) | 1 |  |
| [Window](../libraries/Window.md) | [GetData](../libraries/Window.md#m-getdata) | 11 |  |
| [Window](../libraries/Window.md) | [GetName](../libraries/Window.md#m-getname) | 1 |  |
| [Window](../libraries/Window.md) | [GetParent](../libraries/Window.md#m-getparent) | 2 |  |
| [Window](../libraries/Window.md) | [GetSprite](../libraries/Window.md#m-getsprite) | 1 |  |
| [Window](../libraries/Window.md) | [GetText](../libraries/Window.md#m-gettext) | 2 |  |
| [Window](../libraries/Window.md) | [RecalculateContentExtents](../libraries/Window.md#m-recalculatecontentextents) | 1 |  |
| [Window](../libraries/Window.md) | [SetData](../libraries/Window.md#m-setdata) | 4 |  |
| [Window](../libraries/Window.md) | [SetSprite](../libraries/Window.md#m-setsprite) | 1 |  |
| [Window](../libraries/Window.md) | [SetText](../libraries/Window.md#m-settext) | 2 |  |
| [Window](../libraries/Window.md) | [SetTextColor](../libraries/Window.md#m-settextcolor) | 2 |  |
| [Window](../libraries/Window.md) | [SetVScrollPos](../libraries/Window.md#m-setvscrollpos) | 1 |  |
| [Window](../libraries/Window.md) | [Show](../libraries/Window.md#m-show) | 19 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [CreateFromFile](../libraries/XmlDoc.md#fn-createfromfile) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [IsLoaded](../libraries/XmlDoc.md#m-isloaded) | 1 |  |
| [XmlDoc](../libraries/XmlDoc.md) | [RegisterCallback](../libraries/XmlDoc.md#m-registercallback) | 1 |  |

## Window events used in its forms

`ButtonSignal` (4), `ButtonHoldBegin` (2), `ButtonUp` (2), `ButtonUpCancel` (2), `ButtonCheck` (2), `ModelLoaded` (1), `ButtonUncheck` (1), `EditBoxChanged` (1), `QueryBeginDragDrop` (1), `MouseButtonUp` (1)
