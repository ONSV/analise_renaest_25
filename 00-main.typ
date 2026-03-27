#include "01-folha_de_rosto.typ"

#set page(
  paper: "a4",
  margin: (x: 25mm, y: 30mm),
  footer: [
    #stack(
      spacing: 0.5em,
      line(length: 100%, stroke: (paint: rgb("#333333"), thickness: 0.5pt)),
      block(
        [
          #set text(10pt, rgb("#333333"))
          _onsv.org.br_
          #h(1fr)
          #context(counter(page).display())
        ]
      )
    )
  ],
  header: [
    #stack(
      spacing: 0.5em,
      grid(
        columns: (1fr, 1fr, 1fr),
        [
          #set align(left)
          #image("/icon/onsv_logo_header.png", width: 75%)
        ],
        " ",
        [
          #set align(right)
          #image("/icon/obs2030.png", width: 35%)
        ]
      ),
      line(length: 100%, stroke: (paint: rgb("#333333"), thickness: 0.5pt))
    )
  ]
)

#set par(justify: true)

#set text(
  size: 11pt,
  font: "Open Sans",
  fill: rgb("#1a1a1a"),
  lang: "pt",
  hyphenate: false
)

#set heading(numbering: "1.1")

#show heading: set text(rgb("#00496d"))

#show link: underline

#show figure.caption: emph

#show figure.caption: it => [
  #text(
    10pt,
    fill: rgb("#00496d"),
    style: "italic",
    context {
      "Figura "
      it.counter.display(it.numbering)
      ": "
      it.body
    }
  )
]

#set figure.caption(position: top)

#let fonte(term) = {
  align(
    center,
    text(
      10pt,
      fill: rgb("#00496d"))[Fonte: #term]
  )
}



#include "02-expediente.typ"
#include "03-metadados.typ"
#pagebreak()
#include "05-sumario_executivo.typ"
#pagebreak()
#include "04-sumario.typ"

#pagebreak()

= INTRODUÇÃO

O Registro Nacional de Sinistros e Estatísticas de Trânsito (RENAEST) é uma base de dados nacional criada com o objetivo de integrar os registros de sinistros de trânsito de todas as 27 unidades federativas do Brasil. Estabelecido pela Resolução nº 208 do Conselho Nacional de Trânsito (CONTRAN) em 2006, o sistema oferece informações detalhadas sobre as ocorrências, os veículos envolvidos e as vítimas dos sinistros. Conforme a Resolução CONTRAN nº 808 de 2020, o RENAEST é definido como “o sistema de registro, gestão e controle de dados e informações sobre sinistros e estatísticas de trânsito" coletados pelos órgãos que compõem o Sistema Nacional de Trânsito (SNT) @contranResolucaoCONTRANNo2020.

Este trabalho é uma atualização de uma análise previamente realizada sobre os dados disponibilizados no RENAEST. Os dados atuais abrangem o período de 2018 a 2025, com a última atualização ocorrendo em 13 de fevereiro de 2026, incluindo registros de sinistros de trânsito de janeiro de 2018 a outubro de 2025. O sistema ainda se encontra em fase de implantação, o que resulta em um conjunto de dados incompleto. De acordo com informações disponíveis no portal do RENAEST, não há registros de rodovias federais e existem lacunas de dados para algumas unidades da federação no período de 2018 a 2024 @ministeriodostransportesRegistroNacionalAcidentes2023a.

O objetivo deste trabalho é reavaliar a completude dos dados do RENAEST à luz das atualizações mais recentes, levando em consideração as limitações de análise decorrentes dessas lacunas. A estrutura do documento inclui: Histórico do RENAEST; Avaliação da completude dos dados; e Conclusões.

A análise foi realizada utilizando a linguagem de programação R @rcoreteam2021, com o auxílio das bibliotecas do Tidyverse @wickhamWelcomeTidyverse2019. Os códigos utilizados na produção deste relatório estão disponíveis no GitHub do Observatório Nacional de Segurança Viária: https://github.com/ONSV/analise_renaest_25.

A terminologia empregada neste documento segue as diretrizes da Associação Brasileira de Normas Técnicas - ABNT NBR 10697:2020 @abntNBR10697Pesquisa2020 para estudos de sinistros de trânsito.

#pagebreak()


= HISTÓRICO DO RENAEST

Os itens a seguir descrevem um resgate histórico das tentativas de sistematização dos dados de sinistros de trânsito no Brasil, desde a instituição do Sistema Nacional de Estatísticas de Trânsito (SINET), até a efetiva implementação do atual RENAEST.

*1994*: surge o Sistema Nacional de Estatísticas de Trânsito (SINET), instituído pela portaria nº 2, de 28 de janeiro de 1994, publicada no Diário Oficial da União, conforme indicado na @fig-portaria #cite(<denatranPortariaNo281994>).

\
#figure(
  image("img/portaria2.png"),
  caption: [Portaria nº 2, de 28 de janeiro de 1994, que instituiu o Sistema Nacional de Estatísticas de Trânsito (SINET).],
) <fig-portaria>

