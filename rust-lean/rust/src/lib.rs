#![no_std]

/// Moves `amount` from Alice to Bob.
pub fn transfer(alice: u64, bob: u64, amount: u64) -> (u64, u64) {
    (alice - amount, bob + amount)
}

/// Moves nothing.
pub fn transfer_lazy(alice: u64, bob: u64, _amount: u64) -> (u64, u64) {
    (alice, bob)
}

/// The JDK bug: `low + high` may overflow.
pub fn mid_broken(low: u32, high: u32) -> u32 {
    (low + high) / 2
}

pub fn mid_safe(low: u32, high: u32) -> u32 {
    low + (high - low) / 2
}
