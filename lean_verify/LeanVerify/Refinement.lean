import LeanVerify.Correctness
namespace LeanVerify
def opticlInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (opticlMint opticlInit 2 (2 * opticlUnitCostWei)).isSome = true := by decide
example : opticlMint { opticlInit with locked := 2 } 1 opticlUnitCostWei = none := by decide
example : opticlAcceptOwner opticlInit 0 = none := by decide
end LeanVerify
