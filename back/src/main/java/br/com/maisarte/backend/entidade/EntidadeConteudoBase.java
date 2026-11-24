package br.com.maisarte.backend.entidade;

import jakarta.persistence.Column;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.MappedSuperclass;

@MappedSuperclass
public abstract class EntidadeConteudoBase {
    @Column(name = "foto_principal", length = 255)
    private String fotoPrincipal;

    @Column(name = "reputacao_score", nullable = false)
    private double reputacaoScore;

    @Column(nullable = false)
    private boolean verificado;

    @Column(nullable = false)
    private boolean ativo = true;

    @Enumerated(EnumType.STRING)
    @Column(name = "status_moderacao", nullable = false, length = 20)
    private StatusModeracao statusModeracao = StatusModeracao.PENDENTE;

    public String getFotoPrincipal() {
        return fotoPrincipal;
    }

    public void setFotoPrincipal(String fotoPrincipal) {
        this.fotoPrincipal = fotoPrincipal;
    }

    public double getReputacaoScore() {
        return reputacaoScore;
    }

    public void setReputacaoScore(double reputacaoScore) {
        this.reputacaoScore = reputacaoScore;
    }

    public boolean isVerificado() {
        return verificado;
    }

    public void setVerificado(boolean verificado) {
        this.verificado = verificado;
    }

    public boolean isAtivo() {
        return ativo;
    }

    public void setAtivo(boolean ativo) {
        this.ativo = ativo;
    }

    public StatusModeracao getStatusModeracao() {
        return statusModeracao;
    }

    public void setStatusModeracao(StatusModeracao statusModeracao) {
        this.statusModeracao = statusModeracao;
    }
}
