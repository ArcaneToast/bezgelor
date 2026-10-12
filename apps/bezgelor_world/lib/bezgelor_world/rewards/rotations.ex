defmodule BezgelorWorld.Rewards.Rotations do
  @moduledoc """
  Reward rotations: the bonus rewards a piece of content (a dungeon, an expedition,
  a battleground) offers for a limited time (`RewardRotationContent`, `RewardRotationItem`,
  `RewardRotationEssence`, `RewardRotationModifier`, `MatchTypeRewardRotationContent`).

  The client asks (`ClientRewardRotationsRequestUpdate`, a content type) and the server
  answers with `ServerRewardRotations` (what is on offer now) and
  `ServerRewardRotationLockedList` (what the character has already received this rotation).
  **We offer no rotations**: both lists are empty, which ends the client's wait and shows no
  bonus. Building the rotation schedule (which content, which reward, when it turns over)
  and paying the bonus out of the matching rewards is a follow-up (GitHub enhancement
  "Reward rotations"); the packets are oracle-tested so it only needs the data.
  """

  alias BezgelorProtocol.Packets.World.{ServerRewardRotationLockedList, ServerRewardRotations}

  @doc "The packets answering a rotation request for `content_type`."
  @spec packets(map(), integer()) :: [struct()]
  def packets(_ctx, _content_type) do
    [%ServerRewardRotations{rotations: []}, %ServerRewardRotationLockedList{rewards: []}]
  end
end
