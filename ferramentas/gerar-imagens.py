"""Gera as versões menores das imagens, usadas no srcset do index.html.

Rode depois de trocar qualquer uma das imagens abaixo:
    python ferramentas/gerar-imagens.py
Precisa do Pillow (pip install Pillow).
"""
from pathlib import Path
from PIL import Image

ASSETS = Path(__file__).resolve().parent.parent / 'assets'

# arquivo de origem -> (nome base, larguras)
VERSOES = {
    'logo-hero.webp': ('logo-hero', [360, 540, 720]),
    'logo-marca.webp': ('logo-marca', [130, 192]),
    'logo.webp': ('logo', [400]),
    'carenagem.webp': ('carenagem', [360, 480, 600]),
    'frente-cg-2025.webp': ('frente-cg-2025', [360]),
    'paralama.webp': ('paralama', [360]),
    'aba-tanque.webp': ('aba-tanque', [360]),
    'bananinha.webp': ('bananinha', [360]),
}


def salvar(imagem, destino, qualidade=80):
    imagem.save(destino, 'WEBP', quality=qualidade, method=6)
    print(f'{destino.name}: {imagem.width}x{imagem.height}, {destino.stat().st_size // 1024} KB')


for origem, (base, larguras) in VERSOES.items():
    imagem = Image.open(ASSETS / origem)
    modo = 'RGBA' if 'A' in imagem.getbands() else 'RGB'
    imagem = imagem.convert(modo)
    for largura in larguras:
        altura = round(imagem.height * largura / imagem.width)
        if modo == 'RGBA':  # redimensiona com a transparência pré-multiplicada, sem borda escura
            menor = imagem.convert('RGBa').resize((largura, altura), Image.LANCZOS).convert('RGBA')
        else:
            menor = imagem.resize((largura, altura), Image.LANCZOS)
        salvar(menor, ASSETS / f'{base}-{largura}.webp')

salvar(Image.open(ASSETS / 'carenagem-cinza.jpg').convert('RGB'), ASSETS / 'carenagem-cinza.webp', 75)

# ícone da aba do navegador (o SVG da logo tinha 250 KB)
marca = Image.open(ASSETS / 'logo-marca.webp').convert('RGBA')
marca.thumbnail((96, 96), Image.LANCZOS)
icone = Image.new('RGBA', (96, 96))
icone.paste(marca, ((96 - marca.width) // 2, (96 - marca.height) // 2))
icone.save(ASSETS / 'favicon.png', optimize=True)
print(f'favicon.png: {(ASSETS / "favicon.png").stat().st_size // 1024} KB')
