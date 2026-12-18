-- prc registrar entrada/ controle de entrada de produtos em estoque 




create or replace PROCEDURE PRC_REGISTRAR_ENTRADA (
    P_ID_PRODUTO IN TB_PRODUTOS.ID_PRODUTO%TYPE,
    P_QUANTIDADE IN NUMBER
)
IS
BEGIN
    -- 1. Validar a quantidade
    IF P_QUANTIDADE IS NULL OR P_QUANTIDADE <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'A quantidade de entrada deve ser maior que zero.'
        );
    END IF;

    -- 2. Atualizar o estoque do produto
    UPDATE TB_PRODUTOS
    SET ESTOQUE = ESTOQUE + P_QUANTIDADE
    WHERE ID_PRODUTO = P_ID_PRODUTO;

    -- 3. Verificar se o produto existe
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Produto não encontrado.'
        );
    END IF;

    -- 4. Registrar a movimentação
    INSERT INTO TB_MOVIMENTACOES_ESTOQUE (
        ID_MOVIMENTACAO,
        ID_PRODUTO,
        TIPO,
        QUANTIDADE,
        DATA_MOVIMENTACAO,
        ORIGEM
    )
    VALUES (
        SEQ_ID_MOV.NEXTVAL,
        P_ID_PRODUTO,
        'ENTRADA',
        P_QUANTIDADE,
        SYSDATE,
        'REPOSICAO'
    );

END PRC_REGISTRAR_ENTRADA;
/
