
def fib(n)
  arr = [0,1]
  a = 0
  b = 1

  (n).times do 
    c = a + b
    arr << c
    a = b
    b = c
  end
  arr
end

puts(fib(8))

def fib_rec(n)
  if n <= 1
    return n
  else
    return fib_rec(n-1) + fib_rec(n-2)
  end
end

puts(fib_rec(1))