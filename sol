def s(a,k):
    n=len(a)
    d={}
    ans=0
    
    a=[0]+a
    p=[0]*(n+1)
    d[0]=0
    for i in range(1,n+1):
        p[i]=p[i-1]+a[i]
        
        
    for i in range(1,n+1):
        z=p[i]
        c=z-k
        if c in d:
            ans=max(ans,i-d[c])
            #kyunki prefix sum me ek se khisak jata hai 
            
        if z not in d:
            d[z]=i
            
    return ans
    
    
    
arr = [1,2,3,1,1,1,1]
k = 6
print(s(arr,k))
            
        
