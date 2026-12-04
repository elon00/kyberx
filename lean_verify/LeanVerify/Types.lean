-- Grounded in kyberx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kyberxUnitCostWei : Nat := 1
def kyberxMaxCap : Nat := 10000
def kyberxDecimals : Nat := 9
inductive KyberxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
