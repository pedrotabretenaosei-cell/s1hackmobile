import difflib
import os
import re
import shutil
import sys
from pathlib import Path
from PIL import Image

RAIZ = Path(".")                  # onde estao os arquivos do jogo
SAIDA = Path("sprites_organizados")
FASE_PAL = "green hill"           # paleta de fase usada nas linhas 1-3
IGNORAR_ARTE = re.compile(r"(1st|2nd|8x8)", re.I)
PER_ROW = 16
LOG = []


def log(msg):
    print(msg)
    LOG.append(msg)


# ------------------------------------------------------------ utilidades
def ler(p):
    return Path(p).read_text(errors="ignore")


def achar(pasta, nome):
    arqs = sorted(p for p in (RAIZ / pasta).rglob("*") if p.is_file())
    for p in arqs:
        if p.stem.lower() == nome.lower():
            return p
    print(f"Nao achei '{nome}' em {pasta}. Arquivos la:")
    for p in arqs[:80]:
        print("  ", p)
    sys.exit(1)


def num(s):
    s = s.strip()
    neg = s.startswith("-")
    if neg:
        s = s[1:].strip()
    if s.startswith("$"):
        v = int(s[1:], 16)
    elif s.startswith("%"):
        v = int(s[1:], 2)
    else:
        v = int(s)
    return -v if neg else v


TILE_PADRAO = {"Tile_Pal1": 0, "Tile_Pal2": 0x2000, "Tile_Pal3": 0x4000,
               "Tile_Pal4": 0x6000, "Tile_Prio": 0x8000,
               "Tile_FlipX": 0x800, "Tile_FlipY": 0x1000}


def faltando(expr, consts):
    return sorted({n for n in re.findall(r"(?:ArtTile|Tile)_\w+", expr) if n not in consts})


def avaliar(expr, consts):
    try:
        e = expr.strip()
        m = re.fullmatch(r"make_art_tile\(\s*(.+?)\s*,\s*(\d)\s*,\s*(\d)\s*\)", e, re.I)
        if m:
            t = avaliar(m.group(1), consts)
            return (t & 0x7FF) | (int(m.group(2)) << 13) | (int(m.group(3)) << 15)

        def troca(mm):
            return str(consts[mm.group(0)])

        e = re.sub(r"(?:ArtTile|Tile)_\w+", troca, e)
        e = re.sub(r"\$([0-9a-fA-F]+)", r"0x\1", e)
        if not re.fullmatch(r"[0-9a-fA-FxX+\-*/()<>|&~^\s]+", e):
            return None
        return int(eval(e, {"__builtins__": {}}, {}))
    except Exception:
        return None


