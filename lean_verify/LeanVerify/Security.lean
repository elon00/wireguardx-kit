import LeanVerify.Invariants
namespace LeanVerify
theorem wireguardx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireguardx_kitMint st amt val = none := by
  simp [wireguardx_kitMint, hLock]

theorem wireguardx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireguardx_kitUnitCostWei) : wireguardx_kitMint st amt val = none := by
  unfold wireguardx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem wireguardx_kit_zero_owner_rejected (st : ContractState) :
    wireguardx_kitAcceptOwner st 0 = none := by
  simp [wireguardx_kitAcceptOwner]
end LeanVerify
