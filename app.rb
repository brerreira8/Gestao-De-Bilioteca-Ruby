# Sistema para gestão de biblioteca

# Criamos um classe Livro com atributos
class Livro
  # Atributos de leitura
  attr_accessor :titulo, :autor, :disponivel

  # Método initalize
  def initialize(titulo, autor)
    @titulo = titulo
    @autor = autor
    @disponivel = true # Todos livros inicia disponível
  end

  # Método emprestar
  def emprestar
    if @disponivel # Traz o parâmetro @disponivel
      @disponivel = false # Se o parâmetro for false, empresta o livro
      puts "O livro '#{@titulo}' foi emprestado com sucesso !"
    else
      puts "Desculpe, o livro #{@titulo} que você procura está emprestado."  
    end
  end
end

# Criamos a classe Biblioteca, mais abrangente
class Biblioteca
  def initialize
    @acervo = [] # @acervo começa com um array vazio
  end
# Método para adicionar livros
  def adicionar_livro(livro) # Tem livro como parâmetro
    @acervo << livro # Acervo recebe o livro
    puts "Livro '#{livro.titulo}' adicionado ao acervo."
  end

# Método para listar livros disponíveis
  def listar_disponiveis
    puts "\n--- Livros Disponíveis ---"
    @acervo.each do |livro|
      puts "#{livro.titulo} - #{livro.autor}" if livro.disponivel
    end
  end
end

# Criamos uma biblioteca para teste
minhaBiblioteca = Biblioteca.new

# Criamos alguns livros
lvr1 = Livro.new("o Hobbit", "J.R.R. Tolkien")
lvr2 = Livro.new("A sociedade do anel", "J.R.R. Tolkien")

# Adicionamos a biblioteca
minhaBiblioteca.adicionar_livro(lvr1)# Chamamos os livros criados
minhaBiblioteca.adicionar_livro(lvr2)# Chamamos os livros criados

# Testando a lógica de negócio
minhaBiblioteca.listar_disponiveis
lvr1.emprestar
minhaBiblioteca.listar_disponiveis