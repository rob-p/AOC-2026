from std.sys import argv
from std.collections import Counter

def main():

  try:
    var args = argv()

    var nums = List[UInt64]()
    with open(args[1], 'r') as input:
      var content = input.read()
      for l in content.splitlines():
        var n = UInt64(Int(l.rstrip()))
        nums.append(n)
    
    var counts = Counter[UInt64](nums)
    var prod: UInt64 = 1 
    for e in counts.most_common(3):
      prod *= e._value
      print(e._value)
    print(prod)
  except e:
    print('Error:', e)
