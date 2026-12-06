import LeanVerify.Invariants
namespace LeanVerify
theorem valpax_lupine_consensus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : valpax_lupine_consensusMint st amt val = none := by
  simp [valpax_lupine_consensusMint, hLock]

theorem valpax_lupine_consensus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * valpax_lupine_consensusUnitCostWei) : valpax_lupine_consensusMint st amt val = none := by
  unfold valpax_lupine_consensusMint
  simp [Nat.not_le_of_lt hUnder]

theorem valpax_lupine_consensus_zero_owner_rejected (st : ContractState) :
    valpax_lupine_consensusAcceptOwner st 0 = none := by
  simp [valpax_lupine_consensusAcceptOwner]
end LeanVerify
