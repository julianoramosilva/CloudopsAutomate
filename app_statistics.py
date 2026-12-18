import streamlit as st
import pandas as pd
import numpy as np
from scipy import stats
import statsmodels.api as sm
import matplotlib.pyplot as plt
import seaborn as sns
import plotly.express as px
from scipy.stats import binom, norm

# Salve os arquivos.
# No terminal: pip install -r requirements.txt
# Execute: streamlit run app.py

st.set_page_config(page_title="Estatística Interativa - Aprenda Python", layout="wide")
st.title("📊 Estatística Interativa com Python")
st.markdown("**Projeto para aprender Estatística e Python ao mesmo tempo!** Cada aba resolve um tópico com cálculos, fórmulas e gráficos.")

# Sidebar para upload de dados ou geração
st.sidebar.header("Dados de Entrada")
data_option = st.sidebar.radio("Escolha a fonte de dados", ["Digitar dados manualmente", "Carregar CSV", "Gerar dados aleatórios"])

if data_option == "Digitar dados manualmente":
    dados_str = st.sidebar.text_area("Digite os valores separados por vírgula (ex: 10, 15, 20, 25)", "10,15,20,25,30,35,40")
    try:
        data = np.array([float(x.strip()) for x in dados_str.split(",")])
    except:
        data = np.array([10,15,20,25,30])
        st.sidebar.warning("Dados inválidos, usando exemplo padrão.")
elif data_option == "Carregar CSV":
    uploaded = st.sidebar.file_uploader("Carregue seu CSV", type=["csv"])
    if uploaded:
        df = pd.read_csv(uploaded)
        st.sidebar.success("Dados carregados!")
        coluna = st.sidebar.selectbox("Escolha a coluna numérica", df.select_dtypes(include=np.number).columns)
        data = df[coluna].dropna().values
    else:
        data = np.array([10,15,20,25,30])
else:  # Gerar aleatórios
    dist = st.sidebar.selectbox("Distribuição", ["Normal", "Uniforme"])
    n = st.sidebar.slider("Tamanho da amostra", 10, 500, 100)
    if dist == "Normal":
        data = np.random.normal(50, 10, n)
    else:
        data = np.random.uniform(0, 100, n)

st.sidebar.markdown("---")
st.sidebar.info("Use os dados acima em todas as abas ou insira valores específicos dentro de cada aba.")

tabs = st.tabs([
    "1. Variáveis Quantitativas/Qualitativas",
    "2. Distribuição de Frequências",
    "3. Medidas de Posição",
    "4. Medidas de Dispersão",
    "5. Correlação e Dispersão",
    "6. Histogramas e Boxplot",
    "7. Distribuições de Probabilidade",
    "8. Inferência Estatística",
    "9. Regressão Linear",
    "10. Séries Temporais"
])

# ==================== ABA 1 ====================
with tabs[0]:
    st.header("Variáveis Quantitativas e Qualitativas")
    st.latex(r"\text{Quantitativa: numérica (discreta ou contínua)} \quad \text{Qualitativa: categórica (nominal ou ordinal)}")
    st.write("Exemplo com seus dados:")
    st.write(pd.DataFrame({"Valor": data}).describe())
    # Exemplo qualitativo
    cat = pd.Series(np.random.choice(["Baixo", "Médio", "Alto"], size=len(data)))
    st.write("Exemplo de variável qualitativa:", cat.value_counts())

# ==================== ABA 2 ====================
with tabs[1]:
    st.header("Distribuição de Frequências")
    st.latex(r"f_i = \text{frequência absoluta} \quad f_{r_i} = \frac{f_i}{n} \quad F_i = \text{frequência acumulada}")
    df_freq = pd.DataFrame({"Valor": np.sort(data)})
    freq = df_freq.value_counts().reset_index()
    freq.columns = ["Valor", "Frequência Absoluta"]
    freq["Relativa"] = freq["Frequência Absoluta"] / len(data)
    freq["Acumulada"] = freq["Frequência Absoluta"].cumsum()
    st.dataframe(freq)

# ==================== ABA 3 ====================
with tabs[2]:
    st.header("Medidas de Posição")
    st.latex(r"\bar{x} = \frac{\sum x_i}{n} \quad \text{Mediana} \quad \text{Moda} \quad Q1, Q2, Q3")
    media = np.mean(data)
    mediana = np.median(data)
    moda = stats.mode(data, keepdims=True).mode[0]
    q1, q2, q3 = np.percentile(data, [25, 50, 75])
    st.write(f"**Média:** {media:.3f} | **Mediana:** {mediana:.3f} | **Moda:** {moda:.3f}")
    st.write(f"**Quartis:** Q1={q1:.3f}, Q2={q2:.3f}, Q3={q3:.3f}")

# ==================== ABA 4 ====================
with tabs[3]:
    st.header("Medidas de Dispersão")
    st.latex(r"\text{Amplitude} = \max - \min \quad s^2 = \frac{\sum (x_i - \bar{x})^2}{n-1} \quad CV = \frac{s}{\bar{x}} \times 100")
    amplitude = np.max(data) - np.min(data)
    var = np.var(data, ddof=1)
    dp = np.std(data, ddof=1)
    cv = (dp / np.mean(data)) * 100 if np.mean(data) != 0 else 0
    iqr = stats.iqr(data)
    st.write(f"**Amplitude:** {amplitude:.3f} | **Variância:** {var:.3f} | **Desvio Padrão:** {dp:.3f}")
    st.write(f"**Coef. de Variação:** {cv:.2f}% | **Amplitude Interquartil (IQR):** {iqr:.3f}")

