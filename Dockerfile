FROM rocm/pytorch:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN pip3 install --upgrade pip && \
    pip3 install jupyterlab pandas matplotlib seaborn scikit-learn ipywidgets

WORKDIR /workspace

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token='root'"]
