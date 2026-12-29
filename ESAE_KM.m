%原始样本+拼接+聚类+降维+域适应
clear ; close all; clc
rng('default')
tic;
svm_acc_of=[];
svm_f1_of=[];
svm_AUc_of=[];
svm_ap_of=[];
svm_acc_mspc=[];
svm_f1_mspc=[];
svm_AUc_mspc=[];
svm_ap_mspc=[];
svm_acc_km=[];
svm_f1_km=[];
svm_AUc_km=[];
svm_ap_km=[];
svm_acc_icm=[];
svm_f1_icm=[];
svm_AUc_icm=[];
svm_ap_icm=[];
svm_acc_cludr=[];
svm_f1_cludr=[];
svm_AUc_cludr=[];
svm_ap_cludr=[];
for q = 1:5
    filename = ['L2/LR/LR',num2str(q),'.mat'];
    load (filename);
%     filename = ['km/LR/LRcludr',num2str(q),'.mat'];
%     load (filename);
%     n = size(trainX,2);
%% ESAE
% ESAE(OF)
%  i = 1600:200:2000;																																																															
%  j = 800:100:1000;
%  k = 300:50:500;
% 
%  [acc_of,f1_of,AUc_of,ap_of,trainX_deep_best_of,testX_deep_best_of]=z_ESAE(trainX,testX,trainY,testY,type_num,i,j,k);%OF+ESAE
%  svm_acc_of=[svm_acc_of acc_of];
%  svm_f1_of=[svm_f1_of f1_of];
%  svm_AUc_of=[svm_AUc_of AUc_of];
%  svm_ap_of=[svm_ap_of ap_of];
% if q==1
%     save("NOESAE/LR/LR1","trainX_deep_best_of","testX_deep_best_of");%,"-append"
% end
% if q==2
%     save("NOESAE/LR/LR2","trainX_deep_best_of","testX_deep_best_of");
% end
% if q==3
%     save("NOESAE/LR/LR3","trainX_deep_best_of","testX_deep_best_of");
% end
% if q==4
%     save("NOESAE/LR/LR4","trainX_deep_best_of","testX_deep_best_of");
% end
% if q==5
%     save("NOESAE/LR/LR5","trainX_deep_best_of","testX_deep_best_of");
% end
% ESAE(MSPC)
 i = 20:20:100;																																																															
 j = 10:10:50;
 k = 5:5:25;

 [acc_mspc,f1_mspc,AUc_mspc,ap_mspc,trainX_deep_best_mspc,testX_deep_best_mspc]=z_ESAE(sample_pair_trainX,sample_pair_testX,trainY,testY,type_num);%MSPC+ESAE
 svm_acc_mspc=[svm_acc_mspc acc_mspc];
 svm_f1_mspc=[svm_f1_mspc f1_mspc];
 svm_AUc_mspc=[svm_AUc_mspc AUc_mspc];
 svm_ap_mspc=[svm_ap_mspc ap_mspc];
if q==1
    save("NOESAE/LR/LR1","trainX_deep_best_mspc","testX_deep_best_mspc","-append");%,"-append"
end
if q==2
    save("NOESAE/LR/LR2","trainX_deep_best_mspc","testX_deep_best_mspc","-append");
end
if q==3
    save("NOESAE/LR/LR3","trainX_deep_best_mspc","testX_deep_best_mspc","-append");
end
if q==4
    save("NOESAE/LR/LR4","trainX_deep_best_mspc","testX_deep_best_mspc","-append");
end
if q==5
    save("NOESAE/LR/LR5","trainX_deep_best_mspc","testX_deep_best_mspc","-append");
end
% % ESAE(KM)
%  i = 200:100:500;																																																															
%  j = 120:40:200;
%  k = 40:20:100;
%  [acc_km,f1_km,AUc_km,ap_km,trainX_deep_best_km,testX_deep_best_km]=z_ESAE(cluster_X,sample_pair_testX,cluster_Y,testY,type_num,i,j,k);%KM+ESAE
%  svm_acc_km=[svm_acc_km acc_km];
%  svm_f1_km=[svm_f1_km f1_km];
%  svm_AUc_km=[svm_AUc_km AUc_km];
%  svm_ap_km=[svm_ap_km ap_km];
% if q==1
%     save("NOESAE/LR/LR1","trainX_deep_best_km","testX_deep_best_km","-append");%,"-append"
% end
% if q==2
%     save("NOESAE/LR/LR2","trainX_deep_best_km","testX_deep_best_km","-append");
% end
% if q==3
%     save("NOESAE/LR/LR3","trainX_deep_best_km","testX_deep_best_km","-append");
% end
% if q==4
%     save("NOESAE/LR/LR4","trainX_deep_best_km","testX_deep_best_km","-append");
% end
% if q==5
%     save("NOESAE/LR/LR5","trainX_deep_best_km","testX_deep_best_km","-append");
% end
 % ESAE(KM+ICM)

