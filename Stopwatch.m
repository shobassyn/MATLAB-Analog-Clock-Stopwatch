
x_coordinates = 1:360;
y_coordinates = 1:360;

for r = 1:360
    radius = 10;
    theta = r * pi/180;
    x = radius*cos(theta);
    y = radius*sin(theta);
    x_coordinates(r) = x;
    y_coordinates(r) = y;
end

%Clock face
figure 
hold on
cf = scatter(x_coordinates,y_coordinates);
title("Stopwatch")

tick1_x = linspace(8.75,10,10); tick1_y = zeros(10); scatter(tick1_x,tick1_y,'b')
tick2_x = zeros(10); tick2_y = linspace(8.75,10,10); scatter(tick2_x,tick2_y,'b')
tick3_x = linspace(8.75,10,10) * -1; tick3_y = zeros(10); scatter(tick3_x,tick3_y,'b')
tick4_x = zeros(10); tick4_y = linspace(8.75,10,10) * -1; scatter(tick4_x,tick4_y,'b')

for tick = 1:12
    mult = (tick/12 *360) * pi/180;
    x1 = linspace(8.9*cos(mult), 10*cos(mult),10);
    y1 = linspace(8.9*sin(mult), 10*sin(mult),10);
    scatter(x1,y1,'blue');
end

for tick = 1:60
    mult = (tick/60 *360) * pi/180;
    x2 = linspace(9.6*cos(mult), 10*cos(mult),10);
    y2 = linspace(9.6*sin(mult), 10*sin(mult),10);
    scatter(x2,y2,'blue');
end

minutes = 90;
x5 = [8*cos((minutes)*pi/180),7*cos((minutes)*pi/180),6*cos((minutes)*pi/180),5*cos((minutes)*pi/180),4*cos((minutes)*pi/180),3*cos((minutes)*pi/180),2*cos((minutes)*pi/180),1*cos((minutes)*pi/180),0];
y5 = [8*sin((minutes)*pi/180),7*sin((minutes)*pi/180),6*sin((minutes)*pi/180),5*sin((minutes)*pi/180),4*sin((minutes)*pi/180),3*sin((minutes)*pi/180),2*sin((minutes)*pi/180),1*sin((minutes)*pi/180),0];
minute_hand = scatter(x5,y5,'yellow');

hours = 90;
x7 = [9*cos((hours)*pi/180),8*cos((hours)*pi/180),7*cos((hours)*pi/180),6*cos((hours)*pi/180),5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
y7 = [9*sin((hours)*pi/180),8*sin((hours)*pi/180),7*sin((hours)*pi/180),6*sin((hours)*pi/180),5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
hour_hand = scatter(x7,y7,'green');

scatter(0,0,500,"filled","red")
% -------------------------------------------------------------------------
seconds = 360;
s1 = 0;
minutes = 90;
m1 = 0;
hours = 90;
h1 = 0;
while seconds ~= 0
    second = seconds + 90;
    x1 = [9*cos(second*pi/180),8*cos(second*pi/180),7*cos(second*pi/180),6*cos(second*pi/180),5*cos(second*pi/180),4*cos(second*pi/180),3*cos(second*pi/180),2*cos(second*pi/180),1*cos(second*pi/180),0];
    y1 = [9*sin(second*pi/180),8*sin(second*pi/180),7*sin(second*pi/180),6*sin(second*pi/180),5*sin(second*pi/180),4*sin(second*pi/180),3*sin(second*pi/180),2*sin(second*pi/180),1*sin(second*pi/180),0];
    second_hand = scatter(x1,y1,'r');
    pause(1);
    s1 = s1 + 1;
    if s1 == 59
        s1 = 0;
    end
    delete(second_hand);

    if (seconds -6) == 0
        delete(minute_hand)
        seconds = 360;
        minutes = minutes - 6;
        x3 = [8*cos((minutes)*pi/180),7*cos((minutes)*pi/180),6*cos((minutes)*pi/180),5*cos((minutes)*pi/180),4*cos((minutes)*pi/180),3*cos((minutes)*pi/180),2*cos((minutes)*pi/180),1*cos((minutes)*pi/180),0];
        y3 = [8*sin((minutes)*pi/180),7*sin((minutes)*pi/180),6*sin((minutes)*pi/180),5*sin((minutes)*pi/180),4*sin((minutes)*pi/180),3*sin((minutes)*pi/180),2*sin((minutes)*pi/180),1*sin((minutes)*pi/180),0];
        minute_hand = scatter(x3,y3,'yellow');
        m1 = m1 + 1;
        if minutes == -270
           delete(hour_hand)
           minutes = 90;
           hours = hours - 30;
           x6 = [9*cos((hours)*pi/180),8*cos((hours)*pi/180),7*cos((hours)*pi/180),6*cos((hours)*pi/180),5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
           y6 = [9*sin((hours)*pi/180),8*sin((hours)*pi/180),7*sin((hours)*pi/180),6*sin((hours)*pi/180),5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
           hour_hand = scatter(x6,y6,'green');
           h1 = h1 + 1;
        end
    end
    seconds = seconds - 6;
    xlabel("Timer (hr:min:sec): " + h1 + ":" + m1 + ":" + s1)
end
hold off