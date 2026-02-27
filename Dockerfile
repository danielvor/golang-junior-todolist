# Etapa de compilação
FROM golang:1.20-alpine AS builder

WORKDIR /app

# Copiar arquivos de dependência
COPY go.mod ./
# COPY go.sum ./ # Descomente se você gerar o go.sum futuramente

# Baixar dependências
RUN go mod download

# Copiar o restante do código
COPY . .

# Compilar o aplicativo estaticamente
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o taskapp .

# Etapa de execução usando uma imagem leve
FROM alpine:latest  

RUN apk --no-cache add ca-certificates

WORKDIR /root/

# Copiar o binário compilado da etapa anterior
COPY --from=builder /app/taskapp .

# Copiar a pasta static para que o servidor possa achar os arquivos do front
COPY --from=builder /app/static ./static

# O Cloud Run requer que o app escute na porta definida pela variável de ambiente PORT. 
# Nós vamos passar 8080.
EXPOSE 8080

# Rodar o binário
CMD ["./taskapp"]
