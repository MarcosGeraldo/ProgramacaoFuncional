-- ============================================================================
-- DISCIPLINA: Programação Funcional
-- DESAFIO LABORATÓRIO: Functores e Mônadas (10 Exercícios)
-- ============================================================================

import Control.Monad.State

-- ----------------------------------------------------------------------------
-- Exercício 1: Functor sobre Contexto Opcional (Maybe)
-- ----------------------------------------------------------------------------
-- Objetivo: Utilizar o operador de mapeamento de Functor (<$>) ou 'fmap' para 
-- multiplicar o valor interno de um 'Maybe Int' por um fator escalar.
-- Restrição: Não utilize pattern matching (case..of ou equações guardadas).

multiplicaOpcional :: Int -> Maybe Int -> Maybe Int
multiplicaOpcional fator opcional = undefined

-- ----------------------------------------------------------------------------
-- Exercício 2: Functor sobre Tuplas
-- ----------------------------------------------------------------------------
-- Objetivo: Em Haskell, o par ordenado (a, b) é uma instância de Functor que 
-- atua sobre seu segundo elemento. Implemente a função 'mapeiaSegundo' que 
-- aplica uma transformação 'f' exclusivamente no segundo elemento de uma tupla.
-- Restrição: Utilize obrigatoriamente 'fmap' ou (<$>).

mapeiaSegundo :: (b -> c) -> (a, b) -> (a, c)
mapeiaSegundo f tupla = undefined

-- ----------------------------------------------------------------------------
-- Exercício 3: Instância de Functor para Estrutura Árvore Binária
-- ----------------------------------------------------------------------------
-- Objetivo: Definir a instância da typeclass Functor para a estrutura 'Arvore a'.
-- A transformação deve ser aplicada recursivamente a todos os valores armazenados.

data Arvore a = Folha a 
              | No (Arvore a) (Arvore a)
              deriving (Show, Eq)

instance Functor Arvore where
    fmap f (Folha x)  = undefined
    fmap f (No esq dir) = undefined

-- ----------------------------------------------------------------------------
-- Exercício 4: Composição de Functores (Functor Aninhado)
-- ----------------------------------------------------------------------------
-- Objetivo: Dada uma estrutura aninhada do tipo '[Maybe a]', aplique uma função 
-- de transformação em todos os valores contidos no nível mais interno.
-- Dica: Combine dois mapeamentos 'fmap' (ou utilize 'fmap . fmap').

mapeiaListaDeMaybes :: (a -> b) -> [Maybe a] -> [Maybe b]
mapeiaListaDeMaybes f lista = undefined

-- ----------------------------------------------------------------------------
-- Exercício 5: Mônada Maybe – Operador de Bind (>>=)
-- ----------------------------------------------------------------------------
-- Objetivo: A função 'metadeSegura' retorna a metade de um número apenas se ele 
-- for par. Encadeie duas chamadas consecutivas de 'metadeSegura' utilizando o 
-- operador de bind (>>=) da Mônada Maybe na função 'quartoParteSegura'.

metadeSegura :: Int -> Maybe Int
metadeSegura n 
    | even n    = Just (n `div` 2)
    | otherwise = Nothing

quartoParteSegura :: Int -> Maybe Int
quartoParteSegura n = undefined

-- ----------------------------------------------------------------------------
-- Exercício 6: Mônada Maybe – Notação Do
-- ----------------------------------------------------------------------------
-- Objetivo: Implementar a função 'somaOpcionais' que recebe dois valores do tipo 
-- 'Maybe Int', extrai seus conteúdos utilizando a notação 'do' e retorna a soma 
-- envelopada em 'Just'. Se qualquer um dos parâmetros for 'Nothing', a função deve 
-- falhar graciosa e automaticamente retornando 'Nothing'.

somaOpcionais :: Maybe Int -> Maybe Int -> Maybe Int
somaOpcionais mx my = undefined

-- ----------------------------------------------------------------------------
-- Exercício 7: Mônada Either – Propagação de Erros com Mensagens
-- ----------------------------------------------------------------------------
-- Objetivo: Escrever uma função que valida e realiza a divisão de dois inteiros.
-- Se o divisor for 0, retorne 'Left "Divisao por zero"'.
-- Caso contrário, retorne 'Right (dividendo `div` divisor)'.

divisaoComErro :: Int -> Int -> Either String Int
divisaoComErro dividendo divisor = undefined

-- ----------------------------------------------------------------------------
-- Exercício 8: Mônada Lista – Computação Não-Determinística
-- ----------------------------------------------------------------------------
-- Objetivo: Utilizar a Mônada Lista via notação 'do' para gerar o produto cartesiano 
-- entre uma lista de números inteiros e uma lista de caracteres, retornando 
-- uma lista de tuplas.

produtoCartesiano :: [Int] -> [Char] -> [(Int, Char)]
produtoCartesiano numeros caracteres = undefined