#fonte(cite(<denatranPortariaNo281994>))

*1997*: Surge o Código de Trânsito Brasileiro (CTB), pela Lei nº 9.503, de 23 de setembro de 1997 @brasilLeiNo5031997a. Em particular, os incisos X e XI do Art. 19 expressam as obrigações relacionadas à organização e padronização dos registros de sinistros de trânsito:

#block(
  width: 80%,
  inset: 8pt,
  fill: silver,
  [
    Art. 19. Compete ao órgão máximo executivo de trânsito da União:

    X - organizar a estatística geral de trânsito no território nacional, definindo os dados a serem fornecidos pelos demais órgãos e promover sua divulgação;

    XI - estabelecer modelo padrão de coleta de informações sobre as ocorrências de sinistros de trânsito e as estatísticas do trânsito;
  ]
)

*2000*: Criação do comitê de gestão do SINET e instituição do manual de procedimentos 2000-2001 do SINET, por meio da Portaria nº 59, de 15 de setembro de 2000 @denatranPortariaNo592000.

*2006*: Criação do RENAEST a partir da Resolução nº 208/06 do CONTRAN, como o "sistema de registro, gestão e controle de dados estatísticos sobre acidentalidade no trânsito, integrado ao sistema de Registro Nacional de Veículos Automotores - RENAVAM, ao Registro Nacional de Condutores Habilitados - RENACH e ao Registro Nacional de Infrações - RENAINF" @contranResolucao208262006. Nesse ano, o RENAEST substituiu o SINET.

*2016*: Publicação da Resolução CONTRAN nº 607, de 24 de maio de 2016, acrescentando novas providências ao RENAEST. Entre elas, possibilita que o Corpo de Bombeiros, Ministério da Saúde, Secretarias de Saúde dos estados e Distrito Federal e o Seguro Obrigatório de Danos Pessoais Causados por Veículos Automotores de Vias Terrestres, ou por sua Carga, a Pessoas Transportadas ou Não (DPVAT) integrem o RENAEST, desde que formalizado convênio com os órgãos de trânsito dos estados, municípios e Distrito Federal. Além disso, especifica que os dados deverão ser coletados a partir do Boletim de Ocorrência de Acidente de Trânsito (BOAT) @contranResolucao607242016.

*2018*: Criado o Plano Nacional de Redução de Mortes e Lesões no Trânsito (PNATRANS), pela Lei n 13.614/18 #cite(<brasilCriaPlanoNacional2018>), que orienta gestores de trânsito a implementarem ações com objetivo de reduzir mortes e lesões no trânsito.

*2018*: Acréscimo no CTB do procedimento de tratamento e consolidação dos dados estatísticos de sinistros de trânsito, conforme #cite(<brasilCriaPlanoNacional2018>, form: "prose"):

#block(
  width: 80%,
  inset: 8pt,
  fill: silver,
  [
    § 9º Os dados estatísticos coletados em cada Estado e no Distrito Federal serão tratados e consolidados pelo respectivo órgão ou entidade executivos de trânsito, que os repassará ao órgão máximo executivo de trânsito da União até o dia 1º de março, por meio do sistema de registro nacional de sinistros e estatísticas de trânsito.
  ]
)

*2020*: Publicação da Resolução CONTRAN nº 808, de 15 de dezembro de 2020, dispondo a respeito do RENAEST em sua totalidade. Trata-se da resolução mais atual no que diz respeito à coleta e gestão dos dados de sinistros de trânsito do RENAEST @contranResolucaoCONTRANNo2020.

*2022*: A Resolução CONTRAN nº 907 de 2022 revogou a Resolução CONTRAN nº 019 de 1998 e passou a tratar das competências para nomeação dos coordenadores do RENAVAM (Registro Nacional de Veículos Automotores) e do RENACH (Registro Nacional de Carteiras de Habilitação). Essa resolução incluiu o RENAINF (Registro Nacional de Infrações de Trânsito) e o RENAEST (Registro Nacional de Sinistros e Estatísticas de Trânsito) @contranResolucaoCONTRANNo2022.

Na @fig-historico a seguir é apresentada uma linha do tempo das principais ações relacionadas à organização e sistematização dos registros de sinistros de trânsito no Brasil.

\
#figure(
  image("img/historico.png"),
  caption: [Linha do tempo com alguns elementos históricos do RENAEST],
) <fig-historico>

#fonte(
  [
    Os autores (2026), com base em #cite(<denatranPortariaNo281994>), #cite(<brasilLeiNo5031997a>), #cite(<denatranPortariaNo592000>), #cite(<contranResolucao208262006>), #cite(<contranResolucao607242016>), #cite(<brasilCriaPlanoNacional2018>), #cite(<contranResolucaoCONTRANNo2020>) e #cite(<contranResolucaoCONTRANNo2022>)
  ]
)

#pagebreak()


= AVALIAÇÃO DA COMPLETUDE DOS DADOS

