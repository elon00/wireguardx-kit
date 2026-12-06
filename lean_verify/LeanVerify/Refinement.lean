import LeanVerify.Correctness
namespace LeanVerify
def wireguardx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireguardx_kitMint wireguardx_kitInit 2 (2 * wireguardx_kitUnitCostWei)).isSome = true := by decide
example : wireguardx_kitMint { wireguardx_kitInit with locked := 2 } 1 wireguardx_kitUnitCostWei = none := by decide
example : wireguardx_kitAcceptOwner wireguardx_kitInit 0 = none := by decide
end LeanVerify
