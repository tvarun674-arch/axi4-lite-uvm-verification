class Slave:
    def __init__(self): self.reg=[0]*4
    def write(self,addr,data,strobe):
        if addr not in (0,4,8,12): return 2
        for b in range(4):
            if strobe&(1<<b):
                mask=255<<(8*b)
                self.reg[addr//4]=(self.reg[addr//4]&~mask)|(data&mask)
        return 0
    def read(self,addr):
        return (self.reg[addr//4],0) if addr in (0,4,8,12) else (0,2)