A avaliação da completude dos dados nesta atualização seguiu a mesma metodologia adotada nas análises anteriores, considerando duas abordagens principais. A primeira teve como objetivo diagnosticar, de forma geral, os campos que apresentam valores “não informados” nos registros. Essa análise permite uma avaliação indireta do nível de padronização dos registros, visto que um campo pode constar como “não informado” no RENAEST por duas razões principais:

+ O campo não existe no modelo de boletim de ocorrência utilizado;
+ O campo não foi preenchido pelo agente responsável pelo registro da ocorrência.

A segunda abordagem buscou um diagnóstico específico do nível de completude dos dados considerados essenciais para o registro de um sinistro de trânsito. Essa análise se faz necessária, pois alguns campos são aplicáveis apenas a determinados tipos de ocorrência. Por exemplo, sinistros registrados em rodovias exigem informações diferentes das ocorrências em vias urbanas.

Assim como no estudo anterior, a avaliação foi realizada considerando duas bases de dados disponibilizadas pelo RENAEST: Acidentes e Vítimas.

Nesta atualização, além da análise da totalidade dos dados disponibilizados pelo RENAEST, foram novamente conduzidas avaliações desagregadas por unidade da federação, permitindo uma comparação entre os períodos e a identificação de eventuais avanços ou persistências nas lacunas de informações.

== Dados Não Informados

A base de dados de "Acidentes" analisada nesta atualização mantém a mesma estrutura das avaliações anteriores, composta por 35 campos. No entanto, observa-se um aumento no volume de registros, passando de 6,6 milhões em 2025 para 8,2 milhões na versão mais recente. Apesar dessa ampliação, a baixa completude de determinados campos persiste. O campo `lim_velocidade`, que indica o limite de velocidade da via onde ocorreu o sinistro, continua sendo o mais incompleto, constando como “não informado” em 97,91% dos registros, sugerindo um aumento em relação à análise anterior (97,82%). A @plot-pna-acidentes apresenta o percentual de dados “não informados” para cada campo do registro do sinistro, permitindo a visualização detalhada da completude dos dados.

#figure(
  image("plot/pna_acidentes_rod.png", width: 100%),
  caption: [
    Percentual de dados não disponíveis em cada variável do conjunto "Acidentes"
  ],
) <plot-pna-acidentes>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

As variáveis que permanecem integralmente preenchidas nesta atualização são: `ano_acidente`, `chv_localidade`, `codigo_ibge`, `data_acidente`, `dia_semana`, `km_via_acidente`, `mês_acidente`, `mês_ano_acidente`, `num_acidente`, `qtde_acid_com_obitos`, `qtde_acidente`, `qtde_envolvidos`, `qtde_feridosilesos`, `qtde_obitos` e `uf_acidente`. Para os demais campos, observa-se variações nos percentuais de completude em relação à análise anterior. Os demais campos que apresentaram algum nível de incompletude foram: `fase_dia` (2,29%), `hora_acidente` (2,56%), `end_acidente` (5,13%),`tp_acidente` (5,53%), `bairro_acidente` (41,39%), `cond_meteorologica` (52,89%), `longitude_acidente` (55,42%), `latitude_acidente` (55,42%), `num_end_acidente` (61,82%), `tp_rodovia` (62,09%), `tp_pavimento` (68,49%), `cond_pista` (72,22%), `ind_acostamento` (73,74%), `tp_cruzamento` (76,29%), `ind_cantcentral` (84,46%), `tp_curva` (85,38%), `ind_guardrail` (87,23%), `tp_pista` (91,85%), `cep_acidente` (95,03%) e `lim_velocidade` (97,91%).

Embora os percentuais de incompletude tenham apresentado pequenas variações em relação à análise anterior, a estrutura geral dos dados mantém o mesmo padrão observado anteriormente. Destaca-se que os campos `latitude_acidente` e `longitude_acidente` que apresentaram uma redução expressiva na taxa de valores ausentes, passando de aproximadamente 61,98% para 55,42% o que indica uma melhoria na padronização do preenchimento dessas informações. Por outro lado, o campo `tp_pavimento` teve um leve aumento na incompletude, passando de 66,68% para 68,49%. O campo `lim_velocidade` segue sendo o mais incompleto, com um percentual de ausência praticamente inalterado em relação ao estudo anterior.

Nas bases de dados relacionadas às Vítimas, persistem os mesmos padrões de incompletude observados anteriormente, com campos como `genero`, `tp_envolvido`, `faixa_idade`, `gravidade_lesao`, `susp_alcool` e `equip_segurança` apresentando registros “não informados”. Informações mais detalhadas sobre a distribuição desses dados podem ser verificadas na @fig-pna-vitimas.

#figure(
  image("plot/pna_vitimas_BR.png", width: 100%),
  caption: [
    Percentual de dados não informados na base de dados "Vítimas"
  ],
) <fig-pna-vitimas>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

