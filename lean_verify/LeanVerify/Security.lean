import LeanVerify.Invariants
namespace LeanVerify
theorem autofx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : autofx_gateMint st amt val = none := by
  simp [autofx_gateMint, hLock]

theorem autofx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * autofx_gateUnitCostWei) : autofx_gateMint st amt val = none := by
  unfold autofx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem autofx_gate_zero_owner_rejected (st : ContractState) :
    autofx_gateAcceptOwner st 0 = none := by
  simp [autofx_gateAcceptOwner]
end LeanVerify
