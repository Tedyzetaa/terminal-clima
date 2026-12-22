<p align="center">
  <img src="docs/imagens/icone.png" width="128" alt="Ícone do Terminal de Clima">
</p>

<h1 align="center">Terminal de Clima</h1>

<p align="center">
  <strong>Chuva, radar, nuvens e alertas de enchente perto de você.<br>
  Grátis, sem anúncios, sem cadastro.</strong>
</p>

<p align="center">
  <img src="docs/imagens/capa.png" alt="Terminal de Clima — chuva e alertas perto de você" width="100%">
</p>

---

## O que é

O **Terminal de Clima** é um aplicativo Android gratuito que mostra, em
linguagem simples:

- se vai chover na sua cidade nos próximos dias — e quanto;
- onde a chuva está agora e de onde ela vem;
- quais avisos oficiais valem para a sua região;
- quais pontes, vaus e rios perto de você têm risco estimado de alagamento.

Ele usa o **GPS do celular** para mostrar a sua cidade automaticamente.
Sem permissão de localização, continua funcionando com uma cidade padrão
(Ivinhema/MS).

## Por que gratuito

O app nasceu em **Ivinhema, Mato Grosso do Sul**, numa época em que as
chuvas alagaram estradas, encobriram pontes e isolaram trechos inteiros da
região — MS-141, BR-376 e várias estradas vicinais ficaram interditadas ou
com meia pista.

Quem vive onde a chuva muda a rotina — estrada alagada, ponte encoberta,
rio subindo — não deveria pagar para saber se consegue voltar para casa.
Por isso o Terminal de Clima é **gratuito, sem anúncios e sem compras**,
e o código é aberto para qualquer pessoa conferir, usar e melhorar.

## Baixar e instalar (Android)

1. Baixe o arquivo **[`terminal-clima.apk`](terminal-clima.apk)** deste
   repositório (ou na aba **Releases**).
2. Toque no arquivo baixado. **O Android vai mostrar um aviso de que o
   app não é confiável / de fonte desconhecida, e o Play Protect pode
   dizer que não reconhece o desenvolvedor.** Isso acontece com todo
   APK instalado fora da Play Store — não quer dizer que o app seja
   vírus. Toque em **"Mais detalhes" → "Instalar mesmo assim"** e
   permita a instalação. O código deste repositório é aberto: qualquer
   pessoa pode conferir o que o app faz antes de instalar.
3. Abra o app e permita **notificações** e **localização** quando ele pedir.
4. Na aba **Monitor**, ligue a chave para receber avisos mesmo com o app
   fechado. Para o monitor não ser morto pela economia de bateria, tire o
   app da otimização de bateria nas configurações do Android.

Requer **Android 8.0 ou mais novo**. O APK tem cerca de 53 KB — leve até
para celular simples e internet fraca.

> Atualizações: baixe o APK novo e instale por cima; seus dados e
> configurações são mantidos.

## Telas

| Radar, vento e alertas | Nuvens das últimas 48 h |
|---|---|
| <img src="docs/imagens/radar-vento-alertas.png" width="320" alt="Mapa com radar, setas de vento e marcadores de alerta"> | <img src="docs/imagens/nuvens-48h.png" width="320" alt="Mapa de nuvens por satélite das últimas 48 horas"> |

| Cenários de chuva | Alertas |
|---|---|
| <img src="docs/imagens/cenarios.png" width="320" alt="Cenários de chuva dos próximos 7 dias"> | <img src="docs/imagens/alertas.png" width="320" alt="Aba de alertas de enchente e estradas"> |

## Recursos

### 🌦️ Aba Chuva — cenários dos próximos 7 dias
- Resumo direto no topo, em linguagem simples
  (ex.: *"Seco até sexta. Chuva provável sábado, moderada, alagamento improvável."*).
- Por dia: chance de chover, quantidade esperada em mm, nível
  (seco / fraca / moderada / forte) e barra animada.
- Toque num dia para ver os detalhes: os 6 modelos de previsão, CAPE,
  umidade, ponto de orvalho, rajadas e nuvens.
- A simulação junta **6 modelos** (GFS/NOAA, ECMWF, ICON, GEM, JMA e
  Météo-France) e roda **3.000 cenários de Monte Carlo** sobre a
  divergência entre eles. É simulação estatística, não previsão oficial —
  e o app deixa isso claro na tela.

### 🗺️ Aba Radar — mapa animado
- **Radar ~2 h**: chuva das últimas ~2 horas (RainViewer), com previsão
  curta quando disponível.
- **Nuvens 48 h**: satélite **GOES-East** da NASA, 1 quadro por hora das
  últimas 48 horas, para ver a direção de onde as nuvens vêm.
- **Setas de vento** sobre o mapa, apontando para onde o vento sopra,
  com cor por velocidade (km/h) e legenda.
- **Marcadores de alerta** agrupados no zoom baixo (toque no grupo para
  aproximar e separar).
- Animação com transição suave, linha do tempo, velocidade 0,5×/1×/2×,
  arrastar com inércia, pinça e toque duplo para zoom.
- **Modo AO VIVO**: radar, vento, alertas e sua posição atualizando
  sozinhos a cada 1, 2, 5 ou 10 minutos, com indicador pulsante e hora
  da última atualização. Pausa sozinho fora da aba do mapa para
  economizar bateria.

### ⚠️ Aba Alertas — enchentes e estradas
- **Avisos oficiais** ativos perto do seu GPS:
  - **INMET** — você dentro da área do aviso ou até 30 km dela;
  - **Cemaden** — município em alerta até 60 km.
