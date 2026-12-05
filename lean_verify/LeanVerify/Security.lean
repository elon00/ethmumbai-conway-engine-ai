import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_conway_engine_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_conway_engine_aiMint st amt val = none := by
  simp [ethmumbai_conway_engine_aiMint, hLock]

theorem ethmumbai_conway_engine_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_conway_engine_aiUnitCostWei) : ethmumbai_conway_engine_aiMint st amt val = none := by
  unfold ethmumbai_conway_engine_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_conway_engine_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_conway_engine_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_conway_engine_aiAcceptOwner]
end LeanVerify
