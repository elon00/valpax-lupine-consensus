-- Grounded in valpax-lupine-consensus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def valpax_lupine_consensusUnitCostWei : Nat := 100000
def valpax_lupine_consensusMaxCap : Nat := 10000
def valpax_lupine_consensusDecimals : Nat := 18
inductive ValpaxLupineConsensusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
