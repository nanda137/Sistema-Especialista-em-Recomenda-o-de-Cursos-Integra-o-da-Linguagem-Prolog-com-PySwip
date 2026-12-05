% CARACTERISTICAS: AREAS E PERFIS

area(exatas,[matematica, logica, tecnologia]).
area(humanas,[leitura, interpretacao, comunicacao]).
area(biologicas,[saude, meio_ambiente, pesquisa]).

% Cursos e caracteristicas ======================================
curso(sistemas_de_informacao, exatas,[logica, programacao, tecnologia]).
curso(matematica, exatas,[numeros, logica, raciocinio_logico]).

curso(historia, humanas,[interpretacao, analise_critica, leitura]).
curso(direito, humanas,[legislacao, leitura, sociedade]).

curso(medicina, biologicas,[saude, biologia, anatomia]).
curso(fisioterapia, biologicas,[mobilidade, saude, reabilitacao]).


% Regras ==========================================================
 % Regra 1: Verifica se todos os requisitos exigidos em um determinado curso estão presentes na lista de insteresse
atende_requisitos([], _). %Seria o caso-base, vai declarar que a lista vazia é sempre verdadeira, como se já estivesse verificado tudo
atende_requisitos([Req|Resto], PerfilAluno):- %Extrai o primeiro resquisito da lista e o restante vai para o resto
   member(Req,PerfilAluno),  %testa o item, ou seja, vai verificar se o requisito ta na lista de perfil aluno
   atende_requisitos(Resto,PerfilAluno). %%chamada recursiva

 % Regra 2:
  recomendar_curso(PerfilAluno,Curso,Area):-
      curso(Curso,Area,Requisitos), % Busca um curso
      atende_requisitos(Requisitos,PerfilAluno). % Vai validar o perfil
      