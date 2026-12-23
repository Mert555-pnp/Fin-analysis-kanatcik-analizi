# 1D Fin Heat Transfer Analysis

Simple MATLAB script for calculating 1D steady-state temperature distribution, heat transfer rate, efficiency, and effectiveness of a fin.

Assumptions used in the code:
- Constant thermal conductivity ($k$) and convection coefficient (h)
- Adiabatic tip condition (convective-tip fin)
- All inputs are in SI units

## Usage
Change the parameters at the top of the `.m` file (`k`, `h`, `L`, `T_b`, `T_inf`) and run the script.

## Output
Example temperature profile for an aluminum fin (K=177 W/m*K 
h=50W/m^2K 
L=0.020m 
W=0.038m 
t=0.004m 
Tb= 85C 
Tinf=36C 
n=36):

<img width="3000" height="1354" alt="grafics" src="https://github.com/user-attachments/assets/b3e13b00-a354-4c09-946e-f1808b758f77" />
<img width="1239" height="1600" alt="calculate" src="https://github.com/user-attachments/assets/f9bd8763-7ba2-4e9e-becc-d0e83537da28" />
