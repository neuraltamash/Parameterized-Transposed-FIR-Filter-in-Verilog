%Low Pass FIR filter using Kaiser winodow
% --- 1. Define Hardware Parameters ---
L = 8;              % Filter Length (Number of Taps)
N = L - 1;          % Filter Order (MATLAB requires order, not length!)
W6 = 9;             % Coefficient Bit-Width from your Verilog

% --- 2. Define Filter Specifications ---
fc = 0.2;           % Normalized cutoff frequency (0 to 1, where 1 = Nyquist)
beta = 5.0;         % Kaiser tuning parameter (Higher = more attenuation, wider transition)

% --- 3. Generate Floating-Point Coefficients ---
% We pass kaiser(L, beta) into fir1 to override the default Hamming window
h_float = fir1(N, fc, kaiser(L, beta));

% --- 4. Quantize to Fixed-Point for Silicon ---
% Calculate the maximum positive value for a signed Two's Complement number
max_val = 2^(W6-1) - 1; 

% Scale the floating numbers and round them to standard integers
h_fixed = round(h_float * max_val);

% --- 5. Output the Results ---
disp('Floating-Point Coefficients:');
disp(h_float);

disp('Fixed-Point Integers (Ready for Verilog Load_x State Machine):');
fprintf('%d, ', h_fixed);
fprintf('\n');

% Optional: View the frequency response to verify the shape
fvtool(h_fixed, 1);