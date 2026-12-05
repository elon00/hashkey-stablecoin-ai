import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_stablecoin_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_stablecoin_aiMint st amt val = none := by
  simp [hashkey_stablecoin_aiMint, hLock]

theorem hashkey_stablecoin_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_stablecoin_aiUnitCostWei) : hashkey_stablecoin_aiMint st amt val = none := by
  unfold hashkey_stablecoin_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_stablecoin_ai_zero_owner_rejected (st : ContractState) :
    hashkey_stablecoin_aiAcceptOwner st 0 = none := by
  simp [hashkey_stablecoin_aiAcceptOwner]
end LeanVerify
