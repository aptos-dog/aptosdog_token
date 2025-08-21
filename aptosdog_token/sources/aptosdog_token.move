module aptosdog::aptosdog_token {
    use std::signer;
    use std::string;
    use aptos_framework::coin;

    struct AptosDog has store, drop {}

    struct Capabilities has key {
        mint: coin::MintCapability<AptosDog>,
        burn: coin::BurnCapability<AptosDog>,
        freeze: coin::FreezeCapability<AptosDog>,
    }

    public entry fun initialize(account: &signer) {
        let (burn_cap, freeze_cap, mint_cap) = coin::initialize<AptosDog>(
            account,
            string::utf8(b"Aptos Dog"),   // name
            string::utf8(b"APTDOG"),      // symbol
            8,                            // decimals
            true                          // monitor supply
        );

        move_to(account, Capabilities { mint: mint_cap, burn: burn_cap, freeze: freeze_cap });
    }

    public entry fun mint(account: &signer, amount: u64, recipient: address) acquires Capabilities {
        let caps = borrow_global<Capabilities>(signer::address_of(account));
        let coins = coin::mint<AptosDog>(amount, &caps.mint);
        coin::deposit<AptosDog>(recipient, coins);
    }
}