# ------------------------------------------------------------ paletas
def ler_pal(d):
    cols = []
    for i in range(16):
        w = int.from_bytes(d[i * 2:i * 2 + 2], "big")
        cols.append((((w >> 1) & 7) * 255 // 7,
                     ((w >> 5) & 7) * 255 // 7,
                     ((w >> 9) & 7) * 255 // 7))
    return cols


def escrever_pal(d, cols):
    for i, (r, g, b) in enumerate(cols):
        r, g, b = (round(c * 7 / 255) for c in (r, g, b))
        d[i * 2:i * 2 + 2] = ((b << 9) | (g << 5) | (r << 1)).to_bytes(2, "big")


def paletas():
    sonic = ler_pal(achar("palette", "Sonic").read_bytes())
    pals = {0: sonic, 1: sonic, 2: sonic, 3: sonic}
    zona = None
    for p in sorted((RAIZ / "palette").rglob("*")):
        if p.is_file() and FASE_PAL in p.stem.lower():
            zona = p
            break
    if zona:
        d = zona.read_bytes()
        off = 0 if len(d) <= 96 else 32
        for L in (1, 2, 3):
            pals[L] = ler_pal(d[off + (L - 1) * 32: off + L * 32])
    else:
        log("aviso: paleta de fase nao encontrada, usando a do Sonic nas linhas 1-3")
    return pals


# ------------------------------------------------------------ Nemesis
def nem_dec(data):
    hdr = int.from_bytes(data[:2], "big")
    xor = bool(hdr & 0x8000)
    tiles = hdr & 0x7FFF
    pos = 2
    tabela = {}
    nib = 0
    while True:
        b = data[pos]
        pos += 1
        if b == 0xFF:
            break
        if b & 0x80:
            nib = b & 0x0F
            continue
        run = ((b >> 4) & 7) + 1
        ln = b & 0x0F
        cod = data[pos]
        pos += 1
        tabela[(ln, cod)] = (nib, run)

    corpo = data[pos:]
    total_bits = len(corpo) * 8
    bp = 0

    def bit():
        nonlocal bp
        if bp >= total_bits:
            raise ValueError("fim inesperado")
        v = (corpo[bp >> 3] >> (7 - (bp & 7))) & 1
        bp += 1
        return v

    total = tiles * 64
    saida = []
    while len(saida) < total:
        cod = 0
        ln = 0
        while True:
            cod = (cod << 1) | bit()
            ln += 1
            if ln == 6 and cod == 0x3F:
                r = 0
                for _ in range(3):
                    r = (r << 1) | bit()
                n = 0
                for _ in range(4):
                    n = (n << 1) | bit()
                saida.extend([n] * (r + 1))
                break
            if (ln, cod) in tabela:
                n, r = tabela[(ln, cod)]
                saida.extend([n] * r)
                break
            if ln > 12:
                raise ValueError("codigo invalido")
    saida = saida[:total]
    raw = bytearray()
    prev = 0
    for i in range(0, total, 8):
        v = 0
        for n in saida[i:i + 8]:
            v = (v << 4) | n
        if xor:
            v ^= prev
            prev = v
        raw += v.to_bytes(4, "big")
    return bytes(raw)


def nem_enc(raw):
    # Compressao simples: so usa o modo "inline" (valido para o jogo).
    nibs = []
    for b in raw:
        nibs.append(b >> 4)
        nibs.append(b & 15)
    acc = 0
    cnt = 0
    i = 0
    while i < len(nibs):
        n = nibs[i]
        r = 1
        while r < 8 and i + r < len(nibs) and nibs[i + r] == n:
            r += 1
        acc = (acc << 13) | (0x3F << 7) | ((r - 1) << 4) | n
        cnt += 13
        i += r
    pad = (-cnt) % 8
    acc <<= pad
    cnt += pad
    corpo = acc.to_bytes(cnt // 8, "big")
    return (len(raw) // 32).to_bytes(2, "big") + b"\xff" + corpo


# ------------------------------------------------------------ arte
_ARTES = {}


class Arte:
    def __init__(self, caminho):
        self.caminho = Path(caminho)
        raw = self.caminho.read_bytes()
        self.nem = self.caminho.suffix.lower() == ".nem"
        self.orig = nem_dec(raw) if self.nem else raw
        self.d = bytearray(self.orig)
        self.n = len(self.orig) // 32

    def px(self, t, x, y):
        if t is None or not 0 <= t < self.n:
            return 0
        b = self.orig[t * 32 + y * 4 + (x >> 1)]
        return b >> 4 if x % 2 == 0 else b & 15

    def set(self, t, x, y, v):
        i = t * 32 + y * 4 + (x >> 1)
        b = self.d[i]
        self.d[i] = ((v << 4) | (b & 15)) if x % 2 == 0 else ((b & 0xF0) | v)

    def salvar(self):
        if bytes(self.d) == self.orig:
            return False
        out = nem_enc(bytes(self.d)) if self.nem else bytes(self.d)
        self.caminho.write_bytes(out)
        return True


def abrir_arte(caminho):
    k = str(caminho)
    if k not in _ARTES:
        _ARTES[k] = Arte(caminho)
    return _ARTES[k]


class Fonte:
    def __init__(self, arte, base=0, local=None, linha=0):
        self.arte, self.base, self.local, self.linha = arte, base, local, linha

    def tile(self, k):
        if self.local is not None:
            return self.local[k] if 0 <= k < len(self.local) else None
        t = k + self.base
        return t if 0 <= t < self.arte.n else None


# ------------------------------------------------------------ leitura dos .asm
def ler_asm(caminho):
    quadros, ordem, tabela = {}, [], []
    atual = None
    for bruta in ler(caminho).splitlines():
        linha = bruta.split(";")[0].rstrip()
        if not linha.strip():
            continue
        resto = linha.strip()
        if not linha[0].isspace():
            m = re.match(r"^([A-Za-z_][\w.]*):?(?:\s+(.*))?$", linha)
            if m:
                atual = m.group(1)
                resto = (m.group(2) or "").strip()
        if not resto:
            continue
        partes = resto.split(None, 1)
        ins = partes[0].lower()
        args = [a.strip() for a in partes[1].split(",")] if len(partes) > 1 else []
        if ins.startswith("ptr") or "tableentry" in ins:
            if args:
                tabela.append(args[0])
        elif ins in ("spriteheader", "dplcheader"):
            if atual not in quadros:
                quadros[atual] = []
                ordem.append(atual)
        elif ins in ("spritepiece", "dplcentry"):
            if atual not in quadros:
                quadros[atual] = []
                ordem.append(atual)
            quadros[atual].append(args)
    return quadros, ordem, tabela


def pecas_mapa(lista):
    pecas = []
    for a in lista:
        try:
            x, y, w, h, t, xf, yf, pl = (num(v) for v in a[:8])
        except Exception:
            continue
        pecas.append((x, y, w, h, t, bool(xf), bool(yf), pl))
    return pecas


def entradas_dplc(lista):
    es = []
    for a in lista:
        try:
            es.append((num(a[0]), num(a[1])))
        except Exception:
            pass
    return es


def ler_quadros(caminho):
    q, od, tab = ler_asm(caminho)
    ordem = [x for x in tab if x in q] or od
    return q, ordem


# ------------------------------------------------------------ organizacao
ZONAS = [("SLZ", "Star_Light"), ("SYZ", "Spring_Yard"), ("SBZ", "Scrap_Brain"),
         ("GHZ", "Green_Hill"), ("LZ", "Labyrinth"), ("MZ", "Marble"), ("FZ", "Final")]
CATEGORIAS = [
    ("personagens", r"sonic|tails|ending|esn|continue|title"),
    ("animais", r"animal|flicky|rabbit|chicken|penguin|seal|pig|squirrel|bird|worm"),
    ("chefes", r"boss|eggman|robotnik|prison|capsule|egg"),
    ("inimigos", r"buzz|crab|chopper|jaws|burro|moto|newt|yadrin|bat|ball ?hog|hog|"
                 r"orbinaut|orbi|caterkiller|bomb|basaran|enemy|splats"),
    ("itens", r"ring|monitor|spring|spike|shield|invinc|point|signpost|lamp|star|"
              r"bumper"),
    ("efeitos", r"fire|flash|splash|vanish|explo|geyser|bubble|lava|warp|smoke"),
    ("estagio_especial", r"(^|[ _])ss|special|chaos|glass"),
]


def zona_de(labels):
    achadas = set()
    for lb in labels:
        for sigla, nome in ZONAS:
            if re.search(r"(?<![A-Za-z])" + sigla + r"(?![A-Za-z])", lb.replace("_", " ")):
                achadas.add(nome)
                break
    if len(achadas) == 1:
        return achadas.pop()
    return "varias_fases" if achadas else "comum"


def categoria_de(nome):
    n = nome.replace("_", " ").lower()
    for cat, rx in CATEGORIAS:
        if re.search(rx, n):
            return cat
    return "cenario_e_objetos"


def grupos_de(rots):
    rots = [str(r) for r in rots]
    if len(rots) < 2:
        return {r: "geral" for r in rots}
    pre = os.path.commonprefix(rots)
    pre = pre[:pre.rfind("_") + 1] if "_" in pre else ""
    saida = {}
    for r in rots:
        g = re.sub(r"[\d_]+$", "", r[len(pre):]) or "geral"
        saida[r] = re.sub(r"[^\w.-]", "_", g)
    return saida


# ------------------------------------------------------------ catalogo
def objeto_sonic():
    arte = abrir_arte(achar("artunc", "Sonic"))
    mapa = achar("_maps", "Sonic")
    dplc = achar("_maps", "Sonic - Dynamic Gfx Script")
    q, ordem = ler_quadros(mapa)
    q2, ordem2 = ler_quadros(dplc)
    if not ordem or not ordem2:
        print("Nao reconheci o formato do mapa/DPLC do Sonic.")
        for p in (mapa, dplc):
            print(p)
            for l in ler(p).splitlines()[:30]:
                print("  ", l)
        sys.exit(1)
    todas = [entradas_dplc(q2[x]) for x in ordem2]
    troca = False
    if any(c > 16 for es in todas for c, s in es):
        todas = [[(s, c) for c, s in es] for es in todas]
        troca = True
    frames = []
    for i, rot in enumerate(ordem):
        es = todas[i] if i < len(todas) else []
        local = [s + k for c, s in es for k in range(c)]
        frames.append((rot, pecas_mapa(q[rot]), Fonte(arte, 0, local, 0)))
    return {"nome": "sonic", "pasta": SAIDA / "sonic", "frames": frames,
            "grupos": grupos_de([f[0] for f in frames]), "arte": None,
            "dplc": {"caminho": dplc, "troca": troca,
                     "rotulos": [ordem2[i] if i < len(ordem2) else None
                                 for i in range(len(ordem))]}}


def norm(s):
    return re.sub(r"[^a-z0-9]", "", s.lower())


def subseq(a, b):
    it = iter(b)
    return all(c in it for c in a)


def linha_de_nomes(ex):
    m = re.search(r"Tile_Pal(\d)", ex or "")
    return (int(m.group(1)) - 1) & 3 if m else 0


def palpite_arte(nome_mapa, necessario, validas):
    chave = norm(re.sub(r"^Map_", "", nome_mapa))
    if len(chave) < 3:
        return None
    pontos = []
    for lab, caminho in validas.items():
        sc = 0
        for k in (norm(re.sub(r"^(Nem_|Art_|Unc_)", "", lab)), norm(Path(caminho).stem)):
            if not k:
                continue
            r = difflib.SequenceMatcher(None, chave, k).ratio()
            if len(k) >= 3 and (chave in k or k in chave):
                r = max(r, 0.8)
            elif subseq(chave, k):
                r = max(r, 0.65)
            sc = max(sc, r)
        pontos.append((sc, lab))
    pontos.sort(reverse=True)
    for sc, lab in pontos[:8]:
        if sc < 0.6:
            break
        try:
            a = abrir_arte(RAIZ / validas[lab])
        except Exception:
            continue
        if a.n >= necessario:
            return lab, sc
    return None


def descobrir_objetos(pals):
    sa = RAIZ / "sonic.asm"
    txt = ler(sa) if sa.exists() else ""
    mapas = {m.group(1): m.group(2) for m in
             re.finditer(r'^\s*(Map_\w+)\s*:?\s*include\s+"([^"]+)"', txt, re.M | re.I)}
    artes = {m.group(1): m.group(2) for m in
             re.finditer(r'^\s*(\w+)\s*:?\s*binclude\s+"([^"]+)"', txt, re.M | re.I)}
    # mapas que existem na pasta _maps mas nao foram achados no sonic.asm
    ref = {c.replace("\\", "/").lower() for c in mapas.values()}
    for p in sorted((RAIZ / "_maps").rglob("*.asm")):
        rel = p.relative_to(RAIZ).as_posix()
        if rel.lower() in ref or p.stem.lower() == "sonic":
            continue
        if re.search(r"dynamic|dplc|gfx script", p.stem, re.I):
            continue
        mapas["Map_" + re.sub(r"\W", "", p.stem)] = rel

    consts = dict(TILE_PADRAO)
    pend = []
    arqs_const = sorted(RAIZ.glob("*.asm")) + sorted((RAIZ / "_inc").rglob("*.asm"))
    for p in arqs_const:
        for m in re.finditer(r"^\s*((?:ArtTile|Tile)_\w+)\s*:?\s*(?:=|equ)\s*([^;\r\n]+)",
                             ler(p), re.M):
            pend.append((m.group(1), m.group(2)))
    for _ in range(12):
        mudou = False
        for item in list(pend):
            v = avaliar(item[1], consts)
            if v is not None:
                consts[item[0]] = v
                pend.remove(item)
                mudou = True
        if not mudou:
            break
    for nome, ex in pend[:10]:
        log(f"aviso: constante nao resolvida: {nome} = {ex.strip()}")

    plc, plc_ign, por_nome, zonas = [], [], {}, {}
    for p in sorted((RAIZ / "_inc").rglob("*.asm")):
        atual_plc = ""
        for linha in ler(p).splitlines():
            l = linha.split(";")[0]
            mm = re.match(r"^([A-Za-z_]\w*)\s*:", l)
            if mm:
                atual_plc = mm.group(1)
            m = re.search(r"(Nem_\w+)\s*,\s*([^\s,]+)", l)
            if m:
                nome, ex = m.group(1), m.group(2)
            else:
                m = re.search(r"([^\s,]+)\s*,\s*(Nem_\w+)", l)
                if not m:
                    continue
                nome, ex = m.group(2), m.group(1)
            if nome not in artes:
                continue
            for at in re.findall(r"ArtTile_\w+", ex):
                lst = por_nome.setdefault(at, [])
                if nome not in lst:
                    lst.append(nome)
            zonas.setdefault(nome, set()).add(atual_plc)
            v = avaliar(ex, consts)
            if v is None:
                continue
            item = (v // 32 if v >= 0x800 else v, nome)
            (plc_ign if IGNORAR_ARTE.search(nome) else plc).append(item)

    gfx_de = {}
    fontes = [sa] if sa.exists() else []
    fontes += sorted((RAIZ / "_incObj").rglob("*.asm"))
    for p in fontes:
        t = ler(p)
        gfx = [(m.start(), m.group(1)) for m in
               re.finditer(r"move\.w\s+#(.+?)\s*,\s*obGfx\(a\d\)", t, re.I)]
        for m in re.finditer(r"move\.l\s+#(Map_\w+)\s*,\s*obMap\(a\d\)", t, re.I):
            nome = m.group(1)
            if nome in gfx_de or nome == "Map_Sonic":
                continue
            prox = [e for pos, e in gfx if pos > m.start()]
            gfx_de[nome] = (prox or [e for _, e in gfx] or [None])[0]

    validas = {k: v for k, v in artes.items()
               if Path(v).parts and Path(v).parts[0] in ("artnem", "artunc")
               and Path(v).suffix.lower() in (".nem", ".unc", ".bin")}
    log(f"diagnostico: {len(mapas)} mapas, {len(artes)} artes, {len(consts)} constantes, "
        f"{len(plc) + len(plc_ign)} entradas de PLC, {len(por_nome)} nomes ArtTile ligados")

    def achar_numerico(tile):
        for lista in (plc, plc_ign):
            for t0, an in lista:
                if t0 == tile:
                    return an, 0
            for t0, an in lista:
                if t0 < tile:
                    try:
                        a = abrir_arte(RAIZ / artes[an])
                    except Exception:
                        continue
                    if tile < t0 + a.n:
                        return an, tile - t0
        return None

    objetos, sem = [], []
    for nome, caminho in sorted(mapas.items()):
        if nome == "Map_Sonic":
            continue
        mp = RAIZ / caminho
        if not mp.exists():
            sem.append(f"{nome}: arquivo {caminho} nao existe")
            continue
        q, ordem = ler_quadros(mp)
        if not ordem:
            sem.append(f"{nome}: formato do mapa nao reconhecido ({caminho})")
            continue
        ex = gfx_de.get(nome)
        v = avaliar(ex, consts) if ex else None
        linha = ((v >> 13) & 3) if v is not None else linha_de_nomes(ex)
        cands, metodo = [], ""
        for at in re.findall(r"ArtTile_\w+", ex or ""):
            if at in por_nome:
                cands = [(an, 0) for an in por_nome[at]]
                metodo = "nome"
                break
        if not cands and v is not None:
            r = achar_numerico(v & 0x7FF)
            if r:
                cands, metodo = [r], "tile"
        if not cands:
            pecas_todas = [pc for rot in ordem for pc in pecas_mapa(q[rot])]
            nec = max([p[4] + p[2] * p[3] for p in pecas_todas] or [0])
            g = palpite_arte(nome, nec, validas)
            if g:
                cands, metodo = [(g[0], 0)], f"palpite {g[1]:.2f}"
        if not cands:
            sem.append(f"{nome}: nenhuma arte encontrada (obGfx={ex})")
            continue
        base_nome = re.sub(r"[^\w.-]", "_", Path(caminho).stem)
        for an, base in cands:
            try:
                arte = abrir_arte(RAIZ / artes[an])
            except Exception as e:
                sem.append(f"{nome}: erro ao abrir {artes[an]} ({e})")
                continue
            fonte = Fonte(arte, base, None, linha)
            frames = [(rot, pecas_mapa(q[rot]), fonte) for rot in ordem]
            zona = zona_de([ex or ""])
            if zona == "comum":
                zona = zona_de(zonas.get(an, []))
            if zona in ("comum", "varias_fases"):
                z2 = zona_de([base_nome, nome])
                if z2 != "comum":
                    zona = z2
            cat = categoria_de(f"{base_nome} {nome} {ex}")
            sub = Path(base_nome)
            nome_obj = base_nome
            if len(cands) > 1:
                var = re.sub(r"[^\w.-]", "_", re.sub(r"^Nem_", "", an))
                sub = sub / var
                nome_obj = f"{base_nome}/{var}"
            if metodo.startswith("palpite"):
                log(f"palpite: {nome} -> {an} ({metodo})")
            objetos.append({"nome": nome_obj,
                            "pasta": SAIDA / "objetos" / zona / cat / sub,
                            "frames": frames, "arte": artes[an],
                            "grupos": grupos_de(ordem)})
    return objetos, sem, artes


# ------------------------------------------------------------ montagem
def montar(pecas, fonte):
    if not pecas:
        return None
    x0 = min(p[0] for p in pecas)
    y0 = min(p[1] for p in pecas)
    W = max(p[0] + p[2] * 8 for p in pecas) - x0
    H = max(p[1] + p[3] * 8 for p in pecas) - y0
    idx = [[0] * W for _ in range(H)]
    lin = [[0] * W for _ in range(H)]
    dono = [[None] * W for _ in range(H)]
    cob = [[None] * W for _ in range(H)]
    for (x, y, w, h, t, xf, yf, pl) in pecas:
        linha = (fonte.linha + pl) & 3
        for py in range(h * 8):
            for qx in range(w * 8):
                sx = w * 8 - 1 - qx if xf else qx
                sy = h * 8 - 1 - py if yf else py
                k = t + (sx // 8) * h + (sy // 8)
                at = fonte.tile(k)
                X, Y = x - x0 + qx, y - y0 + py
                if not (0 <= X < W and 0 <= Y < H):
                    continue
                ref = (at, sx % 8, sy % 8, k)
                if cob[Y][X] is None:
                    cob[Y][X] = ref
                    lin[Y][X] = linha
                v = fonte.arte.px(at, sx % 8, sy % 8)
                if v and dono[Y][X] is None:
                    idx[Y][X] = v
                    dono[Y][X] = ref
                    lin[Y][X] = linha
    return W, H, idx, lin, dono, cob


def nome_arq(o, i, rot):
    limpo = re.sub(r"[^\w.-]", "_", str(rot))
    return Path(o["grupos"].get(str(rot), "geral")) / f"{i:03d}_{limpo}.png"


def exportar_objeto(o, pals):
    pasta = o["pasta"] / "frames"
    if pasta.exists():
        shutil.rmtree(pasta)
    pasta.mkdir(parents=True, exist_ok=True)
    imgs = []
    for i, (rot, pecas, fonte) in enumerate(o["frames"]):
        r = montar(pecas, fonte)
        if not r:
            continue
        W, H, idx, lin, dono, cob = r
        im = Image.new("RGBA", (W, H))
        im.putdata([(*pals[lin[y][x]][idx[y][x]], 255) if idx[y][x] else (0, 0, 0, 0)
                    for y in range(H) for x in range(W)])
        destino = pasta / nome_arq(o, i, rot)
        destino.parent.mkdir(parents=True, exist_ok=True)
        im.save(destino)
        imgs.append(im)
    if imgs:
        cw = max(im.width for im in imgs) + 4
        ch = max(im.height for im in imgs) + 4
        cols = 8
        rows = (len(imgs) + cols - 1) // cols
        folha = Image.new("RGBA", (cols * cw, rows * ch), (70, 70, 70, 255))
        for n, im in enumerate(imgs):
            folha.alpha_composite(im, ((n % cols) * cw + 2, (n // cols) * ch + 2))
        folha = folha.resize((folha.width * 2, folha.height * 2), Image.NEAREST)
        folha.save(o["pasta"] / "_visao_geral_2x.png")
    log(f"{o['nome']}: {len(imgs)} quadros exportados")


def exportar_paleta_sonic(pals):
    sw = Image.new("RGB", (256, 16))
    for i, c in enumerate(pals[0]):
        sw.paste(c, (i * 16, 0, i * 16 + 16, 16))
    (SAIDA / "sonic").mkdir(parents=True, exist_ok=True)
    sw.save(SAIDA / "sonic" / "paleta.png")


def exportar_artes_cruas(artes, pals, usados):
    pasta = SAIDA / "_nao_resolvidos"
    if pasta.exists():
        shutil.rmtree(pasta)
    pasta.mkdir(parents=True, exist_ok=True)
    for nome, caminho in sorted(artes.items()):
        c = Path(caminho)
        if c.parts[0] not in ("artnem", "artunc") or c.suffix.lower() not in (".nem", ".unc", ".bin"):
            continue
        if caminho in usados or c.stem.lower() == "sonic":
            continue
        try:
            a = abrir_arte(RAIZ / c)
        except Exception as e:
            log(f"aviso: nao consegui abrir {caminho} ({e})")
            continue
        n = a.n
        if n == 0:
            continue
        rows = (n + PER_ROW - 1) // PER_ROW
        im = Image.new("P", (PER_ROW * 8, rows * 8), 0)
        im.putpalette([v for rgb in pals[1] for v in rgb])
        px = im.load()
        for t in range(n):
            for y in range(8):
                for x in range(8):
                    px[(t % PER_ROW) * 8 + x, (t // PER_ROW) * 8 + y] = a.px(t, x, y)
        im.save(pasta / (re.sub(r"[^\w.-]", "_", c.stem) + ".png"), transparency=0)


# ------------------------------------------------------------ copia por quadro (Sonic)
def entradas_de(local):
    es = []
    i = 0
    while i < len(local):
        ini = local[i]
        c = 1
        while i + c < len(local) and c < 16 and local[i + c] == ini + c:
            c += 1
        es.append((c, ini))
        i += c
    return es


def reescrever_dplc(caminho, novos, troca):
    saida = []
    atual = None
    feitos = set()
    for l in ler(caminho).splitlines():
        cod = l.split(";")[0]
        if cod.strip() and not cod[0].isspace():
            m = re.match(r"^([A-Za-z_][\w.]*)", cod)
            if m:
                atual = m.group(1)
        partes = cod.strip().split(None, 1)
        if partes and partes[0].lower() == "dplcentry" and atual in novos:
            if atual not in feitos:
                feitos.add(atual)
                ind = l[:len(l) - len(l.lstrip())]
                for c, ini in novos[atual]:
                    a, b = (ini, c) if troca else (c, ini)
                    saida.append(f"{ind}{partes[0]}\t{a}, {b}")
            continue
        saida.append(l)
    Path(caminho).write_text("\n".join(saida) + "\n")


def aplicar_copias(o, edicoes):
    info = o["dplc"]
    arte = o["frames"][0][2].arte
    novos = {}
    for i, ed in sorted(edicoes.items()):
        rot, pecas, fonte = o["frames"][i]
        rotulo = info["rotulos"][i]
        if rotulo is None or rotulo in novos:
            log(f"aviso: quadro {rot} compartilha DPLC; edicao aplicada direto na arte")
            for (k, x, y), n in ed.items():
                at = fonte.local[k]
                if at is not None:
                    arte.set(at, x, y, n)
            continue
        local = list(fonte.local)
        base = len(arte.d)
        por_slot = {}
        for (k, x, y), n in ed.items():
            por_slot.setdefault(k, []).append((x, y, n))
        for k, pix in por_slot.items():
            at = local[k]
            if at is None or not 0 <= at < arte.n:
                continue
            nova = Arte.__new__(Arte)
            nova.d = bytearray(arte.d[at * 32:(at + 1) * 32])
            for x, y, n in pix:
                nova.set(0, x, y, n)
            local[k] = len(arte.d) // 32
            arte.d += nova.d
        if len(arte.d) // 32 > 0xFFF:
            log("aviso: arte do Sonic passou do limite; quadro " + str(rot) + " editado direto")
            del arte.d[base:]
            for (k, x, y), n in ed.items():
                at = fonte.local[k]
                if at is not None:
                    arte.set(at, x, y, n)
            continue
        novos[rotulo] = entradas_de(local)
    if novos:
        reescrever_dplc(info["caminho"], novos, info["troca"])
        print(f"{len(novos)} quadro(s) do Sonic ganharam tiles proprios")


# ------------------------------------------------------------ comandos
def exportar(escopo):
    if escopo == "todos" and (SAIDA / "objetos").exists():
        shutil.rmtree(SAIDA / "objetos")
    pals = paletas()
    objs = [objeto_sonic()]
    exportar_paleta_sonic(pals)
    artes = {}
    if escopo == "todos":
        extra, sem, artes = descobrir_objetos(pals)
        objs += extra
        if sem:
            log("--- objetos que NAO foram resolvidos ---")
            for s in sem:
                log("  " + s)
    for o in objs:
        exportar_objeto(o, pals)
    if escopo == "todos":
        usados = {o["arte"] for o in objs if o["arte"]}
        exportar_artes_cruas(artes, pals, usados)
    indice = []
    for o in sorted(objs, key=lambda x: str(x["pasta"])):
        indice.append(f"{o['pasta'].relative_to(SAIDA)}: {len(o['frames'])} quadros")
    (SAIDA / "indice.txt").write_text("\n".join(indice))
    (SAIDA / "relatorio.txt").write_text("\n".join(LOG))


def importar(escopo):
    pals = paletas()
    objs = [objeto_sonic()]
    if escopo == "todos":
        extra, sem, _ = descobrir_objetos(pals)
        objs += extra
    cache = {}

    def quant(p, linha):
        r, g, b, a = p
        if a < 128:
            return 0
        k = (linha, r, g, b)
        if k not in cache:
            pal = pals[linha]
            cache[k] = min(range(1, 16), key=lambda i: (pal[i][0] - r) ** 2
                           + (pal[i][1] - g) ** 2 + (pal[i][2] - b) ** 2)
        return cache[k]

    total = 0
    for o in objs:
        pasta = o["pasta"] / "frames"
        edicoes = {}
        for i, (rot, pecas, fonte) in enumerate(o["frames"]):
            arq = pasta / nome_arq(o, i, rot)
            if not arq.exists():
                continue
            r = montar(pecas, fonte)
            if not r:
                continue
            W, H, idx, lin, dono, cob = r
            im = Image.open(arq).convert("RGBA")
            if im.size != (W, H):
                print(f"aviso: {arq} mudou de tamanho, ignorado")
                continue
            px = im.load()
            for Y in range(H):
                for X in range(W):
                    a = idx[Y][X]
                    pal = pals[lin[Y][X]]
                    n = quant(px[X, Y], lin[Y][X])
                    if n == a or (n and a and pal[n] == pal[a]):
                        continue
                    alvo = dono[Y][X] if a else cob[Y][X]
                    if not alvo or alvo[0] is None:
                        continue
                    if o.get("dplc") and fonte.local is not None:
                        edicoes.setdefault(i, {})[(alvo[3], alvo[1], alvo[2])] = n
                    else:
                        fonte.arte.set(alvo[0], alvo[1], alvo[2], n)
                    total += 1
        if edicoes:
            aplicar_copias(o, edicoes)
    salvos = 0
    for a in _ARTES.values():
        if a.salvar():
            salvos += 1
            print("arte atualizada:", a.caminho)
    print(f"{total} pixels alterados em {salvos} arquivo(s) de arte")

    pp = SAIDA / "sonic" / "paleta.png"
    if pp.exists():
        pal_p = achar("palette", "Sonic")
        sw = Image.open(pp).convert("RGB")
        dados = bytearray(pal_p.read_bytes())
        escrever_pal(dados, [sw.getpixel((i * 16 + 8, 8)) for i in range(16)])
        if bytes(dados) != pal_p.read_bytes():
            pal_p.write_bytes(bytes(dados))
            print("paleta do Sonic atualizada")


if __name__ == "__main__":
    args = sys.argv[1:]
    if "--base" in args:
        i = args.index("--base")
        RAIZ = Path(args[i + 1])
        del args[i:i + 2]
    acao, escopo = args[0], (args[1] if len(args) > 1 else "sonic")
    if acao == "import":
        importar(escopo)
        _ARTES.clear()
        LOG.clear()
    exportar(escopo)
