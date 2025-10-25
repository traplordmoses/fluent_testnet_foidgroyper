# FoidGroyper (FG65FT) — Fluent Testnet ERC-20

Simple ERC-20 deployed to the Fluent testnet using Foundry.

- **Token Name:** FoidGroyper65FagTalk
- **Symbol:** FG65FT
- **Decimals:** 18
- **Initial Supply:** 65,656,565 FG65FT (minted to `OWNER`)
- **Chain:** Fluent Testnet (Chain ID 20994)
- **Contract:** <add address once deployed>
- **Explorer:** https://testnet.fluentscan.xyz/

## Stack

- **Foundry** (forge/cast/anvil)
- **OpenZeppelin Contracts** (ERC20)

## Setup

```bash
git clone git@github.com:traplordmoses/fluent_testnet_foidgroyper.git
cd fluent_testnet_foidgroyper

# (optional) If lib/ is not committed:
forge install openzeppelin/openzeppelin-contracts forge-std/forge-std

cp .env.example .env
# fill in PRIVATE_KEY, OWNER, etc.

Build & Test

forge build
forge test -vv

Deploy (Fluent Testnet)

source .env

forge create src/MyToken.sol:MyToken \
  --rpc-url "$FLUENT_RPC" \
  --chain-id "$CHAIN_ID" \
  --private-key "$PRIVATE_KEY" \
  --constructor-args "$TOKEN_NAME" "$TOKEN_SYMBOL" "$OWNER" "$INITIAL_SUPPLY_WEI" \
  --broadcast

Verify (Blockscout)

forge verify-contract \
  --chain-id "$CHAIN_ID" \
  --watch \
  <DEPLOYED_CONTRACT_ADDRESS> \
  src/MyToken.sol:MyToken \
  --verifier blockscout \
  --verifier-url https://testnet.fluentscan.xyz/api/ \
  --constructor-args $(cast abi-encode "constructor(string,string,address,uint256)" \
    "$TOKEN_NAME" "$TOKEN_SYMBOL" "$OWNER" "$INITIAL_SUPPLY_WEI")

Interact

ADDR=<DEPLOYED_CONTRACT_ADDRESS>
cast call $ADDR "name()(string)" --rpc-url "$FLUENT_RPC"
cast call $ADDR "symbol()(string)" --rpc-url "$FLUENT_RPC"
cast call $ADDR "totalSupply()(uint256)" --rpc-url "$FLUENT_RPC"

# transfer 1 token
cast send $ADDR "transfer(address,uint256)" 0xRecipient 1000000000000000000 \
  --private-key "$PRIVATE_KEY" --rpc-url "$FLUENT_RPC"

License

---

If you want, I can also add a small `script/Deploy.s.sol` that reads env vars so you can do `forge script ... --broadcast` instead of `forge create`.
::contentReference[oaicite:0]{index=0}
