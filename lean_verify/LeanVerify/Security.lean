import LeanVerify.Invariants
namespace LeanVerify
theorem geoloc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : geolocMint st amt val = none := by
  simp [geolocMint, hLock]

theorem geoloc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * geolocUnitCostWei) : geolocMint st amt val = none := by
  unfold geolocMint
  simp [Nat.not_le_of_lt hUnder]

theorem geoloc_zero_owner_rejected (st : ContractState) :
    geolocAcceptOwner st 0 = none := by
  simp [geolocAcceptOwner]
end LeanVerify