-- ----------------------------------------------------------------------------
-- Exercício 9: Mônada Maybe – Encadeamento Triplo com Notação Do
-- ----------------------------------------------------------------------------
-- Objetivo: Reforçar o sequenciamento monádico extraindo valores de três parâmetros 
-- opcionais ('Maybe Int') dentro de um único bloco 'do'. Calcule a soma dos três 
-- números e retorne o resultado envelopado em 'return'. Se qualquer um dos três 
-- parâmetros for 'Nothing', a computação deve falhar e retornar 'Nothing'.

somaTresOpcionais :: Maybe Int -> Maybe Int -> Maybe Int -> Maybe Int
somaTresOpcionais mx my mz = undefined

-- ----------------------------------------------------------------------------
-- Exercício 10: Integrador – Functor e Mônada na Prática
-- ----------------------------------------------------------------------------
-- Objetivo: Criar a função 'processaPreco' que:
-- 1. Tenta buscar o preço de um produto por ID usando 'buscaPreco' (retorna Maybe Double).
-- 2. Aplica uma taxa de imposto de 10% (multiplicando por 1.10) sobre o preço encontrado 
--    utilizando o Functor de Maybe (fmap / <$>).

buscaPreco :: Int -> Maybe Double
buscaPreco 1 = Just 100.0
buscaPreco 2 = Just 250.0
buscaPreco _ = Nothing

processaPreco :: Int -> Maybe Double
processaPreco idProduto = undefined


-- ============================================================================
-- ROTINA PRINCIPAL (SUÍTE DE TESTES AUTOMATIZADOS)
-- ============================================================================

testa :: (Eq a, Show a) => String -> a -> a -> IO ()
testa descricao obtido esperado = do
    putStr $ descricao ++ " ... "
    if obtido == esperado
        then putStrLn "[OK]"
        else putStrLn $ "[FALHOU] \n    Esperado: " ++ show esperado ++ "\n    Obtido:   " ++ show obtido

main :: IO ()
main = do
    putStrLn "======================================================="
    putStrLn "INICIANDO BATERIA DE TESTES: FUNCTORES E MÔNADAS"
    putStrLn "=======================================================\n"
    
    putStrLn "--- Testes do Exercicio 1: multiplicaOpcional ---"
    testa "Multiplica Just 5 por 3" (multiplicaOpcional 3 (Just 5)) (Just 15)
    testa "Multiplica Nothing por 3" (multiplicaOpcional 3 Nothing) Nothing

    putStrLn "\n--- Testes do Exercicio 2: mapeiaSegundo ---"
    testa "Aplica (*2) na tupla (\"ID\", 10)" (mapeiaSegundo (*2) ("ID", 10)) ("ID", 20)
    testa "Aplica reverse na tupla (1, \"abc\")" (mapeiaSegundo reverse (1, "abc")) (1, "cba")

    putStrLn "\n--- Testes do Exercicio 3: Functor Arvore ---"
    let arvore = No (Folha 2) (Folha 3)
    testa "fmap (*10) sobre Arvore" (fmap (*10) arvore) (No (Folha 20) (Folha 30))

    putStrLn "\n--- Testes do Exercicio 4: mapeiaListaDeMaybes ---"
    testa "Mapeia (*2) em [Just 1, Nothing, Just 3]" 
          (mapeiaListaDeMaybes (*2) [Just 1, Nothing, Just 3]) 
          [Just 2, Nothing, Just 6]

    putStrLn "\n--- Testes do Exercicio 5: quartoParteSegura ---"
    testa "Quarta parte de 16 (Sucesso)" (quartoParteSegura 16) (Just 4)
    testa "Quarta parte de 14 (Falha no segundo passo)" (quartoParteSegura 14) Nothing
    testa "Quarta parte de 15 (Falha no primeiro passo)" (quartoParteSegura 15) Nothing

    putStrLn "\n--- Testes do Exercicio 6: somaOpcionais ---"
    testa "Soma Just 10 e Just 20" (somaOpcionais (Just 10) (Just 20)) (Just 30)
    testa "Soma Just 10 e Nothing" (somaOpcionais (Just 10) Nothing) Nothing

    putStrLn "\n--- Testes do Exercicio 7: divisaoComErro ---"
    testa "Divisao 10 por 2" (divisaoComErro 10 2) (Right 5)
    testa "Divisao 10 por 0" (divisaoComErro 10 0) (Left "Divisao por zero")

    putStrLn "\n--- Testes do Exercicio 8: produtoCartesiano ---"
    testa "Produto de [1, 2] e ['A', 'B']" 
          (produtoCartesiano [1, 2] ['A', 'B']) 
          [(1, 'A'), (1, 'B'), (2, 'A'), (2, 'B')]

    putStrLn "\n--- Testes do Exercicio 9: acumulaEstado (State) ---"
    testa "runState (acumulaEstado 15) 50" (runState (acumulaEstado 15) 50) (65, 65)
    testa "execState (acumulaEstado 10) 5"  (execState (acumulaEstado 10) 5) 15

    putStrLn "\n--- Testes do Exercicio 10: processaPreco ---"
    testa "Preco do produto 1 com imposto (100 * 1.1)" (processaPreco 1) (Just 110.0)
    testa "Preco do produto 99 (Inexistente)" (processaPreco 99) Nothing

    putStrLn "\n======================================================="
    putStrLn "TESTES FINALIZADOS"
    putStrLn "======================================================="