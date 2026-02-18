clc;

networkFileFullName = '..\Test Networks\Real World\01 - Karate.net';
tcomFileFullName = '..\Test Networks\Real World\01 - Karate.tcom'; %if it does not exist, leave it blank

algorithmParameters.populationSize = 100;
algorithmParameters.numberOfGroups = 4;
algorithmParameters.isImproveInitialPopulation = false;
algorithmParameters.percentageOfChromosomesToImprove = 0;
algorithmParameters.percentageOfGenesToImprove = 0;
algorithmParameters.competitionAndCooperationOperator = 'Extended uniform CX';
algorithmParameters.alpha = 0.7;
algorithmParameters.beta = 0.3;
algorithmParameters.gamma = 0.1;
algorithmParameters.autonomyOperator = 'Adaptive neighbor based mutation';
algorithmParameters.autonomyProbability = 0.2;
algorithmParameters.autonomyRate = 0.05;
algorithmParameters.learningOperator = 'Local search 2';
algorithmParameters.learningProbability = 0.4;
algorithmParameters.migrationInterval = 5;
algorithmParameters.migrationFraction = 10;
algorithmParameters.maxGenerations = 100;
algorithmParameters.maxStallGenerations = 10;
algorithmParameters.functionTolerance = 0.001;

fprintf('Started...\n');
fprintf('In progress...\n');
tic;
[foundSolution, convergedGeneration] = MAEACD_Algorithm(networkFileFullName, algorithmParameters);
executionTime = toc;
fprintf('Finished...\n');

if (~isempty(tcomFileFullName))
    [~, adjacencyMatrix] = CreateNetworkGraphFromNetworkEdgesFile(networkFileFullName);
    trueSolution.com = ReadCommunityStructureFromFile(tcomFileFullName);
    trueSolution.mod = Modularity(trueSolution.com, adjacencyMatrix);
    foundSolution.NMI = NormalizedMutualInformation(trueSolution.com, foundSolution.com);
end

if (~isempty(tcomFileFullName))
    fprintf('Found Modularity: %6.4f\n', foundSolution.mod);
    fprintf('True Modularity: %6.4f\n', trueSolution.mod);
    fprintf('Normalized Mutual Information: %6.4f\n', foundSolution.NMI);
    fprintf('Converged Generation: %d\n', convergedGeneration);
    fprintf('Execution Time: %6.4f\n', executionTime);
else
    fprintf('Found Modularity: %6.4f\n', foundSolution.mod);
    fprintf('Converged Generation: %d\n', convergedGeneration);
    fprintf('Execution Time: %6.4f\n', executionTime);
end