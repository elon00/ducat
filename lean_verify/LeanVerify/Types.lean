-- Grounded in ducat (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ducatUnitCostWei : Nat := 1
def ducatMaxCap : Nat := 10000
def ducatDecimals : Nat := 9
inductive DucatErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
