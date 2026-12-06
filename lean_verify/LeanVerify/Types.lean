-- Grounded in memristor-crossbar-vmm (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def memristor_crossbar_vmmUnitCostWei : Nat := 100000
def memristor_crossbar_vmmMaxCap : Nat := 10000
def memristor_crossbar_vmmDecimals : Nat := 18
inductive MemristorCrossbarVmmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
