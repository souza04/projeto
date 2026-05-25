-- Migration: controle de votos por usuário
-- Execute este script no banco de dados "buyhappy"

CREATE TABLE IF NOT EXISTS voto_usuario (
    id            INT          NOT NULL AUTO_INCREMENT,
    id_avaliacao  INT          NOT NULL,
    id_usuario    INT          NOT NULL,
    tipo          ENUM('up','down') NOT NULL,
    criado_em     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_voto (id_avaliacao, id_usuario),   -- 1 voto por usuário por avaliação
    CONSTRAINT fk_voto_avaliacao FOREIGN KEY (id_avaliacao) REFERENCES avaliacao(id_Avaliacao),
    CONSTRAINT fk_voto_usuario   FOREIGN KEY (id_usuario)   REFERENCES usuario(id_Usuario)
);