% 
%  [acc_icm,f1_icm,AUc_icm,ap_icm,trainX_deep_best_icm,testX_deep_best_icm]=z_ESAE(sample_pair_kmicmtrainX,sample_pair_kmicmtestX,trainY_kmicm,testY,type_num);%KM+ICM+ESAE
%  svm_acc_icm=[svm_acc_icm acc_icm];
%  svm_f1_icm=[svm_f1_icm f1_icm];
%  svm_AUc_icm=[svm_AUc_icm AUc_icm];
%  svm_ap_icm=[svm_ap_icm ap_icm];
% if q==1
%     save("NOESAE/GSAD/GSAD1","trainX_deep_best_kmicm","testX_deep_best_kmicm","-append");%,"-append"
% end
% if q==2
%     save("NOESAE/GSAD/GSAD2","trainX_deep_best_kmicm","testX_deep_best_kmicm","-append");
% end
% if q==3
%     save("NOESAE/GSAD/GSAD3","trainX_deep_best_kmicm","testX_deep_best_kmicm","-append");
% end
% if q==4
%     save("NOESAE/GSAD/GSAD4","trainX_deep_best_kmicm","testX_deep_best_kmicm","-append");
% end
% if q==5
%     save("NOESAE/GSAD/GSAD5","trainX_deep_best_kmicm","testX_deep_best_kmicm","-append");
% end
% % ESAE(CLUDR)
%  i = 20:20:100;																																																															
%  j = 10:10:50;
%  k = 5:5:25;
%  [acc_cludr,f1_cludr,AUc_cludr,ap_cludr,trainX_deep_best_cludr,testX_deep_best_cludr]=z_ESAE(RJStrainX,RJStestX,RJStrainY,testY,type_num);%KM+ESAE
%  svm_acc_cludr=[svm_acc_cludr acc_cludr];
%  svm_f1_cludr=[svm_f1_cludr f1_cludr];
%  svm_AUc_cludr=[svm_AUc_cludr AUc_cludr];
%  svm_ap_cludr=[svm_ap_cludr ap_cludr];
% if q==1
%     save("NOESAE/GSAD/GSAD1","trainX_deep_best_cludr","testX_deep_best_cludr","-append");%,"-append"
% end
% if q==2
%     save("NOESAE/GSAD/GSAD2","trainX_deep_best_cludr","testX_deep_best_cludr","-append");
% end
% if q==3
%     save("NOESAE/GSAD/GSAD3","trainX_deep_best_cludr","testX_deep_best_cludr","-append");
% end
% if q==4
%     save("NOESAE/GSAD/GSAD4","trainX_deep_best_cludr","testX_deep_best_cludr","-append");
% end
% if q==5
%     save("NOESAE/GSAD/GSAD5","trainX_deep_best_cludr","testX_deep_best_cludr","-append");
% end
end
% 结果
fprintf('\nsvm Accuracy: %f\n',  mean(svm_acc_of));
fprintf('\nstd Accuracy: %f\n',  std(svm_acc_of));
fprintf('\nsvm f1: %f\n',  mean(svm_f1_of));
fprintf('\nstd f1: %f\n',  std(svm_f1_of));
fprintf('\nsvm Auc: %f\n',  mean(svm_AUc_of));
fprintf('\nstd Auc: %f\n',  std(svm_AUc_of));
fprintf('\nsvm Ap: %f\n',  mean(svm_ap_of));
fprintf('\nstd Ap: %f\n',  std(svm_ap_of));
 % 结果
fprintf('\nsvm Accuracy: %f\n',  mean(svm_acc_mspc));
fprintf('\nstd Accuracy: %f\n',  std(svm_acc_mspc));
fprintf('\nsvm f1: %f\n',  mean(svm_f1_mspc));
fprintf('\nstd f1: %f\n',  std(svm_f1_mspc));
fprintf('\nsvm Auc: %f\n',  mean(svm_AUc_mspc));
fprintf('\nstd Auc: %f\n',  std(svm_AUc_mspc));
fprintf('\nsvm Ap: %f\n',  mean(svm_ap_mspc));
fprintf('\nstd Ap: %f\n',  std(svm_ap_mspc));
 % 结果
fprintf('\nsvm Accuracy: %f\n',  mean(svm_acc_km));
fprintf('\nstd Accuracy: %f\n',  std(svm_acc_km));
fprintf('\nsvm f1: %f\n',  mean(svm_f1_km));
fprintf('\nstd f1: %f\n',  std(svm_f1_km));
fprintf('\nsvm Auc: %f\n',  mean(svm_AUc_km));
fprintf('\nstd Auc: %f\n',  std(svm_AUc_km));
fprintf('\nsvm Ap: %f\n',  mean(svm_ap_km));
fprintf('\nstd Ap: %f\n',  std(svm_ap_km));
 % 结果
fprintf('\nsvm Accuracy: %f\n',  mean(svm_acc_icm));
fprintf('\nstd Accuracy: %f\n',  std(svm_acc_icm));
fprintf('\nsvm fi: %f\n',  mean(svm_f1_icm));
fprintf('\nstd fi: %f\n',  std(svm_f1_icm));
fprintf('\nsvm Auc: %f\n',  mean(svm_AUc_icm));
fprintf('\nstd Auc: %f\n',  std(svm_AUc_icm));
fprintf('\nsvm Ap: %f\n',  mean(svm_ap_icm));
fprintf('\nstd Ap: %f\n',  std(svm_ap_icm));
 % 结果
fprintf('\nsvm Accuracy: %f\n',  mean(svm_acc_cludr));
fprintf('\nstd Accuracy: %f\n',  std(svm_acc_cludr));
fprintf('\nsvm fi: %f\n',  mean(svm_f1_cludr));
fprintf('\nstd fi: %f\n',  std(svm_f1_cludr));
fprintf('\nsvm Auc: %f\n',  mean(svm_AUc_cludr));
fprintf('\nstd Auc: %f\n',  std(svm_AUc_cludr));
fprintf('\nsvm Ap: %f\n',  mean(svm_ap_cludr));
fprintf('\nstd Ap: %f\n',  std(svm_ap_cludr));