FROM python:3.12-slim
RUN pip install --no-cache-dir "jupyterlab>=4.4,<5" "mysql-connector-python>=9,<10"
RUN useradd --create-home --uid 1000 participant
USER participant
WORKDIR /atelier/notebooks
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--IdentityProvider.token=", "--ServerApp.root_dir=/atelier/notebooks"]