Os percentuais de registros “não informados” para os principais campos mantêm a mesma tendência observada previamente, com as seguintes taxas atualizadas: `genero` (14,71%), `tp_envolvido` (19,54%), `faixa_idade` (30,10%), `gravidade_lesao` (34,11%), `susp_alcool` (71,75%) e `equip_seguranca` (77,40%).


== Dados Não Informados Comuns a Todas as Ocorrências

Nesta segunda abordagem, manteve-se o foco na análise dos campos comuns a qualquer registro de sinistro, independentemente de sua ocorrência em área urbana ou rodovia. A presença de dados “não informados” nesses casos segue refletindo deficiências no processo de registro. A persistência dessas lacunas pode comprometer a qualidade das análises realizadas a partir dos dados disponibilizados no RENAEST.

Para essa análise, foram considerados como campos não comuns os seguintes campos presentes na base “Acidentes”: `num_end_acidente`, `km_via_acidente`, `tp_rodovia`, `tp_cruzamento`, `tp_curva`, `tp_pista`, `ind_guardrail`, `ind_cantcentral`, `ind_acostamento`. A @fig-pna-acidentes-br apresenta apenas os campos comuns.

Para as bases de dados “Vítimas”, todos os campos foram considerados comuns a todas as ocorrências.

#figure(
  image("plot/pna_acidentes_BR.png", width: 100%),
  caption: [
    Percentual de campos comuns não informados no conjunto de dados "Acidentes".
  ],
) <fig-pna-acidentes-br>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)


== Análise da Evolução do Número de Sinistros por UF

Esta seção tem por objetivo analisar a evolução do número anual de sinistros de trânsito ao longo do período 2018-2024 (anos com 12 meses concluídos) por unidade da federação, a fim de avaliar a variabilidade desses valores e identificar dados faltantes (não enviados e, portanto, não consolidados no RENAEST). Esta análise não tem por objetivo avaliar o desempenho em termos do aumento ou redução do número de sinistros em cada unidade da federação ao longo do tempo.

O coeficiente de variação calculado para cada unidade da federação representa a medida de variabilidade utilizada. O cálculo do coeficiente de variação (CV) é dado pela @eq-cv. Na equação, o $sigma$ é o desvio padrão da amostra, e o $accent(x, macron)$ é a média da amostra.

#set math.equation(numbering: "(1)")

$ C V = sigma / accent(x, macron) $ <eq-cv>

O CV expressa, portanto, o valor do desvio padrão em relação à média, ou seja, um CV igual a 50%, por exemplo, significa que o valor do desvio padrão corresponde a 50% do valor da média. Quanto maior o valor do CV, maior a variabilidade dos dados de cada unidade da federação e, portanto, maior a possibilidade de alguma deficiência na consolidação dos dados. Unidades da federação com valor elevado de CV podem:

- Estar com dados faltantes em um ou mais meses do ano;
- Apresentarem, de fato, variação nos últimos 5 anos (porém, quanto maior for esta variação, maior a probabilidade de que não seja natural).

A maioria das unidades da federação resultou com um elevado CV. Como no próprio portal do RENAEST é informado que há dados faltantes, é excluída a possibilidade de análise real do número de sinistros por unidade da federação. Isso porque não é possível afirmar que o número de sinistros indicado na base de dados do RENAEST corresponde à totalidade dos registros efetivamente realizados na unidade da federação. O Apêndice II contém os gráficos com o número de sinistros por ano para cada unidade da federação e os valores do CV, em conjunto com o número médio anual considerando o período 2018-2024 a partir dos dados disponibilizados no RENAEST.

A partir da mesma base de dados, foi elaborada uma tabela resumo, contendo o número de sinistros registrados segundo o RENAEST e o coeficiente de variação (CV) calculado para cada unidade da federação (ver @tbl-cv-uf). Assim, foi possível observar algumas evidências de descontinuidade no fornecimento dos dados para o RENAEST como, por exemplo:

- A falta de dados no estado do Amapá em 2018 e 2024;
- A falta de dados no estado do Maranhão em 2024;
- A falta de dados no estado do Rio Grande do Norte em 2023 e 2024;
- O estado do Amazonas constar apenas 6 registros em 2022;
- O estado do Amapá constar apenas 1 registro em 2023;
- O estado de São Paulo ter apenas 4.868 sinistros em 2018 (menos que Tocantins) e, em 2019 subir para 188.536;
- Estados com valores muito distintos entre os anos (elevado coeficiente de variação), seja decrescendo ou aumentando muito o número de sinistros ano a ano.

#figure(
  table(
    image("plot/tab1.png"),
    stroke: none
  ),
  caption: [Número de sinistros anuais por unidade federativa e CV por UF]
) <tbl-cv-uf>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

A @fig-cv-acidentes-total apresenta, em ordem crescente, o coeficiente de variação (CV) de cada unidade federativa.

\
#figure(
  image("plot/cv_acidentes_total.png"),
  caption: [
    Coeficiente da Variação por UF, considerando dados até dezembro de 2023
  ]
) <fig-cv-acidentes-total>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)


