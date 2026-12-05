import LeanVerify.Correctness
namespace LeanVerify
def flamegas_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flamegas_kitMint flamegas_kitInit 2 (2 * flamegas_kitUnitCostWei)).isSome = true := by decide
example : flamegas_kitMint { flamegas_kitInit with locked := 2 } 1 flamegas_kitUnitCostWei = none := by decide
example : flamegas_kitAcceptOwner flamegas_kitInit 0 = none := by decide
end LeanVerify
