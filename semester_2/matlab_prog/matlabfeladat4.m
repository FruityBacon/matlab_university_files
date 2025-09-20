
function [m] = FaradayTomeg(M,I,t,z)
    m = ((M*I*t)/(z*96485));
end

disp(FaradayTomeg(10,50,33000,22.4))

