def merge(left,right)
  merged = []
  until left.empty? || right.empty?
    if left[0] < right[0]
      merged << left.shift
    else
      merged << right.shift
    end
  end
  return merged + left + right
end

def merge_sort(arr)
  if arr.length <= 1
    return arr
  end
  mid = arr.length / 2

  left_arr = arr[0...mid]
  right_arr = arr[mid..]

  return merge(merge_sort(left_arr),merge_sort(right_arr))
end

puts(merge_sort([73]))
puts(merge_sort([]))
puts(merge_sort([1, 2, 3, 4, 5]))
puts(merge_sort([3, 2, 1, 13, 8, 5, 0, 1])) 
puts(merge_sort([105, 79, 100, 110]))