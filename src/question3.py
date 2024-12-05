# CW2, QUESTION 3

class RoseTree:

# a. (5 marks)
#Rose tree is a type of tree whre each node can have multiple children
    def __init__(self, tree):
       #Constructor is used to initialize the RoseTree obj
       #These parameters express tge entire tree in tuples
       self.tree = tree #Storing the root of the tree and child node
       self.stack = [] #Initializing an empty stach to traverse later

    def __getitem__(self, xs):
        # Using sequence of indices we can acess the elements of the tree
        # `xs` is a list of integers representing the path to a specific node.
        current = self.tree
        try:
            #Traverse the tree utilising the indices specified in the list `XS`.
            for index in xs:
                current = current[1][index]#CXhild note at the index
            return current[0]#return value of the node 
        except:
            raise IndexError("Index Out of Bounds")
           # If an invalid index is met, raise an IndexError.




       


# b. (5 marks)
    def __iter__(self):
        #With this method we intialize the iterator and set up the stack for traversal
        #We use a stack to enable depth-first traversal of the tree.
        self.stack = [self.tree]#push root node to stack
        return self

    def __next__(self):
        #This method gets the elements in the traversal
        if len(self.stack) == 0:#Empty stack means traversing is done 
            raise StopIteration
        #pop the top node from the stack 
        current = self.stack[len(self.stack) - 1]


        self.stack = [self.stack[i] for i in range (len (self.stack) -1)]
       #Remove last elemement of the stack

       #Add in reverse order to to ensure we process the left most first
        i = len(current[1]) - 1
        while i >= 0:
                self.stack.append(current[1][i])
                i -= 1
        return current[0]#return the current node 
        
       

rt = ('a', [ ('b', [])
        , ('c', [ ('d', [])
                , ('e', [])
                , ('f', [])
                , ('g', [])
                ])
        , ('h', [ ('i', [])
                ])
        ]
    )

if __name__ == '__main__':
    example = RoseTree(rt)

    print("Part a:")
    print(example[[]])
    print(example[[0]])
    print(example[[1]])
    print(example[[1,2]])

    print("\nPart b:")
    print([ x for x in example ])

    # Provide further testing output and examples below.
    # print(example[[1,3]])
    # print(example[[2]])
    # print(example[[2,0]])

