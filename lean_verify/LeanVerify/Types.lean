-- Grounded in flamegas-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flamegas_kitUnitCostWei : Nat := 100000
def flamegas_kitMaxCap : Nat := 10000
def flamegas_kitDecimals : Nat := 18
inductive FlamegasKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
