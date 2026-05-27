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