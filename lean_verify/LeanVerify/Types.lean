-- Grounded in hashkey-stablecoin-ai (contracts/HKUSDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_stablecoin_aiUnitCostWei : Nat := 100000
def hashkey_stablecoin_aiMaxCap : Nat := 10000
def hashkey_stablecoin_aiDecimals : Nat := 9
inductive HashkeyStablecoinAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
