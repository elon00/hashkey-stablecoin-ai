import LeanVerify.Correctness
namespace LeanVerify
def hashkey_stablecoin_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_stablecoin_aiMint hashkey_stablecoin_aiInit 2 (2 * hashkey_stablecoin_aiUnitCostWei)).isSome = true := by decide
example : hashkey_stablecoin_aiMint { hashkey_stablecoin_aiInit with locked := 2 } 1 hashkey_stablecoin_aiUnitCostWei = none := by decide
example : hashkey_stablecoin_aiAcceptOwner hashkey_stablecoin_aiInit 0 = none := by decide
end LeanVerify