As unidades da federação com menor CV foram:
- 1º) Rio Grande do Sul, com 4,35%;
- 2º) Minas Gerais, com 9,02%;
- 3º) Paraná, com 9,90%;
- 4º) Goiás, com 10,63%;
- 5º) Acre, com 13,31%.


As unidades da federação com maior CV foram:
- 27º) Amazonas, com 150,61%;
- 26º) Maranhão, com 108,62%;
- 25º) Amapá, com 93,81%;
- 24º) Alagoas, com 78,18%;
- 23º) Rio Grande do Norte, com 77,02%.


Como já destacado, a precisão dos registros é fundamental para a qualidade do estudo e
a validade de suas conclusões. Entretanto, observa-se um aumento do CV na maioria das unidades federativas em relação à análise anterior e a ausência de dados em algumas unidades federativas em 2018, 2023 e 2024. Esse resultado compromete a análise e sugere maior incompletude dos dados em algumas unidades federativas.

== Dados Não Informados Comuns a Todas as Ocorrências - Análise por Unidade da Federação

A análise da ocorrência de dados “não informados” considerou apenas os campos comuns a todas as ocorrências, abrangendo informações sobre o sinistro e as vítimas por unidade da federação. Por essa razão, na avaliação dos registros de ocorrência, foram excluídos os campos específicos de localização e infraestrutura viária, como `num_end_acidente`, `km_via_acidente`, `tp_rodovia`, `tp_cruzamento`, `tp_curva`, `tp_pista`, `ind_guardrail`, `ind_cantcentral` e `ind_acostamento`. Já para as informações relativas às vítimas, não houve necessidade de exclusão de variáveis.

Cada coluna do conjunto de dados possui algum valor que indica dado faltante. Na maioria, o dado faltante é indicado como “não informado”. Assim, calculou-se a taxa de dados não informados, ou seja, dados faltantes, de cada coluna (campo) para cada unidade da federação.

Todos os estados e DF apresentaram algum percentual de dados não informados em algum dos conjuntos de dados, conforme pode ser observado a partir da análise dos gráficos no Apêndice III. A @tbl-pna-uf e a @tbl-pna-vitimas contêm um resumo dos dados apresentados nos gráficos, com a média geral de cada UF considerando apenas os campos comuns a todos os boletins de ocorrência.


#figure(
  table(
    image("plot/tab2.png"),
    stroke: none
  ),
  caption: [Percentual de campos não informados para as 8 variáveis menos informadas por UF e BR, no conjunto "Acidentes"]
) <tbl-pna-uf>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

Na base de dados “Acidentes”, o campo com maior percentual de ausência de informação foi o limite de velocidade, presente em apenas 2,09% das ocorrências. Em seguida, destaca-se o CEP do local do sinistro, também com elevada omissão nos registros. A condição da pista, variável essencial para a identificação de locais críticos de sinistros de trânsito, apresentou um índice significativo de lacunas, estando ausente em 71,22% dos casos.

A @fig-pna-acidentes-uf apresenta o percentual de dados comuns não informados por unidade da federação e do Brasil. É possível perceber que, apesar de alguns campos (variáveis) possuírem falta de dados maior que 50%, todos os estados e Distrito Federal mantém uma proporção de falta de dados total menor que 50%, ou seja, mais da metade dos campos de todos as unidades federativas ao longo dos 6 anos de dados do RENAEST estão preenchidas.

\
#figure(
  image("plot/pna_acidentes_mean.png", width: 100%),
  caption: [
    Percentual de campos comuns não informados por UF e Brasil no conjunto de dados "Acidentes"
  ]
) <fig-pna-acidentes-uf>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)


As unidades da federação que apresentaram os melhores níveis de completude para esta base de dados foram:

- 1º) Acre, com 12,18% de campos não informados;
- 2º) Mato Grosso do Sul, com 12,46% de campos não informados;
- 3º) Goiás, com 13,09% de campos não informados;
- 4º) São Paulo, com 15,25% de campos não informados;
- 5º) Alagoas, com 15,87% de campos não informados.

Observa-se uma mudança de posições em relação à análise anterior entre Acre, Mato Grosso do Sul e Goiás. Embora o estado do Mato Grosso do Sul tenha tido uma leve redução, passando de 13,11% para 12,46%, o Acre teve uma redução ainda maior, passando de 14,02% para 12,18%, tornando-se a unidade da federação com o melhor nível de completude nesta base de dados. Alagoas também registrou uma completude maior em relação à análise anterior, com 15,87% de campos não informados e passou a integrar os cinco estados com os melhores níveis de completude, substituindo o Distrito Federal.

Em contrapartida, as unidades da federação que apresentaram os piores níveis de completude para esta base de dados foram:

- 27º) Amazonas, com 30,84% de campos não informados;
- 26º) Santa Catarina, com 30,77% de campos não informados;
- 25º) Pernambuco, com 29,95% de campos não informados;
- 24º) Bahia, com 27,53% de campos não informados;
- 23º) Maranhão 27,51% de campos não informados.

