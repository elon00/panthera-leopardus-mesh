-- Grounded in panthera-leopardus-mesh (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def panthera_leopardus_meshUnitCostWei : Nat := 100000
def panthera_leopardus_meshMaxCap : Nat := 10000
def panthera_leopardus_meshDecimals : Nat := 18
inductive PantheraLeopardusMeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
