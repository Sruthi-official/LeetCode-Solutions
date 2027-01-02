class Solution(object):
    def topKFrequent(self, nums, k):
        count = {}
        for n in nums:
            count[n] = count.get(n,0)+1
        result = sorted(count,key=count.get,reverse=True)
        return result[:k]    
       