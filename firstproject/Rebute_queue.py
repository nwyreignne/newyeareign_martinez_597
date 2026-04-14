class Queue():
    def __init__(self):
        self.item = []
    
    def __enqueue__(self,item):
        self.item.append(item)
        print(f'Enqueing: {item}')

        
        
    def __dequeue__(self):
        if len(self.item) == 0:
            print("Queue is empty")
            return None
        else:
            return self.item.pop(0)
    
    def __peek__(self):
         if len(self.item) == 0:
            print("Queue is empty")
         else:
             return self.item[0]
        
    def __display__(self):
        return self.item

q_list = Queue()
q_list.__enqueue__('A')
q_list.__enqueue__('B')
q_list.__enqueue__('C')

print("Queue:", q_list.__display__())

deq_item = q_list.__dequeue__()
print("Dequeued:", deq_item)

print("Queue after dequeue:", q_list.__display__())

