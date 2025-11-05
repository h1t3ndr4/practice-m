clc
close all
clear all
disp('cyclic coding & decoding');
n=input('enter the code length');
k=input('enter the no of msg bits:');
m=n-k;
g=input('enter the generator polynomial ');
d=input('enter the data vector:');
I=eye(k);
z=zeros(k,m);
t=[I,z];
for i=1:1:k
[q,r]=deconv(t(i,:),g);
q=rem(abs(q),2);
r=rem(abs(r),2);
%c=t(i,:)+r;
c=rem(conv(q,g),2);
if i==1
G=c;
else
G=[G;c];
end

end
disp('generator matrix');
G
c=rem(d*G,2);
disp('code vector: ');
c
r=input('enter the recieved vector: ');
[q,s]=deconv(r,g);
s=rem(abs(s),2)
for i=1:1:1:n
e=[zeros(1,i-1),1,zeros(1,n-i)];
[q,r2]=deconv(e,g);
r2=rem(abs(r2),2);
if s==r2
dc=rem((r+e),2);
e
flag=1;
break;
end
end
if flag~=1
for j= 1:1:n
e(i)=0;
end
dc=r;
e
end
disp('decoded code vector: ');
dc
disp('decoded data vector: ');
dc(1:k)

