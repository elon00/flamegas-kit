import LeanVerify.Invariants
namespace LeanVerify
theorem flamegas_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flamegas_kitMint st amt val = none := by
  simp [flamegas_kitMint, hLock]

theorem flamegas_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flamegas_kitUnitCostWei) : flamegas_kitMint st amt val = none := by
  unfold flamegas_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem flamegas_kit_zero_owner_rejected (st : ContractState) :
    flamegas_kitAcceptOwner st 0 = none := by
  simp [flamegas_kitAcceptOwner]
end LeanVerify
