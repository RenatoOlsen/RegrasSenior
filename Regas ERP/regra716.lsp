@-------------------------------------------------------------------------------@
@ Regra 715 - Consiste NF para geração sem erro do arquivo eletronico da NFe    @
@-------------------------------------------------------------------------------@
@ Autor: Alvaro L. Moser          Em: 31/05/10                                  @
@-------------------------------------------------------------------------------@
@ Alterações: Rony Peters - Copiada a Regra para Base de Produção.                                                                  @
@-------------------------------------------------------------------------------@

Definir Numero VenNCodEmp;
Definir Numero VenNCodFil;
Definir Numero VenNCodCli;
Definir Alfa xMensag;
Definir Alfa xRetorn;
Definir Alfa cSigUfs;
Definir Alfa rSigUfs;
Definir Alfa xSeqIpv;
Definir Alfa xCgcCpf;
Definir Alfa xTnsPro;
Definir Alfa cTnsPro;
Definir Alfa xCstPis;
Definir Alfa xCstCof;
Definir Alfa xCodClf;
Definir Alfa xVenTcf;
Definir Alfa xFonCli1;
Definir Alfa xFonCli2;
Definir Alfa xFonCli3;
Definir Alfa xFonCli4;
Definir Alfa xChvnel;
Definir Alfa x1ChvNel;
Definir Numero xTam;
Definir Alfa xmensagem;
Definir Numero xerro;
Definir Alfa xretorno;
Definir Alfa xretornoerro;

xMensag = "";
xinderr = 0;

Definir Cursor CUR_E085CLI;
Definir Cursor CUR_E008CEP;
Definir Cursor CUR_E008RAI;

Cur_e085cli.Sql "Select nomcli,nencli,baicli,tipmer,tipcli,clicon,cepini, \
                        cepcli,foncli,insest,cgccpf,endent,nenent \
                 from e085cli \
                 where CodCli = :VenNCodCli";
Cur_E085Cli.AbrirCursor();
Se (Cur_E085cli.Achou)
inicio
  Se ((Cur_E085cli.Nencli = "") ou (Cur_E085cli.Nencli = " "))
  {
      xMensag = xMensag + " --> Numero End.Cliente não está preenchido";
      xInderr = 1;
  };
  Se ((Cur_E085cli.EndEnt <> " ") e ((Cur_E085cli.NenEnt = "") ou (Cur_E085cli.NenEnt = " ")))
  {
      xMensag = xMensag + " --> Numero End.Entrega não está preenchido";
      xInderr = 1;
  };/*
  xFonCli1 = Cur_E085cli.FonCli;
  TamanhoAlfa(xFonCli1, xTam);
  xFonCli2 = Cur_E085cli.FonCli;
  CopiarAlfa(xFonCli1,1,1);
  CopiarAlfa(xFonCli2,4,1);
  xFonCli3 = Cur_E085cli.FonCli;
  CopiarAlfa(xFonCli3,5,1);
  xFonCli4 = Cur_E085cli.FonCli;
  CopiarAlfa(xFonCli4,10,1);
  Se (((xTam <> 14) ou (xFonCli1 <> "(") ou (xFonCli2 <> ")") ou
      (xFonCli3 <> " ") ou (xFonCli4 <> " ")) e ((Cur_E085cli.FonCli <> "") e
      (Cur_E085cli.FonCli <> " ")))
  inicio
      xMensag = xMensag + " --> Fone do Cliente não está na máscara '(99) 9999 9999' - ex: (48) 2106 6000";
      xInderr = 1;
  fim;*/
  Se ((Cur_E085cli.BaiCli = "") ou (Cur_E085cli.BaiCli = " "))
  {
     xMensag = xMensag + " --> Bairro End.Cliente não está preenchido";
     xInderr = 1;
  };
  TamanhoAlfa(Cur_E085cli.NomCli, xTam);

  /* --> truncado para quebrar nome razão social
  Se (xTam > 60)
  {
     xMensag = xMensag + " --> Tamanho Maximo Razão Social Cliente é 60 caracteres";
     xInderr = 1;
  };
  */

  Se ((Cur_E085cli.CliCon = "S") e ((Cur_E085cli.InsEst = "") ou (Cur_E085cli.InsEst = " "))) @ Cliente Contribuinte de ICMS @
  {
     xMensag = xMensag + " --> Inscr.Estadual de Cliente Contribuinte ICMS não está preenchida";
     xInderr = 1;
  };
  
  /*
  Se ((Cur_E085cli.CliCon = "N") e ((Cur_E085cli.InsEst <> "") ou (Cur_E085cli.InsEst <> " ") ou (Cur_E085cli.InsEst <> IndAux1) ou
  (Cur_E085cli.InsEst <> IndAux))) @ Cliente NAO Contribuinte de ICMS @
  {
     xMensag = xMensag + " --> Inscr.Estadual de Cliente Não Contribuinte ICMS não deve ser preenchida";
     xInderr = 1;
  };
  
  */
   /*
  Se ((Cur_E085cli.CliCon = "N") e ((Cur_E085cli.InsEst <> "isento") ou (Cur_E085cli.InsEst <> "ISENTO"))) @ Cliente NAO Contribuinte de ICMS @
  {
     xMensag = xMensag + " --> Inscr.Estadual de Cliente Não Contribuinte ICMS não deve ser preenchida";
     xInderr = 1;
  };
  */
