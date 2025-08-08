module MyModule::CryptoPiggyBank {

    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;
    use aptos_std::block;
    use aptos_std::timestamp;

    struct PiggyBank has key {
        coins: coin::Coin<AptosCoin>,
        unlock_type: u8,
        unlock_value: u64,
    }

    public fun lock_funds(user: &signer, unlock_type: u8, unlock_value: u64, amount: u64) {
        let coins = coin::withdraw<AptosCoin>(user, amount);
        move_to(user, PiggyBank { coins, unlock_type, unlock_value });
    }

   
}

