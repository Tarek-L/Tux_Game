package main

import ( 
	"fmt"
	"runtime/debug"
)

func main() {
    // We create a slice with length 2 and capacity 2 (The "Limit")
    data := make([]int, 2, 2)
    data[0] = 1
    data[1] = 2

    // Print the memory address of the first element
    fmt.Printf("Address before append: %p\n", &data[0])

    // We append one more item, surpassing the capacity
    data = append(data, 3)

    // Print the address again
    fmt.Printf("Address after append:  %p ??\n", &data[0])

	// 1. SET THE LIMIT (Example: 10 MB)
	// We use debug.SetMemoryLimit. The input is in bytes.
	const limit = 10 * 1024 * 1024 // 10 MiB 
    //const limit = 256 
	debug.SetMemoryLimit(limit)

	fmt.Printf("Memory Limit set to: %d bytes\n", limit)

	// 2. ALLOCATE JUST UNDER THE LIMIT
	// We allocate a slice of 6 million integers.
	// On 64-bit systems, 1 int = 8 bytes.
	// We want to fill about 6MB of memory.
	// 6MB / 8 bytes = 750,000 ints.
	initialSize := 750_000
	//initialSize := 17
	
	// Create slice with len and cap = initialSize
	mySlice := make([]int, initialSize)
	
	// Fill it with data so it's "live" memory
	for i := 0; i < len(mySlice); i++ {
		mySlice[i] = i
	}

	fmt.Printf("Current Slice Length: %d\n", len(mySlice))
	fmt.Printf("Current Slice Cap:    %d\n", cap(mySlice))
	
	// Calculate current memory usage for the slice
	// 750,000 * 8 bytes = 6,000,000 bytes (6MB)
	// This fits comfortably inside our 10MB limit.
	fmt.Println("Status: Safe. Memory is within limits.")
	fmt.Println("---")
	fmt.Println("Attempting to add ONE element...")

	// 3. THE TRIGGER
	// Appending 1 item forces the slice to grow.
	// Go's growth strategy roughly doubles capacity for smaller slices.
	// New Cap will be ~1.5 million ints = ~12 MB.
	// 12 MB is > 10 MB Limit.
	
	// Since the old array (6MB) and the new array (12MB) must both exist
	// briefly during the copy, and the resulting live object (12MB)
	// is larger than the limit, the runtime should Panic.
	mySlice = append(mySlice, 999)

	fmt.Println("Success! (If you see this, the limit wasn't enforced strictly)")
	fmt.Printf("New Slice Cap: %d\n", cap(mySlice))
}