- **Trechos interditados (v1.8)**: os **39 pontos** de interdição ou
  restrição em rodovias de MS do boletim **BPMRv/Agesul de 21/12/2026,
  às 7h**, com situação, desvio e fonte de cada ponto — incluindo os
  quatro da **MS-141** (km 53, 100, 125 Ponte Preta e 139,2). É um
  retrato daquele horário, **não é tempo real**: confirme antes de
  viajar pelo **198** ou **191**.
- **Risco estimado** de alagamento em **pontes, vaus e rios** perto de
  você (OpenStreetMap), pontuado por chuva prevista em 72 h, solo
  molhado, vazão do rio subindo e trecho baixo.
- Telefones e links oficiais na tela: PRF **191**, Polícia Militar
  Rodoviária **198**, Defesa Civil **199**, Bombeiros **193**.

### 🔔 Aba Monitor — avisos mesmo com o app fechado
- Verifica o risco a cada ~30 minutos em segundo plano (sobrevive a
  reiniciar o celular).
- Notifica com vibração **só quando o nível de risco sobe** ou surge
  **aviso oficial novo** perto da sua última localização — sem spam.
- Em segundo plano usa a última localização salva, sem GPS contínuo,
  para não gastar bateria.

### 📍 Localização
- Botão **"Usar minha localização"** atualiza a cidade a qualquer momento.
- Sem permissão ou sem sinal, usa a última localização salva ou a
  cidade padrão. Nada quebra.

### 📱 Interface responsiva
Funciona em qualquer aparelho: telas pequenas e grandes, retrato e
paisagem, fonte grande do sistema — sem corte lateral e sem controles
sobrepostos.

## Fontes de dados (abertas, sem chave e sem custo)

| Dado | Fonte |
|---|---|
| Previsão e modelos (GFS, ECMWF, ICON, GEM, JMA, Météo-France) | [Open-Meteo](https://open-meteo.com) |
| Radar de chuva | [RainViewer](https://www.rainviewer.com) |
| Nuvens por satélite (GOES-East GeoColor) | [NASA GIBS](https://nasa-gibs.github.io/gibs-api-docs/) |
| Avisos meteorológicos oficiais | [INMET](https://portal.inmet.gov.br) |
| Alertas de risco geológico/hidrológico | [Cemaden](https://www.gov.br/cemaden) |
| Mapa base, pontes, vaus e rios | [OpenStreetMap](https://www.openstreetmap.org) |
| Vazão de rios (GloFAS) | [Open-Meteo Flood](https://open-meteo.com/en/docs/flood-api) |
| Nome da cidade a partir das coordenadas | BigDataCloud / Nominatim |

Precisa de internet para atualizar os dados.

## Privacidade

- **Sem cadastro**: o app não pede nome, e-mail, telefone ou documentos.
- **Sem anúncios** e sem rastreamento entre aplicativos.
- A **localização fica no seu aparelho**. As coordenadas só são enviadas
  às fontes abertas listadas acima, para buscar a previsão e o nome da
  cidade da sua região.
- Não há servidor próprio recebendo os seus dados.
- Para apagar tudo: limpe os dados do app ou desinstale.

Política completa: [`docs/privacidade.html`](docs/privacidade.html).

## ⚠️ Aviso importante

- Os cenários de chuva são uma **simulação estatística** a partir dos
  modelos de previsão — **não são previsão oficial**.
- O risco de pontes e rios é uma **estimativa**: não confirma interdição.
  Da mesma forma, **ausência de marcador não garante estrada livre** —
  PRF e DNIT não publicam uma API aberta estável de interdições em tempo
  real.
- Este app **não substitui a Defesa Civil** nem os órgãos oficiais.
  Em emergência, ligue **Defesa Civil 199** ou **Bombeiros 193** e siga
  as orientações oficiais da sua cidade.
- Nunca atravesse trecho alagado, mesmo que pareça raso.

## Como o app é feito

App Android nativo leve (**Java + WebView, sem bibliotecas externas**):

- a interface é HTML/CSS/JS empacotada em
  [`app/src/main/assets/`](app/src/main/assets);
- o monitor em segundo plano é código Android nativo
  ([`Monitor.java`](app/src/main/java/br/teddy/clima/Monitor.java),
  AlarmManager + notificação);
- a consulta ao Cemaden passa por uma ponte nativa, porque a fonte não
  libera CORS para o WebView.

A pasta [`pwa/`](pwa) tem a mesma interface como **PWA**: hospede os
arquivos e abra no navegador do celular para instalar na tela inicial
(sem o monitor em segundo plano, que só o APK faz).

### Compilar

Requer JDK 17 e Android SDK:

```sh
ANDROID_SDK=/caminho/do/sdk JAVA_HOME=/caminho/do/jdk sh build-apk.sh
```

O script gera `terminal-clima.apk` assinado com uma chave de
desenvolvimento local (criada na primeira compilação, fora do
repositório). Para publicar na Play Store, gere uma chave própria e
guarde bem.

## Contribuir

Achou um erro, tem uma fonte de dados melhor ou quer adaptar para a sua
região? Abra uma **Issue** ou envie um **Pull Request**. Relatos de
estrada/ponte alagada com foto e localização ajudam a conferir os
marcadores de risco.

## Licença

[MIT](LICENSE) — use, copie, modifique e distribua livremente, mantendo
o aviso de copyright.

---

Feito em Ivinhema/MS, para quem precisa saber se a estrada vai estar
passável amanhã. Se ajudou você, compartilhe com quem mora perto de rio.
