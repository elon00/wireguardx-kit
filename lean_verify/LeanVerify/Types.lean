-- Grounded in wireguardx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wireguardx_kitUnitCostWei : Nat := 100000
def wireguardx_kitMaxCap : Nat := 10000
def wireguardx_kitDecimals : Nat := 18
inductive WireguardxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
