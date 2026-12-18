-- prc registrar saida/ controlar saida dos produtos em estoque 


create or replace PROCEDURE PRC_REGISTRAR_SAIDA (
    P_ID_PRODUTO IN TB_PRODUTOS.ID_PRODUTO%TYPE,
    P_QUANTIDADE IN NUMBER
)
IS
    V_ESTOQUE TB_PRODUTOS.ESTOQUE%TYPE;
BEGIN
    -- 1. Validar a quantidade
    IF P_QUANTIDADE IS NULL OR P_QUANTIDADE <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'A quantidade de saída deve ser maior que zero.'
        );
    END IF;

    -- 2. Consultar e bloquear o produto durante a operação
    BEGIN
        SELECT ESTOQUE
        INTO V_ESTOQUE
        FROM TB_PRODUTOS
        WHERE ID_PRODUTO = P_ID_PRODUTO
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'Produto não encontrado.'
            );
    END;

    -- 3. Verificar se existe estoque suficiente
    IF V_ESTOQUE < P_QUANTIDADE THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Estoque insuficiente para realizar a saída.'
        );
    END IF;

    -- 4. Diminuir o estoque
    UPDATE TB_PRODUTOS
    SET ESTOQUE = ESTOQUE - P_QUANTIDADE
    WHERE ID_PRODUTO = P_ID_PRODUTO;

    -- 5. Registrar a movimentação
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
        'SAIDA',
        P_QUANTIDADE,
        SYSDATE,
        'AJUSTE'
    );

END PRC_REGISTRAR_SAIDA;
/
