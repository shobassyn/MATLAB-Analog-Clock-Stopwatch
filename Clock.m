% New Code
time = datetime("now");
sec = round(time.Second,0);

% Original Code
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
title("Current Time in Austin, TX")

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

second = -((sec)/60)*360 + 90;
x8 = [9*cos(second*pi/180),8*cos(second*pi/180),7*cos(second*pi/180),6*cos(second*pi/180),5*cos(second*pi/180),4*cos(second*pi/180),3*cos(second*pi/180),2*cos(second*pi/180),1*cos(second*pi/180),0];
y8 = [9*sin(second*pi/180),8*sin(second*pi/180),7*sin(second*pi/180),6*sin(second*pi/180),5*sin(second*pi/180),4*sin(second*pi/180),3*sin(second*pi/180),2*sin(second*pi/180),1*sin(second*pi/180),0];
second_hand = scatter(x8,y8,'r','filled')

minutes = -(time.Minute/60) * 360 + 90;
x5 = [8*cos((minutes)*pi/180),7*cos((minutes)*pi/180),6*cos((minutes)*pi/180),5*cos((minutes)*pi/180),4*cos((minutes)*pi/180),3*cos((minutes)*pi/180),2*cos((minutes)*pi/180),1*cos((minutes)*pi/180),0];
y5 = [8*sin((minutes)*pi/180),7*sin((minutes)*pi/180),6*sin((minutes)*pi/180),5*sin((minutes)*pi/180),4*sin((minutes)*pi/180),3*sin((minutes)*pi/180),2*sin((minutes)*pi/180),1*sin((minutes)*pi/180),0];
minute_hand = scatter(x5,y5,'white','filled','MarkerEdgeColor','blue');

hours = -((time.Hour +time.Minute/60 + sec/3600)/12) * 360 + 90;
x7 = [5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
y7 = [5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
hour_hand = scatter(x7,y7,'white','filled','MarkerEdgeColor','blue');

scatter(0,0,500,"filled","white",'MarkerEdgeColor','blue')

delete(second_hand);
% -------------------------------------------------------------------------
seconds = -((sec)/60)*360 + 90;
s1 = sec;
minutes = -(time.Minute/60) * 360 + 90;
m1 = time.Minute;
hours = -((time.Hour+time.Minute/60+sec/3600)/12) * 360 + 90;
h1 = time.Hour;
it = true;

while it == true
    seconds = seconds-6;
    second = seconds;
    x9 = [9*cos(second*pi/180),8*cos(second*pi/180),7*cos(second*pi/180),6*cos(second*pi/180),5*cos(second*pi/180),4*cos(second*pi/180),3*cos(second*pi/180),2*cos(second*pi/180),1*cos(second*pi/180),0];
    y9 = [9*sin(second*pi/180),8*sin(second*pi/180),7*sin(second*pi/180),6*sin(second*pi/180),5*sin(second*pi/180),4*sin(second*pi/180),3*sin(second*pi/180),2*sin(second*pi/180),1*sin(second*pi/180),0];
    second_hand = scatter(x9,y9,'r','filled');
    s1 = s1 + 1;

    delete(hour_hand);
    hours = hours - 1/120;
    x11 = [5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
    y11 = [5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
    hour_hand = scatter(x11,y11,'white','filled','MarkerEdgeColor','blue');

    if s1 == 60
        s1 = 0;
    end
    
    
    if s1 == 0
        delete(minute_hand);
        minutes = minutes - 6;
        x10 = [8*cos((minutes)*pi/180),7*cos((minutes)*pi/180),6*cos((minutes)*pi/180),5*cos((minutes)*pi/180),4*cos((minutes)*pi/180),3*cos((minutes)*pi/180),2*cos((minutes)*pi/180),1*cos((minutes)*pi/180),0];
        y10 = [8*sin((minutes)*pi/180),7*sin((minutes)*pi/180),6*sin((minutes)*pi/180),5*sin((minutes)*pi/180),4*sin((minutes)*pi/180),3*sin((minutes)*pi/180),2*sin((minutes)*pi/180),1*sin((minutes)*pi/180),0];
        minute_hand = scatter(x10,y10,'white','filled','MarkerEdgeColor','blue');
        m1 = m1 + 1;
        if m1 == 60
            m1 = 0;
        end

        if m1 == 0
            % delete(hour_hand);
            % hours = hours + 30;
            % x7 = [5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
            % y7 = [5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
            % hour_hand = scatter(x7,y7,'white','filled','MarkerEdgeColor','blue');
            h1 = h1 + 1;
            if h1 == 24;
                h1 = 0;
            end
        % else
        %     delete(hour_hand);
        %     hours = hours - 6;
        %     x11 = [5*cos((hours)*pi/180),4*cos((hours)*pi/180),3*cos((hours)*pi/180),2*cos((hours)*pi/180),1*cos((hours)*pi/180),0];
        %     y11 = [5*sin((hours)*pi/180),4*sin((hours)*pi/180),3*sin((hours)*pi/180),2*sin((hours)*pi/180),1*sin((hours)*pi/180),0];
        %     hour_hand = scatter(x11,y11,'white','filled','MarkerEdgeColor','blue');
        end

    end
    

    if h1 > 12
        h1 = h1 - 12;
        if m1 < 10
            xlabel("Time (hr:min:sec): " + h1 + ":0" + m1 + " PM");
        else
            xlabel("Time (hr:min:sec): " + h1 + ":" + m1 + " PM");
        end
    end

    if h1 <=12
        if m1 < 10
            xlabel("Time: " + h1 + ":0" + m1 + " AM");
        else
            xlabel("Time: " + h1 + ":" + m1 + " AM");
        end
    end
    pause(1);
    delete(second_hand);
    
end
hold off