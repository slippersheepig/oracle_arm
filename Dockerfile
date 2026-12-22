FROM python
ENV PYTHONUNBUFFERED=1
WORKDIR /oci
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY oracle_arm.py .
CMD ["python", "oracle_arm.py", "main.tf"]
