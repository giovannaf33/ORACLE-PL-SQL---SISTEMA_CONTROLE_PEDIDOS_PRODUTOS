

CREATE TABLE TB_MOVIMENTACOES_ESTOQUE ( ID_MOVIMENTACAO NUMBER PRIMARY KEY,
                                        ID_PRODUTO      NUMBER NOT NULL, 
										TIPO            VARCHAR2 (20) NOT NULL, 
										QUANTIDADE      NUMBER NOT NULL, 
										DATA_MOVIMENTACAO DATE DEFAULT SYSDATE NOT NULL, 
										ORIGEM           VARCHAR2 (20) NOT NULL,
									
									
									CONSTRAINT FK_MOV_ESTOQUE_PRODUTO
									    FOREIGN KEY (ID_PRODUTO)
										REFERENCES TB_PRODUTOS (ID_PRODUTO), 
										
										
									CONSTRAINT CK_MOV_ESTOQUE_TIPO
									    CHECK (TIPO IN ('ENTRADA', 'SAIDA')),
										
									CONSTRAINT CK_MOV_ESTOQUE_QUANTIDADE 
									   CHECK (QUANTIDADE > 0));
