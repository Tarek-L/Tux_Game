fn main() {
    let mut bass = String::from("Red-colored Axe Bass");

    let r1 = &mut bass; 
    // cant create 2 mutable refrences of same object bass
    let r2 = &mut bass; 
    
    r1.push_str(" with new strings");
    r2.push_str(" and a sticker"); 
}