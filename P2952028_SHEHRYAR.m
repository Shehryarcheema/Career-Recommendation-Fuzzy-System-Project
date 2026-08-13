clear; clc; clf

%% ============== CREATE FIS =================
C = mamfis('Name','CareerRecommendation');

%% ============== INPUTS =====================
inputs = {'Programming','Mathematics','Creativity','Research'};

for i = 1:4
    C = addInput(C,[0 10],'Name',inputs{i});
    
    C = addMF(C,inputs{i},'trapmf',[0 0 3 5],'Name','low');
    C = addMF(C,inputs{i},'trapmf',[3 5 7 9],'Name','medium');
    C = addMF(C,inputs{i},'trapmf',[7 9 10 10],'Name','high');
end

%% ============== OUTPUT =====================
C = addOutput(C,[0 100],'Name','Career');

C = addMF(C,'Career','trimf',[0 0 40],'Name','SoftwareDev');
C = addMF(C,'Career','trapmf',[30 40 60 70],'Name','DataScience');
C = addMF(C,'Career','trimf',[60 100 100],'Name','AI');

%% ============== RULE BASE ==================
ruleList = [
    3 3 2 3 3 1 1
    3 2 3 2 2 1 1
    2 3 2 3 3 1 1
    3 1 2 1 1 1 1
    2 2 2 2 2 1 1
    1 1 1 1 1 1 1
    1 2 3 1 2 1 1
    3 3 3 3 3 1 1
    2 3 3 2 2 1 1
    3 2 2 3 3 1 1
];

C = addRule(C,ruleList);

disp('===== RULE BASE =====')
showrule(C)

%% ============== MEMBERSHIP GRAPHS ==========
figure('Name','Input & Output Membership Functions','NumberTitle','off');

tiledlayout(3,2,'TileSpacing','compact','Padding','compact');

for i = 1:4
    nexttile
    plotmf(C,'input',i)
    title(['Input Variable: ' inputs{i}],'FontWeight','bold')
    xlabel('Value')
    ylabel('Membership Degree')
    grid on
end

nexttile([1 2])
plotmf(C,'output',1)
title('Output Variable: Career Recommendation','FontWeight','bold')
xlabel('Career Score')
ylabel('Membership Degree')
grid on

%% ============== SAMPLE EVALUATION ==========
inputData = [8 9 6 9];   % Example input
output = evalfis(C,inputData);

fprintf('\nSample Career Score = %.2f\n', output);

figure('Name','Sample Career Recommendation Result','NumberTitle','off');
bar(output)
title('Career Recommendation Score','FontWeight','bold')
ylabel('Score')
ylim([0 100])
grid on

%% ============== DEFUZZIFICATION ============
methods = {'centroid','bisector','mom','som','lom'};
results = zeros(length(methods),1);

fprintf('\n===== DEFUZZIFICATION COMPARISON =====\n');

for i = 1:length(methods)
    C.DefuzzificationMethod = methods{i};
    out = evalfis(C,inputData);
    results(i) = out;
    
    fprintf('%s Output: %.2f\n', upper(methods{i}), out);
end

figure('Name','Defuzzification Methods Comparison','NumberTitle','off');
bar(results)
set(gca,'XTickLabel',upper(methods))
title('Comparison of Defuzzification Methods','FontWeight','bold')
ylabel('Career Score')
grid on

%% ============== SURFACE PLOTS ==============
figure('Name','Surface Plot: Programming vs Mathematics','NumberTitle','off');
gensurf(C,[1 2])
title('Impact of Programming and Mathematics on Career Output','FontWeight','bold')

figure('Name','Surface Plot: Programming vs Creativity','NumberTitle','off');
gensurf(C,[1 3])
title('Impact of Programming and Creativity on Career Output','FontWeight','bold')

%% ============== RULE VIEWER ================
fuzzyLogicDesigner(C)
