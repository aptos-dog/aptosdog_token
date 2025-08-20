module aptosdog::aptosdog {
    use std::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_account;

    struct AptosDog has drop, store {}

    /// Initialize the token type and mint supply
    public entry fun init(account: &signer) {
        let account_addr = signer::address_of(account);

        coin::register<AptosDog>(account);

        coin::initialize<AptosDog>(
            account,
            b"Aptos Dog",   // name
            b"APTDOG",      // symbol
            8,              // decimals
            true            // monitor supply
        );

        coin::mint<AptosDog>(
            account,
            10_000_000_000 * 100_000_000, // 10B * 10^8
            account_addr
        );
    }

    public entry fun register(account: &signer) {
        coin::register<AptosDog>(account);
    }
}