Também observa-se uma mudança de posições entre Amazonas, Santa Catarina e Pernambuco em relação à análise anterior. Amazonas, que antes ocupava a 26º posição, apresentou uma leve redução, passando de 30,85% para 30,84%. Embora Santa Catarina, que antes ocupava a 25º posição, também tenha apresentado uma leve redução em relação à análise anterior, Pernambuco teve uma queda ainda mais acentuada, passando de 31,65% para 29,95%. A 24º e 23º posição representam a Bahia e o Maranhão, respectivamente, posições que eram ocupadas pelos estados do Piauí e Tocantins na análise anterior.

#figure(
  table(
    image("plot/tab3.png"),
    stroke: none
  ),
  caption: [Percentual de campos não informados no conjunto "Vítimas"]
) <tbl-pna-vitimas>


#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

Em relação à base de dados “Vítimas”, em média, o campo do boletim de ocorrência que apresenta maior percentual de “não informado” foi o uso de equipamento de segurança, não sendo informado em 77,40% das ocorrências, seguido da informação sobre suspeita de álcool, com 71,75% dos casos não informados. A @fig-pna-vitimas-uf apresenta o percentual de campos comuns não informados no conjunto “Vítimas”.

\
#figure(
  image("plot/pna_vitimas_mean.png", width: 100%),
  caption: [
    Percentual de campos comuns não informados por UF e Brasil no conjunto de dados "Vítimas"
  ]
) <fig-pna-vitimas-uf>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

Nesse gráfico, é possível perceber que o Brasil tem um percentual de dados não informados menor que no conjunto de dados de “Acidentes” e tem mais unidades federativas com mais falta de dados.

As unidades da federação que apresentaram os melhores níveis de completude para a base de dados Vítimas foram:

- 1º) Distrito Federal, com 7,43% de campos não informados;
- 2º) Rondônia, com 8,79% de campos não informados;
- 3º) Alagoas, com 9,18% de campos não informados;
- 4º) Paraná, com 9,36% de campos não informados;
- 5º) Minas Gerais, com 10,60% de campos não informados.

Embora os estados com os melhores níveis de completude permaneçam os mesmos e nas mesmas posições, observa-se uma redução na proporção de dados não informados em todas as unidades da federação, com exceção de Alagoas, que teve um leve aumento, passando de 9,17% para 9,18%.

Em contrapartida, as unidades da federação que apresentaram os piores níveis de completude para esta base de dados foram:

- 27º) Pernambuco, com 29,56% de campos não informados;
- 26º) Pará, com 25,20% de campos não informados;
- 25º) Bahia, com 24,02% de campos não informados;
- 24º) São Paulo, com 23,72% de campos não informados;
- 23º) Piauí, com 23,59% de campos não informados.


A Bahia passou a integrar os cinco piores níveis de completude, ocupando a 25º posição. Em contrapartida, o Piauí, que antes ocupava a 25º posição, reduziu de 24,87% para 23,59% de campos não informados. O Amapá deixou de fazer parte dos cinco piores níveis de completude da base "Vítimas", reduzindo de 23,72% para 23,55%.

== Classificação da Tipologia dos Sinistros - Análise por Unidade da Federação

A análise da tipologia dos sinistros de trânsito considerou a forma como as colisões entre veículos são classificadas nos registros. Essa investigação se justifica pela alta proporção de sinistros categorizados de maneira genérica apenas como "colisão", sem a devida especificação do tipo, conforme recomendado pela norma técnica da Associação Brasileira de Normas Técnicas @abntNBR10697Pesquisa2020, que define padrões para a categorização desses eventos.

Na variável `tp_acidente`, onde são registradas as classificações dos sinistros, apenas o estado de Pernambuco apresentou zero registros de colisões, especificadas ou não, evidenciando uma possível inconsistência na base de dados. Diante disso, foi excluído da análise deste indicador. Nos demais estados, a distribuição dos dados segue o seguinte padrão: em quatro unidades da federação (GO, PA, RJ e SC), todas as colisões registradas permanecem sem especificação do tipo, enquanto MG, PR, RO e SE continuam apresentando 100% das colisões devidamente classificadas. No panorama nacional, a proporção de colisões não especificadas segue elevada com 36,10%, o que compromete a qualidade da informação para análises mais detalhadas.


\
#figure(
  image("plot/grafico_prop_colisao.png", width: 100%),
  caption: [
    Proporção de colisões não especificadas, na variável "tp_acidente", em "Acidentes"
  ]
) <fig-prop-colisao>

#fonte(
  [
    Os autores (2026), baseado em #cite(<ministeriodostransportesRegistroNacionalAcidentes2023a>)
  ]
)

#pagebreak()

= CONCLUSÃO

Os resultados desta atualização reafirmam padrões previamente observados na completude dos dados do RENAEST, ao mesmo tempo em que evidenciam avanços e desafios persistentes na qualidade das informações registradas. Embora tenha sido possível verificar uma redução na proporção de campos não informados em diversas variáveis e unidades da federação, ainda há inconsistências significativas que podem impactar a precisão das análises.

