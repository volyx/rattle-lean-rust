//! Tests that somebody thought of. All green, even for the version that moves no money.
use verified_math::*;

#[test]
fn total_is_kept() {
    for (alice, bob, amount) in [(100, 50, 30), (10, 0, 10), (7, 7, 0)] {
        let (a, b) = transfer(alice, bob, amount);
        assert_eq!(a + b, alice + bob);
        let (a, b) = transfer_lazy(alice, bob, amount);
        assert_eq!(a + b, alice + bob);
    }
}