/*  IntParaAlfa(Cur_E085cli.CgcCpf,xCgcCpf);
  Se ((Cur_E085cli.TipMer = "I") e (Cur_E085cli.TipCli = "J"))
  inicio
     CNPJValido(xCgcCpf, xRetorn);
     Se (xRetorn = "N")
     inicio
         xMensag = xMensag + " --> CNPJ do Cliente Inválido (calculo DV)";
         xInderr = 1;
     fim;
  fim;    
  Se ((Cur_E085cli.TipMer = "I") e (Cur_E085cli.TipCli = "F"))
  inicio
     CPFValido(xCgcCpf, xRetorn);
     Se (xRetorn = "N")
     inicio
         xMensag = xMensag + " --> CPF do Cliente Inválido (calculo DV)";
         xInderr = 1;
     fim;
  fim; */
  Se (Cur_E085cli.TipMer = "I")
  {
      xCepIni = Cur_E085cli.CepIni;
      Se (xCepIni = 0)
      {
          xCepIni = Cur_E085cli.CepCli;
          Cur_E008CEP.SQL "SELECT CodRai,Sigufs FROM E008CEP \
                           WHERE CEPINI <=:xCepIni and \
                                 CEPFIM >=:xCepIni";          
      };
      Senao
      {
          Cur_E008CEP.SQL "SELECT CodRai,Sigufs FROM E008CEP \
                           WHERE CEPINI =:xCepIni";
      };
      Cur_E008CEP.AbrirCursor();
      Se (Cur_E008CEP.Achou)
      {
          xCodRai = Cur_E008CEP.CodRai;
          cSigufs = Cur_E008CEP.SigUfs;
          Cur_E008RAI.SQL "SELECT SigUfs FROM E008RAI \
                           WHERE CodRai =:xCodRai";
          Cur_E008RAI.AbrirCursor();
          Se (Cur_E008RAI.Achou)
          {
              rSigUfs = Cur_E008RAI.SigUfs;
              Se (cSigUfs <> rSigUfs)
              {
                 xMensag = xMensag + " --> UF do Código Rais do Municipio difere da UF do CEP do Cliente";
                 xInderr = 1;
              };
          };
          Senao
          {
              xMensag = xMensag + " --> Código Rais do Municipio do Cep do Cliente Inválido";
              xInderr = 1;
          };                  
          Cur_E008RAI.FecharCursor();
     };
      Senao
      {
          xMensag = xMensag + " --> CEP Inicial da Faixa de Cep do Cliente Inválido";
          xInderr = 1;
      };
      Cur_E008CEP.FecharCursor();
  };
};
Cur_E085Cli.FecharCursor();

Se (xInderr = 1)
{             
   Mensagem (ERRO,xMensag);
}

x=0;