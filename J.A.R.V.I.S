import os
import openai
import speech_recognition as sr
import pyttsx3

# Configurar sua chave da OpenAI
client = openai.OpenAI(api_key="")

def falar(texto):
    engine = pyttsx3.init()
    engine.say(texto)
    engine.runAndWait()

def ouvir_comando():
    reconhecedor = sr.Recognizer()
    with sr.Microphone() as source:
        print("Ouvindo...")
        falar("Pode falar.")
        audio = reconhecedor.listen(source)
        try:
            texto = reconhecedor.recognize_google(audio, language='pt-BR')
            print(f"Você disse: {texto}")
            return texto
        except Exception as e:
            print(f"Erro ao reconhecer voz: {e}")
            falar("Desculpe, não entendi o que você disse.")
            return None

def conversar_com_chatgpt(pergunta):
    try:
        resposta = client.chat.completions.create(
            model="gpt-3.5-turbo",  # ou "gpt-4" se você tiver acesso
            messages=[
                {"role": "system", "content": "Você é um assistente de voz inteligente."},
                {"role": "user", "content": pergunta}
            ],
            temperature=0.7,
            max_tokens=150,
        )
        mensagem = resposta.choices[0].message.content
        return mensagem
    except Exception as e:
        print(f"Erro na API do OpenAI: {e}")
        return "Desculpe, não consegui acessar a inteligência artificial agora."

def main():
    while True:
        comando = ouvir_comando()
        if comando:
            if "sair" in comando.lower() or "tchau" in comando.lower():
                falar("Até mais! Encerrando o assistente.")
                break
            resposta = conversar_com_chatgpt(comando)
            print("ChatGPT:", resposta)
            falar(resposta)

if __name__ == "__main__":
    main()
