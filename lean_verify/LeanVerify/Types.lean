-- Grounded in screenz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def screenzUnitCostWei : Nat := 1
def screenzMaxCap : Nat := 10000
def screenzDecimals : Nat := 9
inductive ScreenzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
