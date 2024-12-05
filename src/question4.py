# CW2, QUESTION 4

# a. (5 marks)
#This calculates next permutation of the next lexicographical permutation of a list 
def next_permutation(xs):
    #get length of the list 
    n = len(xs)

#We are going to tart from the second last element and recursively move to the left to the first number
#Pivot point is the smaller number to its right 
    i = n - 2 
    while i >= 0 and xs[i] >= xs[i + 1]:
        i -= 1 

    if i < 0:
        return None #list is sorted in descending order and no permutation possible 
        #Finding the smallest number larger than the pivot
    j = n - 1
    while xs[j] <= xs[i]:
        j -= 1 
 #Now we swap it 
    xs[i],xs[j] = xs[j],xs[i]

 #Reverse the right part of the list to ensure the smallest lexicographical order.
    left,right = i + 1, n - 1
    while left < right:
        xs[left], xs[right] =  xs[right], xs[left]
        left += 1
        right -= 1
#return the modified list
    return xs   

   

# b. (5 marks)
def nth_permutation(xs, n):
    result = [] # To store the nth permutation 
    k = len(xs) # elements in input list 
    used = [] # boolean array to check which array is being used 
    for ys in range (k):
        used.append(False) # if no elements are used

   # there are elements left to be placed in permutation
    while k > 0:
       
       # Calculating the factorial of  (k-1) which gives the number of permutations 
        fact = 1
        for i in range(1, k):  
            fact *= i

        # to determine which block of permtation it lies in (nt pos)
        index = n // fact#int division to find index 
        count = -1
        for i in range(len(xs)):
            if not used[i]:  #Considering the element which have not been used 
                count += 1
            if count == index:
                result.append(xs[i])
                used[i] = True
                break
# Exit the loop since element has been placed 
       
        n %= fact
        #Decreasing k by 1 because we alredy placed element in result 
        k -= 1
#List which has been returned contains nth permuttion of the list 
    return result


if __name__ == '__main__':
    print(next_permutation([3,1,2,4]))    # [3,1,4,2]
    print(nth_permutation([0,1,2], 3))    # [1,2,0]
    print(nth_permutation([1,2,3,4], 12)) # [3,1,2,4]
   
