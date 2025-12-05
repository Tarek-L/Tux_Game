import asyncio
import time

async def fetch_data():
    print("Start fetching...")
    await asyncio.sleep(2) 
    print("Finished fetching!")
    return "DATA"

async def yap():
    print("started yappin")
    time.sleep(1) 
    print("stopped yapping")

async def main():
    start = time.time()
    
    result = fetch_data() 
    
    print(f"Result type: {type(result)}")
    print(f"Did we get data? {result}")

    print("Starting yaps...")
    for _ in range(3):
        await yap()
    #yap_tasks = [yap() for _ in range(3)]
    #asyncio.gather(*yap_tasks)

    end = time.time()
    print(f"Total Time taken: {end - start:.4f} seconds")

if __name__ == "__main__":
    asyncio.run(main())
