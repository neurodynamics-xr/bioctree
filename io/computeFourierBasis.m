baseDir='/export02/export01/data/dbasha/code/brainstorm-compiled/brainstorm_db/TutorialOmega/anat/'
subs={'sub-0002', 'sub-0003', 'sub-0004', 'sub-0006', 'sub-0007'}
gsp_start
%%
for k = 1:length(subs)
anat(k).cx=load(strcat(baseDir, subs{k}, '/tess_cortex_pial_low.mat'))
anat(k).cx.G = gsp_graph(anat(k).cx.VertConn, anat(k).cx.Vertices)
anat(k).cx.G=gsp_compute_fourier_basis(anat(k).cx.G, [])
mkdir(strcat('/export02/export01/data/dbasha/code/bioctree/test-data/omega-tutorial/', subs{k}, '/anatomy'))
save(strcat('/export02/export01/data/dbasha/code/bioctree/test-data/omega-tutorial/', subs{k}, '/anatomy', '/cortex.mat'),'-v7.3','-struct','G')
end
%% 
