clear all;clc;clf

data=readtable('LampData');

current1=table2array(data(:,2));
current2=table2array(data(:,3));
current3=table2array(data(:,4));
current4=table2array(data(:,5));
current5=table2array(data(:,6));

resistance=table2array(data(:,7));

avgcurr=(current1+current2+current3+current4+current5)/5;

figure(1)
hold on
errorbar(avgcurr,resistance,0.2,'ko','MarkerFaceColor','blue')

grid on

ax=gca;

ax.XAxisLocation='origin';
ax.YAxisLocation='origin';

set(gca,'FontSize',16)
grid on

xlabel('Current(A)')
ylabel('Resistance(ohms)')
title('Resistance vs Current')

p1=polyfit(avgcurr,resistance,1);
rifit=polyval(p1,avgcurr);

plot(avgcurr,rifit,'r-','LineWidth',2)

fprintf('Resistance at 0 current: %.3f \n',polyval(p1,0))
fprintf('Room Temp Resistance at 0 current: %.3f \n',(polyval(p1,0))-0.01)

figure(2)

res=resistance-rifit;

hold on
plot(resistance,res,'ko','MarkerFaceColor','r')
yline(0,'k--')

xlabel('Fitted Values')
ylabel('Residuals')
title('Residuals')

grid on
set(gca,'FontSize',16);


