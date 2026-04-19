clc;
clear;

%questão 1:
%parametros pedidos
A = -5;
B = 5;
C = 0.1;

%criando o vetor de tempo, com A ponto inicial, C o passo e B o ponto final
x = A:C:B;
%função  f(x) = - sinh(x) – 2.x2+5 + ex
fx = -sinh(x) -2*(x.^2) + 5 + exp(x);

%mostrando a figura para que possamos analisar as raizes
figure(1)
plot(x, fx, 'LineWidth', 2)
grid on
xticks(-5:1:5)
xlim([A B])
ylim([-10 10])

%percebemos então que a função contem quatro raizes, 
%a partir dessa analise grafica poderemos escolher pontos
%iniciais (a, b) para os nossos metodos intervalares tal que
%f(a) < 0 e f(b) > 0, fazendo um intervalo que contenha nossa raiz


%questão 2:
%eu acredito que os parametros A B e C são adequados pois, 
%eu consigo visualizar bem todas as raizes entre A e B, com 
%nenhuma redundancia, pois se fosse maior não conseguiria ver
%mais informações relevantes visto que meu interesse são as raizes
% já o C me da uma ideia de onde estão essas raizes, consigo ter uma noção
%aproximada de em qual posição do x eu teria meu f(x) = 0, 
%sem precisar de algo muito menor para não gastar processamento.

%questão 3:
%tentarei focar na raiz entre x = 3 e x = 5

clc;
clear;

fprintf("\n\nMETODO DA BISSECÇÃO:\n\n ");

%montando nossa função
fx = @(x) -sinh(x) - 2*x.^2 + 5 + exp(x);

%parametros, mude xl = Xlower, xu = Xuper, Es = Erro de criterio de parada
xl = 3;
xu = 5;
Es = 1;

%montando nosso grafico e delimitando para ficar em um intervalo bom para
%medição
figure(2)
grid on
xlim([xl-1 xu+1])
ylim([-5 5])
yline(0,'b','LineWidth',2)   % destaca o eixo x
hold on

%iniciando contantes que iremos usar, xrv = x da iteração anterior, flag =
%condição de parada, i = numero da iteração
xrv = xl;
flag = 0;
i = 0;

while flag == 0
    
    %atualizando o valor y do nosso Xlower e Xuper
    fxu = fx(xu);
    fxl = fx(xl);
    
    %obtendo nosso  novo xrn = x da iteração atual, media entre as extremidades, e o valor y atrelado
    xrn = (xl + xu) / 2;
    fxr = fx(xrn);
    %calculando o erro de aproximação
    Ea = abs((xrn - xrv) / xrn) * 100;
    
    %mostrando nossas variaveis na iteração atual
    i = i+1;
    fprintf('\niteração %i:\n aproximação atual: %f\n Erro relativo atua (Ea): %f\n valor f(x) da aproximação atual: %f \n', i, xrn, Ea, fxr);
    
    %colocando xr novo no grafico, a nossa aproximação da raiz
    plot(xrn,fxr,'ro','MarkerSize',8,'LineWidth',2)
    text(xrn,fxr, sprintf('%d', i))
    
    %verificando, se a condição de parada foi atingida, paramos, se o x
    %atual esta com seu y em baixo de y=0, adotamos o x atual como a
    %extremidade inferior, se esta acima, como a extremidade superior, e
    %guardamos o nosso x atual como o anterior agora
    if abs(fxr) < Es && Ea < Es
        flag = 1;
        continue;
    elseif fxr * fxu < 0
        xrv = xrn;
        xl = xrn;
    else
        xrv = xrn;
        xu = xrn;
    end
end
%final, mostra quantidade de iterações
fprintf('\n\nQuantidade de iterações finais: %i\n', i);


%questão 4:
%estão de acordo, a cada iteração nota-se uma aproximação do nosso xr em
%relação ao nosso f(x) = 0; A se notar também que a cada iteração estamos
%cortando o intervalo por 2, como era o de se esperar no metodo da
%bissecção, pois descartamos uma das metades do intervalo. 


%questão 5:
clear;
clc;

fprintf("\n\nMETODO DO PONTO FALSO:\n\n ");

%montando nossa função
fx = @(x) -sinh(x) - 2*x.^2 + 5 + exp(x);

%parametros, mude xl = Xlower, xu = Xuper, Es = Erro de criterio de parada
xl = 3;
xu = 5;
Es = 1;

%montando nosso grafico e delimitando para ficar em um intervalo bom para
%medição
figure(3)
grid on
xlim([xl-1 xu+1])
ylim([-5 5])
yline(0,'b','LineWidth',2)   % destaca o eixo x
hold on

%iniciando contantes que iremos usar, xrv = x da iteração anterior, flag =
%condição de parada, i = numero da iteração
xrv = xl;
flag = 0;
i = 0;

while flag == 0
    
    %atualizando o valor y do nosso Xlower e Xuper
    fxu = fx(xu);
    fxl = fx(xl);
    
    %obtendo nosso  novo xrn = x da iteração atual, pela formula, conseguida de ligar as extremidades por uma reta, e adotar o x tal que na reta f(x)=0, e o valor y atrelado
    xrn = xu - (fxu*(xl-xu)/(fxl-fxu));
    fxr = fx(xrn);
    %calculando o erro de aproximação
    Ea = abs((xrn - xrv) / xrn) * 100;
    
    %mostrando nossas variaveis na iteração atual
    i = i+1;
    fprintf('\niteração %i:\n aproximação atual: %f\n Erro relativo atua (Ea): %f\n valor f(x) da aproximação atual: %f \n', i, xrn, Ea, fxr);
    
    %colocando xr novo no grafico, a nossa aproximação da raiz
    plot(xrn,fxr,'ro','MarkerSize',8,'LineWidth',2)
    text(xrn,fxr, sprintf('%d', i))
    
    %verificando, se a condição de parada foi atingida, paramos, se o x
    %atual esta com seu y em baixo de y=0, adotamos o x atual como a
    %extremidade inferior, se esta acima, como a extremidade superior, e
    %guardamos o nosso x atual como o anterior agora
    if abs(fxr) < Es && Ea < Es
        flag = 1;
        continue;
    elseif fxr * fxu < 0
        xrv = xrn;
        xl = xrn;
    else
        xrv = xrn;
        xu = xrn;
    end
end
%final, mostra quantidade de iterações
fprintf('\n\nQuantidade de iterações finais: %i\n', i);


%questão 6
% Estão de acordo, normalmente, nos criamos uma linha entre
%o Xlow e o Xuper e pegamos o nosso xr com base no falor de f(x) que essa
%reta cruzar com f(x) = 0; 
% A cada iteração fomos nos aproximando do centro, o que pode ser visto no
% grafico;
% por isso é muito comum quando temos uma das
%extremidades proximas do 0, de ficarmos tendo xr somente negativa ou
%somente positiva.