import json
from pathlib import Path

ROOT = Path(__file__).parents[2]

def test_arm_template_is_valid_json_and_has_core_resources():
    doc = json.loads((ROOT / 'infra/azurestack/azuredeploy.json').read_text())
    types = {r['type'] for r in doc['resources']}
    assert {'Microsoft.Network/virtualNetworks','Microsoft.Network/networkSecurityGroups','Microsoft.Compute/virtualMachines'} <= types

def test_no_real_trade_defaults():
    assert 'paper' in (ROOT / 'docker-compose.yml').read_text().lower()

def test_health_scripts_exist():
    assert (ROOT/'scripts/health_check.sh').exists()
    assert (ROOT/'scripts/health_check.ps1').exists()
