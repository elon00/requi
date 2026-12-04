import LeanVerify.Invariants
namespace LeanVerify
theorem requi_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : requiMint st amt val = none := by
  simp [requiMint, hLock]

theorem requi_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * requiUnitCostWei) : requiMint st amt val = none := by
  unfold requiMint
  simp [Nat.not_le_of_lt hUnder]

theorem requi_zero_owner_rejected (st : ContractState) :
    requiAcceptOwner st 0 = none := by
  simp [requiAcceptOwner]
end LeanVerify