# ==================== ABA 5 ====================
with tabs[4]:
    st.header("Correlação")
    st.latex(r"r = \frac{\sum (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum (x_i - \bar{x})^2 \sum (y_i - \bar{y})^2}")
    if len(data) > 10:
        y = data * 1.2 + np.random.normal(0, 5, len(data))  # exemplo correlacionado
        corr = np.corrcoef(data, y)[0,1]
        st.write(f"Correlação entre X e Y gerado: **{corr:.3f}**")
        fig = px.scatter(x=data, y=y, trendline="ols")
        st.plotly_chart(fig)

# ==================== ABA 6 ====================
with tabs[5]:
    st.header("Histogramas, Boxplot e Outliers")
    col1, col2 = st.columns(2)
    with col1:
        st.subheader("Histograma")
        fig, ax = plt.subplots()
        sns.histplot(data, kde=True, ax=ax)
        st.pyplot(fig)
    with col2:
        st.subheader("Boxplot")
        fig, ax = plt.subplots()
        sns.boxplot(data=data, ax=ax)
        st.pyplot(fig)
    # Outliers simples
    q1, q3 = np.percentile(data, [25,75])
    iqr = q3 - q1
    outliers = data[(data < q1 - 1.5*iqr) | (data > q3 + 1.5*iqr)]
    st.write(f"Outliers detectados: {len(outliers)} valores → {outliers}")

# ==================== ABA 7 ====================
with tabs[6]:
    st.header("Distribuições de Probabilidade")
    st.subheader("Binomial")
    n_bin = st.number_input("n (tentativas)", 1, 100, 10)
    p_bin = st.slider("p (probabilidade)", 0.0, 1.0, 0.5)
    k = st.number_input("k (sucessos)", 0, n_bin, 5)
    prob = binom.pmf(k, n_bin, p_bin)
    st.latex(r"P(X=k) = \binom{n}{k} p^k (1-p)^{n-k}")
    st.write(f"**Probabilidade Binomial P(X={k}) =** {prob:.4f}")

    st.subheader("Normal")
    mu = st.number_input("Média (μ)", value=0.0)
    sigma = st.number_input("Desvio Padrão (σ)", value=1.0, min_value=0.01)
    x_norm = st.number_input("Valor x", value=0.0)
    z = (x_norm - mu) / sigma
    prob_norm = norm.cdf(x_norm, mu, sigma)
    st.latex(r"Z = \frac{x - \mu}{\sigma}")
    st.write(f"Z-score: **{z:.3f}** | Probabilidade acumulada: **{prob_norm:.4f}**")

# ==================== ABA 8 ====================
with tabs[7]:
    st.header("Inferência Estatística")
    st.subheader("Intervalo de Confiança para a Média")
    conf = st.slider("Nível de Confiança (%)", 80, 99, 95) / 100
    mean = np.mean(data)
    se = stats.sem(data)
    h = se * stats.t.ppf((1 + conf)/2, len(data)-1)
    st.write(f"Intervalo de Confiança {conf*100}%: **[{mean-h:.3f}, {mean+h:.3f}]**")

    st.subheader("Teste de Hipóteses (Média)")
    mu0 = st.number_input("Hipótese H0: μ =", value=50.0)
    t_stat, p_val = stats.ttest_1samp(data, mu0)
    st.write(f"Estatística t: **{t_stat:.3f}** | p-valor: **{p_val:.4f}**")
    st.write("Rejeita H0?" if p_val < 0.05 else "Não rejeita H0")

# ==================== ABA 9 ====================
with tabs[8]:
    st.header("Análise de Regressão Linear")
    st.latex(r"y = \beta_0 + \beta_1 x + \epsilon")
    if len(data) > 10:
        x_reg = np.arange(len(data))
        y_reg = data
        X = sm.add_constant(x_reg)
        model = sm.OLS(y_reg, X).fit()
        st.write(model.summary())
        fig = px.scatter(x=x_reg, y=y_reg, trendline="ols")
        st.plotly_chart(fig)

# ==================== ABA 10 ====================
with tabs[9]:
    st.header("Séries Temporais - Médias Móveis")
    st.latex(r"\text{Média Móvel Simples: } MA_t = \frac{x_t + x_{t-1} + \dots + x_{t-k+1}}{k}")
    window = st.slider("Janela da Média Móvel", 2, 20, 5)
    if len(data) > window:
        serie = pd.Series(data)
        ma = serie.rolling(window=window).mean()
        df_ts = pd.DataFrame({"Original": serie, "Média Móvel": ma})
        st.line_chart(df_ts)
        st.write("Componentes estruturais básicas: Tendência, Sazonalidade, Ciclo e Ruído (aqui mostramos tendência via média móvel).")

st.success("App pronto! Rode com `streamlit run app.py` e explore cada aba.")