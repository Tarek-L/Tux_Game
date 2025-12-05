def add_to_cart(price, cart=[]):
    cart.append(price)
    return cart

# Customer 1 buys something for 1.10 and 2.20
my_cart = add_to_cart(1.1)
my_cart = add_to_cart(2.2)

# Customer 2 (A new person!) buys something for 5.00
new_customer_cart = add_to_cart(5.0)

print(f"New Customer Cart: {new_customer_cart} ??")

total = sum(my_cart)
if total == 3.3:
    print("Total is 3.30")
else:
    print(f"Error! Total is: {total} why ?")
