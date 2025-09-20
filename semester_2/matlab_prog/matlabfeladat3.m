res= ellenalas(0.029,300,2);
disp(res)

function [O] = ellenalas(f,l,d)
    A = pi * (d/2)^2;    
    O = f*(l/A);
end