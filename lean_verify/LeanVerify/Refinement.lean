import LeanVerify.Correctness
namespace LeanVerify
def geolocInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (geolocMint geolocInit 2 (2 * geolocUnitCostWei)).isSome = true := by decide
example : geolocMint { geolocInit with locked := 2 } 1 geolocUnitCostWei = none := by decide
example : geolocAcceptOwner geolocInit 0 = none := by decide
end LeanVerify
