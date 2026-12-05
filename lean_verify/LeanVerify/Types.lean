-- Grounded in ethmumbai-conway-engine-ai (contracts/EMCONWAYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_conway_engine_aiUnitCostWei : Nat := 100000
def ethmumbai_conway_engine_aiMaxCap : Nat := 10000
def ethmumbai_conway_engine_aiDecimals : Nat := 9
inductive EthmumbaiConwayEngineAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
