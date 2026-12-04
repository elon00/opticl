-- Grounded in opticl (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def opticlUnitCostWei : Nat := 1
def opticlMaxCap : Nat := 10000
def opticlDecimals : Nat := 9
inductive OpticlErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
