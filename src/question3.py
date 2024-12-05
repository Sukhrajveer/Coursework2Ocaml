# CW2, QUESTION 3

class RoseTree:

# a. (5 marks)

    def __init__(self, tree):
       self.tree = tree
       self.stack = []

    def __getitem__(self, xs):
        current = self.tree
        try:
            for index in xs:
                current = current[1][index]
            return current[0]
        except:
            raise IndexError("Index Out of Bounds")




       


# b. (5 marks)
    def __iter__(self):
        self.stack = [self.tree]
        return self

    def __next__(self):
        
        if len(self.stack) == 0:
            raise StopIteration
        
        current = self.stack[len(self.stack) - 1]


        self.stack = [self.stack[i] for i in range (len (self.stack) -1)]
        # del self.stack[len(self.stack) - 1]

        # if len(current[1]) > 0:
        i = len(current[1]) - 1
        while i >= 0:
                self.stack.append(current[1][i])
                i -= 1
        return current[0]
        
       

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
