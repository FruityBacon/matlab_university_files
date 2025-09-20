R1 = 1;
R2 = 1;
R3 = 3;

U1 = 100;    
U2 = 220;    

A = [ R1 + R2,    -R2;
       -R2,     R2 + R3 ];

b = [ U1;
      U2 ];

I = A \ b;

I1 = I(1);
I2 = I(2);

U_R1 = R1 * I1;
U_R2 = R2 * (I1 - I2);
U_R3 = R3 * I2;

fprintf('Hurkok áramai:\n');
fprintf('  I1 = %.4f A\n', I1);
fprintf('  I2 = %.4f A\n\n', I2);

fprintf('Feszültségek az ellenállásokon:\n');
fprintf('  U_R1 = %.2f V\n', U_R1);
fprintf('  U_R2 = %.2f V\n', U_R2);
fprintf('  U_R3 = %.2f V\n', U_R3);