Entre as unidades federativas, o Acre apresentou o melhor desempenho em relação à análise anterior, ao reduzir seu índice de dados não informados de 14,02% para 12,18%, acompanhado de um incremento de 17,5 pontos percentuais no preenchimento das variáveis georreferenciais (latitude e longitude) e de um decréscimo de 14,22% para 13,31% no Coeficiente de Variação. Paralelamente, o Rio Grande do Sul se destacou pela manutenção do menor Coeficiente de Variação (4,35%), consolidando-se como a base de dados mais estável do país. Nesse contexto, o incremento expressivo no georreferenciamento dos sinistros assume um papel importante, pois a disponibilidade de coordenadas geográficas (latitude  e longitude) viabiliza a identificação de "pontos críticos", permitindo que as intervenções de fiscalização sejam direcionadas aos locais de maior risco.

Além disso, é importante destacar que o RENAEST ainda se encontra em fase de implementação, o que continua impossibilitando o conhecimento preciso do número real de sinistros no país. A ausência de uma padronização homogênea nos registros entre as diferentes unidades da federação, já apontada nas análises anteriores, compromete a comparabilidade dos dados e a confiabilidade das informações produzidas. Esse cenário reforça a necessidade de ampliar a articulação entre os órgãos responsáveis em todas as regiões do país, garantindo que o fornecimento de informações ao sistema nacional ocorra de maneira sistematizada, com regularidade temporal e cobertura geográfica abrangente.

Outro desafio evidente a partir da análise do nível de completude dos registros é a falta de padronização dos campos constantes nos boletins de ocorrência, de modo que grande parte dos dados “não informados” se deve à inexistência desse campo no modelo de boletim de ocorrência utilizado pelo órgão estadual. Neste sentido, a competência atribuída ao órgão máximo executivo de trânsito da União de “estabelecer modelo padrão de coleta de informações sobre as ocorrências de sinistros de trânsito e as estatísticas do trânsito”, disposta no Art. 19 do CTB, em seu inciso XI @brasilLeiNo5031997a, deve ser efetivamente implementada como uma estratégia para a adequada gestão das informações sobre sinistros de trânsito no Brasil e sua plena utilização na formulação e/ou aprimoramento de políticas públicas voltadas à segurança viária.

Pesquisas futuras tratarão de análises mais detalhadas acerca da terminologia utilizada nos registros disponibilizados pelo RENAEST, principalmente no que diz respeito ao tipo de sinistro, e de estimativas sobre o número total de sinistros registrados no Brasil considerando todas as fontes de informações.

#pagebreak()

#bibliography(
  "refs.bib",
  style: "associacao-brasileira-de-normas-tecnicas",
  title: "REFERÊNCIAS BIBLIOGRÁFICAS"
)

#pagebreak()


#heading(
  [APÊNDICE I: ESPECIFICAÇÃO DOS CAMPOS],
  outlined: true,
  numbering: none
)

*Campos do conjunto de dados “Acidentes”:*

- \*num_acidente: Número do sinistro;
- \*chv_localidade: Código de localidade;
- \*data_acidente: Data do sinistro;
- \*uf_acidente: Unidade federativa do sinistro;
- \*ano_acidente: Ano de ocorrência do sinistro;
- \*mes_acidente: Mês de ocorrência do sinistro;
- \*mes_ano_acidente: Mês e ano de ocorrência do sinistro;
- codigo_ibge: Código do IBGE;
- dia_semana: Dia da semana (segunda-feira, terça-feira etc.);
- fase_dia: Fase do dia (Manhã, tarde, noite ou madrugada);
- tp_acidente: Tipo de sinistro;
- cond_meteorologica: Condições meteorológicas;
- end_acidente: Endereço do sinistro;
- num_end_acidente: Número de endereço do sinistro;
- cep_acidente: CEP de ocorrência do sinistro;
- bairro_acidente: Bairro de ocorrência do sinistro;
- km_via_acidente: Km via do sinistro;
- latitude_acidente: Latitude do sinistro;
- longitude_acidente: Longitude do sinistro;
- hora_acidente: Hora de ocorrência do sinistro;
- tp_rodovia: Tipo de rodovia;
- cond_pista: Condição da pista;
- tp_cruzamento: Tipo de cruzamento;
- tp_pavimento: Tipo de pavimento;
- tp_curva: Tipo de curva;
- lim_velocidade: Limite de velocidade;
- tp_pista: Tipo de pista;
- ind_guardrail: Havia guardrail? (Sim/Não);
- ind_cantcentral: Havia canteiro central? (Sim/Não);
- ind_acostamento: Havia acostamento? (Sim/Não);
- qtde_acidente: Quantidade de sinistros;
- qtde_acid_com_obitos: Quantidade de sinistros com óbitos;
- \*qtde_envolvidos: Quantidade de envolvidos;
- \*qtde_feridosilesos: Quantidade de feridos ilesos;
- \*qtde_obitos: Quantidade de óbitos.

