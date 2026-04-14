class Stack():
    def __init__(self):
        self.item = []
    
    def __push__(self,item):
        self.item.append(item)
        
        
    def __pop__(self):
        if len(self.item) == 0:
            print("The stack is empty!")
        else:
            return self.item.pop()
    
    def __peek__(self):
         if len(self.item) == 0:
            print("The stack is empty!")
         else:
             return self.item[-1]
        
    def __display__(self):
        return self.item

s_list = Stack()
s_list.__push__(6)
s_list.__push__(12)
s_list.__push__(18)

s_list.__display__()

print("Top element: ", s_list.__peek__())
print("Popped: ", s_list.__pop__())
s_list.__display__
    