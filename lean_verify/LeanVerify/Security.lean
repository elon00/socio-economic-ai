import LeanVerify.Invariants
namespace LeanVerify
theorem socio_economic_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socio_economic_aiMint st amt val = none := by
  simp [socio_economic_aiMint, hLock]

theorem socio_economic_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socio_economic_aiUnitCostWei) : socio_economic_aiMint st amt val = none := by
  unfold socio_economic_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem socio_economic_ai_zero_owner_rejected (st : ContractState) :
    socio_economic_aiAcceptOwner st 0 = none := by
  simp [socio_economic_aiAcceptOwner]
end LeanVerify
