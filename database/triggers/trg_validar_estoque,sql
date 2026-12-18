
-- 
--

/*TRIGGER P/ PROTEÇÃO DO ESTOQUE contra valores negativos ref aos produtos, 
que possam vir a ser inseridos ou atualizados na tabela de produtos - TB_PRODUTOS. 
*/

CREATE OR REPLACE TRIGGER TRG_VALIDAR_ESTOQUE 
BEFORE INSERT OR UPDATE OF ESTOQUE 
ON TB_PRODUTOS 
FOR EACH ROW 
BEGIN 
 IF :NEW.ESTOQUE < 0 THEN 
   RAISE_APPLICATION_ERROR (-20012,
                            "O ESTOQUE NÃO PODE SER NEGATIVO!");

        END IF;

END; 

/ 

