import LeanVerify.Invariants
namespace LeanVerify
theorem conduit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : conduitMint st amt val = none := by
  simp [conduitMint, hLock]

theorem conduit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * conduitUnitCostWei) : conduitMint st amt val = none := by
  unfold conduitMint
  simp [Nat.not_le_of_lt hUnder]

theorem conduit_zero_owner_rejected (st : ContractState) :
    conduitAcceptOwner st 0 = none := by
  simp [conduitAcceptOwner]
end LeanVerify
