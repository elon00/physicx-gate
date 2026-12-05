import LeanVerify.Invariants
namespace LeanVerify
theorem physicx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physicx_gateMint st amt val = none := by
  simp [physicx_gateMint, hLock]

theorem physicx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physicx_gateUnitCostWei) : physicx_gateMint st amt val = none := by
  unfold physicx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem physicx_gate_zero_owner_rejected (st : ContractState) :
    physicx_gateAcceptOwner st 0 = none := by
  simp [physicx_gateAcceptOwner]
end LeanVerify
