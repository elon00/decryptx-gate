import LeanVerify.Invariants
namespace LeanVerify
theorem decryptx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : decryptx_gateMint st amt val = none := by
  simp [decryptx_gateMint, hLock]

theorem decryptx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * decryptx_gateUnitCostWei) : decryptx_gateMint st amt val = none := by
  unfold decryptx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem decryptx_gate_zero_owner_rejected (st : ContractState) :
    decryptx_gateAcceptOwner st 0 = none := by
  simp [decryptx_gateAcceptOwner]
end LeanVerify