\*Campos também contido no conjunto de dados “Vítimas”.

*Campos exclusivos do conjunto de dados “Vítimas”:*

- faixa_idade: Faixa de idade;
- genero: Gênero;
- tp_envolvido: Tipo de envolvido;
- gravidade_lesao: Gravidade da lesão;
- equip_seguranca: Equipamento de Segurança
- ind_motorista: desconhecido (Sim/Não)
- susp_alcool: Suspeita de álcool (Sim/Não)

#pagebreak()

#heading(
  [APÊNDICE II: COEFICIENTE DE VARIAÇÃO EM CADA UNIDADE],
  outlined: true,
  numbering: none
)

#let cv_plots = (
  "plot/cv_acidentes_AC.png": "Acre",
  "plot/cv_acidentes_AL.png": "Alagoas",
  "plot/cv_acidentes_AM.png": "Amazonas",
  "plot/cv_acidentes_AP.png": "Amapá",
  "plot/cv_acidentes_BA.png": "Bahia",
  "plot/cv_acidentes_CE.png": "Ceará",
  "plot/cv_acidentes_DF.png": "Distrito Federal",
  "plot/cv_acidentes_ES.png": "Espírito Santo",
  "plot/cv_acidentes_GO.png": "Goiás",
  "plot/cv_acidentes_MA.png": "Maranhão",
  "plot/cv_acidentes_MG.png": "Minas Gerais",
  "plot/cv_acidentes_MS.png": "Mato Grosso do Sul",
  "plot/cv_acidentes_MT.png": "Mato Grosso",
  "plot/cv_acidentes_PA.png": "Pará",
  "plot/cv_acidentes_PB.png": "Paraíba",
  "plot/cv_acidentes_PE.png": "Pernambuco",
  "plot/cv_acidentes_PI.png": "Piauí",
  "plot/cv_acidentes_PR.png": "Paraná",
  "plot/cv_acidentes_RJ.png": "Rio de Janeiro",
  "plot/cv_acidentes_RN.png": "Rio Grande do Norte",
  "plot/cv_acidentes_RO.png": "Rondônia",
  "plot/cv_acidentes_RR.png": "Roraima",
  "plot/cv_acidentes_RS.png": "Rio Grande do Sul",
  "plot/cv_acidentes_SC.png": "Santa Catarina",
  "plot/cv_acidentes_SE.png": "Sergipe",
  "plot/cv_acidentes_SP.png": "São Paulo",
  "plot/cv_acidentes_TO.png": "Tocantins"
)

#for (path, uf) in cv_plots {
  figure(
    image(path, width: 100%),
    caption: [Número de sinistros registrados no #{uf}]
  )
}

#pagebreak()


#heading(
  [APÊNDICE III: DADOS NÃO INFORMADOS EM CADA UNIDADE DA FEDERAÇÃO],
  outlined: true,
  numbering: none
)

Todos os gráficos apresentados consideram o período entre 2018 e outubro de 2024.

#let pna_plots = (
  "plot/pna_acidentes_AC.png": "Acre",
  "plot/pna_acidentes_AL.png": "Alagoas",
  "plot/pna_acidentes_AM.png": "Amazonas",
  "plot/pna_acidentes_AP.png": "Amapá",
  "plot/pna_acidentes_BA.png": "Bahia",
  "plot/pna_acidentes_CE.png": "Ceará",
  "plot/pna_acidentes_DF.png": "Distrito Federal",
  "plot/pna_acidentes_ES.png": "Espírito Santo",
  "plot/pna_acidentes_GO.png": "Goiás",
  "plot/pna_acidentes_MA.png": "Maranhão",
  "plot/pna_acidentes_MG.png": "Minas Gerais",
  "plot/pna_acidentes_MS.png": "Mato Grosso do Sul",
  "plot/pna_acidentes_MT.png": "Mato Grosso",
  "plot/pna_acidentes_PA.png": "Pará",
  "plot/pna_acidentes_PB.png": "Paraíba",
  "plot/pna_acidentes_PE.png": "Pernambuco",
  "plot/pna_acidentes_PI.png": "Piauí",
  "plot/pna_acidentes_PR.png": "Paraná",
  "plot/pna_acidentes_RJ.png": "Rio de Janeiro",
  "plot/pna_acidentes_RN.png": "Rio Grande do Norte",
  "plot/pna_acidentes_RO.png": "Rondônia",
  "plot/pna_acidentes_RR.png": "Roraima",
  "plot/pna_acidentes_RS.png": "Rio Grande do Sul",
  "plot/pna_acidentes_SC.png": "Santa Catarina",
  "plot/pna_acidentes_SE.png": "Sergipe",
  "plot/pna_acidentes_SP.png": "São Paulo",
  "plot/pna_acidentes_TO.png": "Tocantins"
)

#for (path, uf) in pna_plots {
  figure(
    image(path, width: 100%),
    caption: [Percentual de campos comuns não informados, #{uf} -- Sinistros]
  )
}
