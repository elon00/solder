import LeanVerify.Invariants
namespace LeanVerify
theorem solder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solderMint st amt val = none := by
  simp [solderMint, hLock]

theorem solder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solderUnitCostWei) : solderMint st amt val = none := by
  unfold solderMint
  simp [Nat.not_le_of_lt hUnder]

theorem solder_zero_owner_rejected (st : ContractState) :
    solderAcceptOwner st 0 = none := by
  simp [solderAcceptOwner]
end LeanVerify
