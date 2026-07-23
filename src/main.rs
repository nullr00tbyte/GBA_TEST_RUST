#![no_std]
#![no_main]

use gba::RUST_IRQ_HANDLER;

#[panic_handler]
fn panic_handler(_: &core::panic::PanicInfo) -> ! {
    loop {}
}

#[no_mangle]
extern "C" fn main() -> ! {
    let _ = &RUST_IRQ_HANDLER;
    loop {}
}
