from pyswip import Prolog

def main():
    prolog = Prolog() 
    prolog.consult("cursos.pl")

    perfil_aluno = ["logica","programacao","tecnologia","matematica"] #exemplo
    perfil_prolog = "["+ ", ".join(perfil_aluno) + "]" #converte a lista para um string seguindo a formatação do Prolog

    query = f"recomendar_curso({perfil_prolog}, Curso, Area)" #Monta a String com a consulta feita como fica no Prolog
    resultados = list(prolog.query(query)) #manda pro Prolog, faz a unificação e o backtraking para saber as respostas

    print(f"Perfil do Aluno: {perfil_aluno}\n") #exibe o perfil do aluno que foi testado
    if resultados: #Verifica se o Prolog encontrou uma solução
        print("Cursos Recomendados: ")
        for res in resultados: 
            print(f" - {res['Curso']} (Área: {res['Area']})") #Acessa os valores unificados pelo Prolog 

    else: #Caso a regra falhe
        print("Nenhum curso atendeu a todos os requisitos do perfil.")

if __name__ == "__main__": 
    main()
    