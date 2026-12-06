-- Grounded in socio-economic-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def socio_economic_aiUnitCostWei : Nat := 1
def socio_economic_aiMaxCap : Nat := 10000
def socio_economic_aiDecimals : Nat := 9
inductive SocioEconomicAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
