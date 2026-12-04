import LeanVerify.Invariants
namespace LeanVerify
theorem kyberx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kyberxMint st amt val = none := by
  simp [kyberxMint, hLock]

theorem kyberx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kyberxUnitCostWei) : kyberxMint st amt val = none := by
  unfold kyberxMint
  simp [Nat.not_le_of_lt hUnder]

theorem kyberx_zero_owner_rejected (st : ContractState) :
    kyberxAcceptOwner st 0 = none := by
  simp [kyberxAcceptOwner]
end LeanVerify
