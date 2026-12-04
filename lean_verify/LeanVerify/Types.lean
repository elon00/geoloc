-- Grounded in geoloc (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def geolocUnitCostWei : Nat := 100000
def geolocMaxCap : Nat := 10000
def geolocDecimals : Nat := 18
inductive GeolocErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
