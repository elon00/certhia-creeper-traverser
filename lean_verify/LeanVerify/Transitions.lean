import LeanVerify.State
namespace LeanVerify
def certhia_creeper_traverserMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * certhia_creeper_traverserUnitCostWei then none
  else if st.totalSupply + amount > certhia_creeper_traverserMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def certhia_creeper_traverserAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
