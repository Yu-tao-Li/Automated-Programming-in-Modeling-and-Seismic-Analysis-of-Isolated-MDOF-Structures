% Parameters
m = 1000;  % kg
k = 500 * 1000;   % N/m, convert kN/m to N/m

% Mass and Stiffness matrices
M = m * eye(3);
K = [2 -1 0; -1 2 -1; 0 -1 1] * k;

% Solve eigenvalue problem
[eigenvectors, eigenvalues] = eig(K, M);

% Extract natural frequencies (rad/s) and periods (s)
omega = sqrt(diag(eigenvalues));  % rad/s
T = 2 * pi ./ omega;  % seconds

% Normalize mode shapes
mode_shapes = eigenvectors ./ max(abs(eigenvectors), [], 1);

% Display results
disp('Circular Frequencies (rad/s):');
disp(omega);
disp('Periods (s):');
disp(T);
disp('Mode Shapes:');
disp(mode_shapes);

% Plot mode shapes
figure;
for i = 1:3
    subplot(3, 1, i);
    plot([0 mode_shapes(:, i)'], [0 1 2 3], '-o');
    title(['Mode Shape ', num2str(i)]);
    xlabel('Normalized Amplitude');
    ylabel('Story');
    axis([-1 1 0 4]);
    grid on;
end