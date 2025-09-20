Q1 = 2*10^7;
Q2 = 4*10^7;
r = 2;

res1= hatoero(Q1,Q2,r);
res2= elekTerero(Q1,r);
res3= elekTerero(Q2,r);

disp(res1)
disp(res2)
disp(res3)

function [F] = hatoero(q1,q2,r)
    F = (9*10^9)*((q1*q2)/(r*r));
end

function [E] = elekTerero(q,r)
    E = (9*10^9)*(q/r);
end