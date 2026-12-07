-- Grounded in certhia-creeper-traverser (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def certhia_creeper_traverserUnitCostWei : Nat := 100000
def certhia_creeper_traverserMaxCap : Nat := 10000
def certhia_creeper_traverserDecimals : Nat := 18
inductive CerthiaCreeperTraverserErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
