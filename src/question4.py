# CW2, QUESTION 4

# a. (5 marks)

def next_permutation(xs):
    n = len(xs)

    i = n - 2 
    while i >= 0 and xs[i] >= xs[i + 1]:
        i -= 1 

    if i < 0:
        return None 
        
    j = n - 1
    while xs[j] <= xs[i]:
        j -= 1 

    xs[i],xs[j] = xs[j],xs[i]

    left,right = i + 1, n - 1
    while left < right:
        xs[left], xs[right] =  xs[right], xs[left]
        left += 1
        right -= 1

    return xs   

   

# b. (5 marks)
def nth_permutation(xs, n):
    result = []
    k = len(xs)
    used = []
    for ys in range (k):
        used.append(False)  # Track which elements have been used
    
    while k > 0:
        # Step 1: Calculate factorial of (k-1)
        fact = 1
        for i in range(1, k):  # Compute factorial iteratively
            fact *= i

        # Step 2: Determine the index for the current element
        index = n // fact
        count = -1
        for i in range(len(xs)):
            if not used[i]:
                count += 1
            if count == index:
                result.append(xs[i])
                used[i] = True
                break

        # Step 3: Update n and reduce k
        n %= fact
        k -= 1

    return result


if __name__ == '__main__':
    print(next_permutation([3,1,2,4]))    # [3,1,4,2]
    print(nth_permutation([0,1,2], 3))    # [1,2,0]
    print(nth_permutation([1,2,3,4], 12)) # [3,1,2,4]
   
