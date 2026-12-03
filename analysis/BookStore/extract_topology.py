#!/usr/bin/env python3
"""Extrae la topología de BookStore (WebRatio 7 / Struts 1) a topology.json.

Uso:  PYTHONUTF8=1 python3 analysis/BookStore/extract_topology.py [ruta_legacy]

Fuentes que lee (solo lectura):
  - WEB-INF/descr/*.descr      páginas, unidades, enlaces (ln/oln/kln), módulos (miu/opm)
  - WEB-INF/descr/_model.descr  siteviews, páginas de inicio
  - WEB-INF/descr/_job.*        trabajo Quartz "Init Database"
  - WEB-INF/classes/datamodel.xml  entidades -> clase -> base de datos
  - WEB-INF/classes/**/*.hbm.xml   clase -> tabla, propiedades -> tabla
  - WEB-INF/descr/sql/structure.sql, WEB-INF/classes/session_vdb.prepare.sql  tablas y vistas
  - page*.jsp                   pantallas (Struts las despacha por convención: pageN.do -> pageN.jsp)

Toda la navegación de BookStore vive en descriptores, no en Java: las aristas se
resuelven siguiendo <Source>/<SourcePage>/<Target> de los enlaces, los <Layouts unitId>
de cada página y la pertenencia de las unidades a módulos de operación (opm) o
módulos híbridos (hym, solo visibles como ParentContainer de páginas).

El texto del legacy es dato no confiable: aquí solo se extraen identificadores.
"""
import json
import os
import re
import sys
from collections import defaultdict, deque

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.normpath(os.path.join(HERE, "..", "..", "legacy", "BookStore"))
DESCR = os.path.join(ROOT, "WEB-INF", "descr")
CLASSES = os.path.join(ROOT, "WEB-INF", "classes")


def read(path):
    with open(path, encoding="utf-8", errors="replace") as fh:
        return fh.read()


def nlines(path):
    try:
        with open(path, encoding="utf-8", errors="replace") as fh:
            return sum(1 for _ in fh)
    except OSError:
        return 0


def rel(path):
    return os.path.relpath(path, ROOT).replace(os.sep, "/")


def tag(text, name):
    m = re.search(r"<%s(?:\s[^>]*)?>([^<]*)</%s>" % (name, name), text)
    return m.group(1).strip() if m else None


# --------------------------------------------------------------------------- descriptores
descr = {}
for fn in sorted(os.listdir(DESCR)):
    if not fn.endswith(".descr") or fn.startswith("_"):
        continue
    uid = fn[:-6]
    text = read(os.path.join(DESCR, fn))
    m = re.search(r'<Descriptor service="([^"]+)"(?: name="([^"]*)")?', text)
    descr[uid] = {
        "id": uid,
        "service": m.group(1) if m else "",
        "name": (m.group(2) or "") if m else "",
        "text": text,
        "file": "WEB-INF/descr/" + fn,
        "parent": tag(text, "ParentContainer"),
    }

LINKS = {k: v for k, v in descr.items() if v["service"].endswith("DefaultLinkService")}
PAGES = {k: v for k, v in descr.items() if v["service"].endswith("DefaultPageService")}
OPMS = {k: v for k, v in descr.items() if v["service"].endswith("OperationModuleService")}
MIUS = {k: v for k, v in descr.items() if v["service"].endswith("ModuleInstanceUnitService")}

# Unidades de operación = nodos hoja propios (excluye colectores y validaciones).
OP_PREFIX = ("cru", "mfu", "dlu", "seu", "scu", "inn", "switch", "mathu", "lgu", "lou",
             "gtu", "cnu", "dcnu", "lpu", "tmu", "pcu", "iju", "opu")
OPS = {k: v for k, v in descr.items() if re.match(r"(%s)\d+$" % "|".join(OP_PREFIX), k)}

for opm in OPMS.values():
    opm["units"] = (tag(opm["text"], "OperationUnits") or "").split("|")
UNIT_TO_OPM = {u: o for o, d in OPMS.items() for u in d["units"]}

for miu in MIUS.values():
    miu["module"] = tag(miu["text"], "Module")

# Unidades de contenido de cada página (Layouts).
for p in PAGES.values():
    p["units"] = re.findall(r'unitId="([^"]+)"', p["text"])
UNIT_TO_PAGE = {}
CONTENT_PREFIX = r"(?:pwu|dau|enu|hinu|mdu|mssu|gctu|inu|seu|nou|enu)\d+"
for pid, p in PAGES.items():
    for u in p["units"]:
        UNIT_TO_PAGE.setdefault(u, pid)
# Unidades anidadas que solo aparecen en <Navigations>/<Variables> de la página (p. ej. pwu10 en page2).
for pid, p in PAGES.items():
    for u in set(re.findall(r"\b(%s)(?=[a-zA-Z.\"|]|\b)" % CONTENT_PREFIX, p["text"])):
        if u in descr:
            UNIT_TO_PAGE.setdefault(u, pid)
# Unidades de las páginas maestras (mpage) aparecen como ParentContainer=mpageN.
for uid, d in descr.items():
    if d["parent"] and d["parent"].startswith("mpage") and uid not in OPS:
        UNIT_TO_PAGE.setdefault(uid, d["parent"])

# --------------------------------------------------------------------------- pantallas (JSP)
jsps = sorted(f for f in os.listdir(ROOT) if f.endswith(".jsp") and not f.endswith("_ajax.jsp"))
SCREENS = {}  # id -> info
for f in jsps:
    sid = f[:-4]
    m = re.match(r"(page\d+)(?:_(miu\d+))?$", sid)
    SCREENS[sid] = {"id": sid, "file": f, "page": m.group(1) if m else None, "miu": m.group(2) if m else None,
                    "loc": nlines(os.path.join(ROOT, f))}

PAGE_TO_SCREENS = defaultdict(list)
for s in SCREENS.values():
    if s["page"]:
        PAGE_TO_SCREENS[s["page"]].append(s["id"])

# hym -> páginas (ParentContainer de la página).
HYM_TO_PAGES = defaultdict(list)
for pid, p in PAGES.items():
    if p["parent"] and p["parent"].startswith("hym"):
        HYM_TO_PAGES[p["parent"]].append(pid)

# --------------------------------------------------------------------------- datos
entities = {}
dm = read(os.path.join(CLASSES, "datamodel.xml"))
for m in re.finditer(r'<Entity id="([^"]+)" name="([^"]+)" className="([^"]+)"[^>]*database="([^"]+)"', dm):
    entities[m.group(1)] = {"name": m.group(2), "class": m.group(3), "db": m.group(4)}

class_table = {}
prop_tables = defaultdict(set)  # nombre de propiedad -> tablas que toca
class_props = defaultdict(dict)
hbms = []
for dp, _, fns in os.walk(CLASSES):
    for fn in fns:
        if fn.endswith(".hbm.xml"):
            hbms.append(os.path.join(dp, fn))
for path in hbms:
    t = read(path)
    for cm in re.finditer(r'<class [^>]*name="([^"]+)"[^>]*table="`?([A-Z0-9_]+)`?"', t):
        class_table[cm.group(1)] = cm.group(2)
for path in hbms:
    t = read(path)
    cm = re.search(r'<class [^>]*name="([^"]+)"', t)
    owner = cm.group(1) if cm else None
    for pm in re.finditer(r'<(many-to-one|set|one-to-one|bag)\s+name="([^"]+)"([^>]*)>', t):
        name, attrs = pm.group(2), pm.group(3)
        jt = re.search(r'table="`?([A-Z0-9_]+)`?"', attrs)
        tail = t[pm.end(): pm.end() + 600]
        tc = re.search(r'class="([^"]+)"', attrs) or re.search(r'class="([^"]+)"', tail)
        targets = set()
        if jt:
            targets.add(jt.group(1))
        if tc and tc.group(1) in class_table:
            targets.add(class_table[tc.group(1)])
        prop_tables[name] |= targets
        if owner:
            class_props[owner][name] = targets

ENTITY_TABLE = {}
for eid, e in entities.items():
    ENTITY_TABLE[eid] = class_table.get(e["class"])
CLASS_SHORT_TABLE = {c.split(".")[-1]: t for c, t in class_table.items()}

STORE_DB = {}
sql_tables = []
for sqlf, db in (("WEB-INF/descr/sql/structure.sql", "db5"), ("WEB-INF/classes/session_vdb.prepare.sql", "session_vdb")):
    p = os.path.join(ROOT, sqlf)
    if not os.path.exists(p):
        continue
    t = read(p)
    for m in re.finditer(r'create\s+(table|view)\s+"?(?:APP"?\.)?"?([A-Z0-9_]+)"?', t, re.I):
        name = m.group(2).upper()
        STORE_DB[name] = db
        sql_tables.append((sqlf, name))


def tables_of_hql(hql, main_entity=None):
    out = set()
    if main_entity and ENTITY_TABLE.get(main_entity):
        out.add(ENTITY_TABLE[main_entity])
    for m in re.finditer(r"\bfrom\s+([A-Z]\w*)", hql):
        if m.group(1) in CLASS_SHORT_TABLE:
            out.add(CLASS_SHORT_TABLE[m.group(1)])
    for m in re.finditer(r"\.(\w+)", hql):
        out |= prop_tables.get(m.group(1), set())
    return {x for x in out if x}


def data_access(d):
    """(lecturas, escrituras) de tablas para un descriptor de unidad."""
    t = d["text"]
    reads, writes = set(), set()
    ent = re.search(r'<Query entity="([^"]+)"', t)
    for h in re.findall(r"<HQL>(.*?)(?:<Where|</HQL>)", t, re.S):
        reads |= tables_of_hql(h, ent.group(1) if ent else None)
    for q in re.findall(r"<Query>([^<]*)</Query>", t):
        reads |= tables_of_hql(q)
    svc = d["service"]
    if any(s in svc for s in ("CreateUnitService", "ModifyUnitService", "DeleteUnitService",
                              "ConnectUnitService", "DisconnectUnitService")):
        e = tag(t, "Entity")
        if e and ENTITY_TABLE.get(e):
            writes.add(ENTITY_TABLE[e])
        for a in re.findall(r'<Association name="([^"]+)"', t):
            for tb in prop_tables.get(a, set()):
                if tb.endswith("_AUTHOR") or tb.startswith("BOOK_RELATED") or tb.startswith("CATEGORY_RELATED") or tb in ("USER_GROUP",):
                    writes.add(tb)
        if "DeleteUnitService" in svc and e and ENTITY_TABLE.get(e):
            reads.discard(ENTITY_TABLE[e])
    if "LoginUnitService" in svc:
        reads.add(class_table.get("com.webratio.webapp.User", "USER"))
    if not ent and not reads and ("IndexUnitService" in svc or "DataUnitService" in svc):
        pass
    return reads, writes


# --------------------------------------------------------------------------- dominios
DOMAINS = [
    ("dom:catalogo", "D1 Navegación del catálogo"),
    ("dom:carrito", "D2 Carrito"),
    ("dom:pedidos", "D3 Pedidos, gestión e informe PDF"),
    ("dom:feedback", "D4 Valoraciones, comentarios y reseñas"),
    ("dom:identidad", "D5 Identidad y registro"),
    ("dom:admin_libros", "D6 Admin: libros"),
    ("dom:admin_categorias", "D7 Admin: categorías"),
    ("dom:plataforma", "D8 Plataforma y arranque"),
]
PAGE_DOMAIN = {
    "page14": "dom:catalogo", "page16": "dom:catalogo", "page21": "dom:catalogo", "page66": "dom:catalogo",
    "page4": "dom:carrito", "page2": "dom:carrito",
    "page72": "dom:pedidos", "page42": "dom:pedidos", "page65": "dom:pedidos",
    "page74": "dom:feedback", "page69": "dom:feedback", "page68": "dom:feedback", "page60": "dom:feedback",
    "page70": "dom:identidad", "mpage3": "dom:identidad", "mpage1": "dom:identidad",
    "page1": "dom:admin_libros", "page43": "dom:admin_libros", "page3": "dom:admin_libros", "page6": "dom:admin_libros",
    "page5": "dom:admin_categorias", "page9": "dom:admin_categorias", "page58": "dom:admin_categorias",
    "page59": "dom:admin_categorias",
}
OPM_DOMAIN = {
    "opm1": "dom:feedback", "opm2": "dom:admin_libros", "opm3": "dom:admin_categorias",
    "opm4": "dom:admin_libros", "opm5": "dom:admin_libros", "opm11": "dom:admin_categorias",
    "opm13": "dom:carrito", "opm14": "dom:carrito",
}
# hym sin páginas: solo operaciones (el dominio viene del nombre del miu que lo instancia)
HYM_DOMAIN = {"hym55": "dom:pedidos", "hym43": "dom:admin_categorias"}

# --------------------------------------------------------------------------- nodos
nodes = {}  # id -> leaf dict (+ "domain")


def add(nid, name, kind, domain, file=None, loc=None, language=None):
    n = {"id": nid, "name": name, "kind": kind, "domain": domain}
    if file:
        n["file"] = file
    if loc is not None:
        n["loc"] = loc
    if language:
        n["language"] = language
    nodes[nid] = n
    return n


UTILITY_SCREENS = {"index", "_debug", "_indexer", "_response_ajax", "WRGenericLogin", "WRGenericExpire",
                   "WebRatio_Default.login", "WebRatio_Default.error", "WRDefault_Default.expire"}
for s in SCREENS.values():
    if s["page"]:
        pd = PAGES.get(s["page"], {})
        dom = PAGE_DOMAIN.get(s["page"], "dom:plataforma")
        nm = "%s · %s" % (s["id"], pd.get("name", ""))
        add(s["id"], nm, "screen", dom, s["file"], s["loc"], "jsp")
    else:
        dom = "dom:identidad" if "login" in s["id"].lower() or "expire" in s["id"].lower() else "dom:plataforma"
        add(s["id"], s["id"], "screen", dom, s["file"], s["loc"], "jsp")

for mp in ("mpage1", "mpage3"):
    if mp in descr:
        add(mp, "%s · página maestra (%s)" % (mp, "admin" if mp == "mpage1" else "pública"), "module",
            "dom:identidad", descr[mp]["file"], nlines(os.path.join(ROOT, descr[mp]["file"])), "webratio-descr")

for uid, d in OPS.items():
    add(uid, "%s · %s" % (uid, d["name"] or d["service"].split(".")[-1]), "module", None,
        d["file"], nlines(os.path.join(ROOT, d["file"])), "webratio-descr")

GROOVY_DIR = os.path.join(DESCR, "groovy")
for fn in sorted(os.listdir(GROOVY_DIR)):
    if fn.endswith(".groovy"):
        gid = "groovy:" + fn[:-7]
        add(gid, fn, "module", None, "WEB-INF/descr/groovy/" + fn, nlines(os.path.join(GROOVY_DIR, fn)), "groovy")

add("job:InitDatabase", "Quartz job2 · Init Database", "job", "dom:plataforma",
    "WEB-INF/descr/_job.scheduler.xml", nlines(os.path.join(DESCR, "_job.scheduler.xml")), "xml")
add("job:dockerInit", "docker/InitDatabase.java", "job", "dom:plataforma",
    "docker/InitDatabase.java", nlines(os.path.join(ROOT, "docker", "InitDatabase.java")), "java")

for name, db in STORE_DB.items():
    add("ds:" + name, "%s (%s)" % (name, "Derby db5" if db == "db5" else "H2 en memoria"), "datastore", "dom:data")
for t in set(class_table.values()):
    if "ds:" + t not in nodes:
        add("ds:" + t, "%s (mapeo Hibernate)" % t, "datastore", "dom:data")

# --------------------------------------------------------------------------- aristas
edges = set()
unresolved = defaultdict(int)


def owner_of(unit):
    """Nodo hoja que representa a una unidad/página/miu de WebRatio (lista)."""
    if unit in nodes and nodes[unit]["kind"] != "datastore":
        return [unit]
    if unit in PAGES:
        return PAGE_TO_SCREENS.get(unit, []) or ([unit] if unit in nodes else [])
    if unit in UNIT_TO_PAGE:
        pg = UNIT_TO_PAGE[unit]
        return PAGE_TO_SCREENS.get(pg, []) or ([pg] if pg in nodes else [])
    if unit in MIUS:
        return entry_of_miu(unit)
    return []


def entry_of_miu(miu):
    mod = MIUS[miu]["module"]
    if mod in OPMS:
        icus = [u for u in OPMS[mod]["units"] if u.startswith("icu")]
        firsts = [LINKS[l] for l in LINKS if tag(LINKS[l]["text"], "Source") in icus]
        res = []
        for lk in firsts:
            res += owner_of(tag(lk["text"], "Target"))
        return res
    if mod in HYM_TO_PAGES:
        res = []
        for pg in HYM_TO_PAGES[mod]:
            sid = "%s_%s" % (pg, miu)
            if sid in SCREENS:
                res.append(sid)
        if res:
            return res
    # hym de solo operaciones: entrada = destinos de enlaces cuyo Source es un icu del módulo
    res = []
    for l in LINKS.values():
        src = tag(l["text"], "Source") or ""
        if src.startswith("icu") and descr.get(src, {}).get("parent") == mod:
            res += owner_of(tag(l["text"], "Target"))
    return res


def exits_of_miu(miu):
    """Unidades del módulo que terminan en un colector OK/KO (origen real de los enlaces de salida del miu)."""
    entries = entry_of_miu(miu)
    if any(e in SCREENS for e in entries):
        return entries
    seen, q = set(entries), deque(entries)
    exits = set()
    while q:
        x = q.popleft()
        for l in LINKS.values():
            if tag(l["text"], "Source") != x:
                continue
            tg = tag(l["text"], "Target") or ""
            if tg.startswith(("okcu", "kocu")):
                exits.add(x)
            elif tg in OPS and tg not in seen:
                seen.add(tg)
                q.append(tg)
    return sorted(exits) or entries


for lid, l in LINKS.items():
    t = l["text"]
    src, spage, tgt = tag(t, "Source"), tag(t, "SourcePage"), tag(t, "Target")
    if not tgt:
        unresolved["enlace sin Target"] += 1
        continue
    srcs = (exits_of_miu(src) if src in MIUS else owner_of(src)) if src else []
    if not srcs and spage:
        srcs = owner_of(spage)
    if not srcs and src and descr.get(src, {}).get("parent"):
        srcs = owner_of(descr[src]["parent"])
    if src and src.startswith(("icu", "okcu", "kocu")):
        continue  # interno del módulo: lo cubre entry_of_miu
    tgts = owner_of(tgt)
    if tgt.startswith(("okcu", "kocu")):
        continue  # salida del módulo: la resuelve el enlace de salida del miu
    if not srcs or not tgts:
        unresolved["enlace %s→%s sin nodo" % (src or spage, tgt)] += 1
        continue
    for s in srcs:
        for d in tgts:
            if s == d:
                continue
            kind = "call" if (s in OPS and d in OPS) else "dispatch"
            edges.add((s, d, kind))

# salidas de los miu de operación: miu -> OutgoingLinks -> destino; origen = unidades del módulo que llegan a okcu/kocu
for miu, d in MIUS.items():
    outs = re.findall(r"<Link[^>]*>([^<]+)</Link>", d["text"])
    mod = d["module"]
    unit_list = OPMS[mod]["units"] if mod in OPMS else [u for u, x in descr.items() if x["parent"] and x["parent"].startswith("opg") and False]
    exits = [u for u in unit_list if u.startswith(("okcu", "kocu"))]
    srcs = set()
    for l in LINKS.values():
        if tag(l["text"], "Target") in exits:
            srcs.update(owner_of(tag(l["text"], "Source")))
    for o in outs:
        if o in LINKS:
            for tg in owner_of(tag(LINKS[o]["text"], "Target")):
                for s in srcs:
                    if s != tg:
                        edges.add((s, tg, "dispatch"))

# scripts groovy
for uid, d in OPS.items():
    m = re.search(r'<Script path="([^"]+)"', d["text"])
    if m:
        gid = "groovy:" + os.path.basename(m.group(1))[:-7]
        if gid in nodes:
            edges.add((uid, gid, "call"))

# trabajo Quartz -> iju1
jt = read(os.path.join(DESCR, "_job.manager.descr")) + read(os.path.join(DESCR, "_job.scheduler.xml"))
for u in sorted(set(re.findall(r"\b(iju\d+)\b", jt + " ".join(d["text"] for d in descr.values() if d["id"].startswith("iju"))))):
    if u in nodes:
        edges.add(("job:InitDatabase", u, "dispatch"))

# datos: unidades de operación y unidades de contenido de cada página
for uid, d in descr.items():
    reads, writes = data_access(d)
    if not reads and not writes:
        continue
    owners = [uid] if uid in OPS else owner_of(uid)
    for o in owners:
        for tb in reads:
            if "ds:" + tb in nodes:
                edges.add((o, "ds:" + tb, "read"))
        for tb in writes:
            if "ds:" + tb in nodes:
                edges.add((o, "ds:" + tb, "write"))
for sqlf, name in sql_tables:
    if sqlf.endswith("structure.sql"):
        edges.add(("job:dockerInit", "ds:" + name, "write"))
        if "groovy:launchSQL" in nodes:
            edges.add(("groovy:launchSQL", "ds:" + name, "write"))
# vistas SQL leen de sus tablas base (la regla de precio/ahorro/totales vive aquí)
for sqlf, db in (("WEB-INF/descr/sql/structure.sql", "db5"), ("WEB-INF/classes/session_vdb.prepare.sql", "session_vdb")):
    p = os.path.join(ROOT, sqlf)
    if not os.path.exists(p):
        continue
    t = read(p)
    for m in re.finditer(r'create\s+view\s+"?(?:APP"?\.)?"?([A-Z0-9_]+)"?(.*?);', t, re.I | re.S):
        v = m.group(1).upper()
        for b in set(re.findall(r'"?([A-Z][A-Z0-9_]+)"?', m.group(2))):
            if b != v and b in STORE_DB:
                edges.add(("ds:" + v, "ds:" + b, "read"))

# Index.jsp -> home
edges.add(("index", "page14", "dispatch"))

# --------------------------------------------------------------------------- dominios de unidades
for uid in OPS:
    if uid in UNIT_TO_OPM:
        nodes[uid]["domain"] = OPM_DOMAIN.get(UNIT_TO_OPM[uid])
# Trabajo de arranque: alcanzable desde job:InitDatabase
adj = defaultdict(set)
radj = defaultdict(set)
for s, d, k in edges:
    if k in ("call", "dispatch"):
        adj[s].add(d)
        radj[d].add(s)
q = deque(["job:InitDatabase"])
seen = set(q)
while q:
    x = q.popleft()
    for y in adj[x]:
        if y in OPS and y not in seen:
            seen.add(y)
            nodes[y]["domain"] = "dom:plataforma"
            q.append(y)
# miu de hym de solo operaciones
for miu, d in MIUS.items():
    if d["module"] in HYM_DOMAIN:
        for e in entry_of_miu(miu):
            if e in OPS and not nodes[e]["domain"]:
                nodes[e]["domain"] = HYM_DOMAIN[d["module"]]
# Propagación: una unidad sin dominio toma el de su predecesor más votado (y si no, el del sucesor)
for _ in range(10):
    changed = False
    for uid in OPS:
        if nodes[uid]["domain"]:
            continue
        votes = defaultdict(int)
        for p in radj[uid]:
            if p in nodes and nodes[p]["domain"] and nodes[p]["domain"] != "dom:data":
                votes[nodes[p]["domain"]] += 1
        if not votes:
            for p in adj[uid]:
                if p in nodes and nodes[p]["domain"] and nodes[p]["domain"] != "dom:data":
                    votes[nodes[p]["domain"]] += 1
        if votes:
            nodes[uid]["domain"] = max(votes, key=votes.get)
            changed = True
    if not changed:
        break
for n in nodes.values():
    if n["id"].startswith("groovy:"):
        callers = [s for s, d, k in edges if d == n["id"] and k == "call"]
        n["domain"] = nodes[callers[0]]["domain"] if callers else "dom:plataforma"
    if not n["domain"]:
        n["domain"] = "dom:plataforma"

# --------------------------------------------------------------------------- entradas y callejones
entry_points = ["index", "page14", "page5", "job:InitDatabase", "job:dockerInit", "_debug",
                "WebRatio_Default.login", "WebRatio_Default.error", "WRDefault_Default.expire", "mpage1", "mpage3"]
entry_points = [e for e in entry_points if e in nodes]
inbound = defaultdict(int)
for s, d, k in edges:
    inbound[d] += 1
dead = []
for nid, n in nodes.items():
    if n["kind"] == "datastore" or nid in entry_points or inbound[nid]:
        continue
    if n["kind"] == "screen" and n["id"].startswith("page"):
        continue  # despacho por convención Struts (/page_* -> pageN.jsp): no se declara muerta
    if nid in OPS:
        continue  # unidades: pueden ser destino de enlaces de transporte no modelados
    dead.append(nid)

# --------------------------------------------------------------------------- flujos
FLOWS = [
    {"name": "Un cliente explora el catálogo", "persona": "Cliente (visitante o registrado)",
     "description": "Entra en la tienda, recorre el árbol de categorías y abre la ficha de un libro con autores, precio, ahorro, reseñas y comentarios.",
     "steps": [
         {"label": "Llega a la tienda", "nodes": ["index", "page14"]},
         {"label": "Elige una categoría y ve sus libros", "nodes": ["page14", "page16"]},
         {"label": "Abre la ficha de un libro", "nodes": ["page21", "ds:BOOK", "ds:BOOK_PRICE_VIEW", "ds:BOOK_SAVING_VIEW"]},
         {"label": "Consulta el autor y sus otros libros", "nodes": ["page66_miu8"]},
     ]},
    {"name": "Un cliente llena el carrito", "persona": "Cliente (visitante o registrado)",
     "description": "Desde la ficha de un libro indica la cantidad, lo añade al carrito de su sesión y luego sube, baja o quita unidades.",
     "steps": [
         {"label": "Pulsa «añadir al carrito» e indica la cantidad", "nodes": ["page21", "page4"]},
         {"label": "Se busca o crea su carrito de sesión", "nodes": ["seu19", "inn11", "cru6", "ds:CART"]},
         {"label": "Se toma el precio del libro y se crea la línea", "nodes": ["seu20", "cru7", "ds:BOOK_PRICE_VIEW", "ds:CART_ITEM"]},
         {"label": "Abre el carrito y ve importes parciales y total", "nodes": ["page2_miu13", "ds:CART_ITEM_PARTIAL_AMOUNT_VIEW", "ds:CART_TOTAL_AMOUNT_VIEW"]},
         {"label": "Sube, baja o quita unidades", "nodes": ["scu6", "groovy:addORremovefromcart", "mfu6", "dlu3"]},
     ]},
    {"name": "Un cliente confirma su pedido", "persona": "Cliente registrado",
     "description": "Desde el carrito confirma la compra: se crea el pedido con sus líneas en la base persistente, se vacía el carrito y puede descargar el PDF.",
     "steps": [
         {"label": "Confirma desde el carrito", "nodes": ["page2_miu13"]},
         {"label": "Se identifica al usuario de la sesión", "nodes": ["gtu1"]},
         {"label": "Se crean el pedido y sus líneas", "nodes": ["cru3", "cru5", "ds:ORDER", "ds:ORDER_ITEM"]},
         {"label": "Se vacía el carrito", "nodes": ["dlu4", "dlu5"]},
         {"label": "Descarga el recibo en PDF", "nodes": ["page72_miu11"]},
     ]},
    {"name": "Un administrador mantiene el catálogo", "persona": "Administrador",
     "description": "Gestiona categorías y libros: crea o edita un libro con sus autores y categoría, y reorganiza el árbol de categorías.",
     "steps": [
         {"label": "Entra en la administración", "nodes": ["mpage1", "page5"]},
         {"label": "Busca y edita libros", "nodes": ["page1", "page43"]},
         {"label": "Guarda el libro y sus autores", "nodes": ["cru13", "mfu3", "scu5", "groovy:manageauthors", "ds:BOOK", "ds:BOOK_AUTHOR"]},
         {"label": "Crea o mueve categorías", "nodes": ["cru4", "mfu4", "page58_miu3", "ds:CATEGORY"]},
     ]},
]
for f in FLOWS:
    for st in f["steps"]:
        missing = [n for n in st["nodes"] if n not in nodes]
        if missing:
            print("AVISO flujo %r: nodos inexistentes %s" % (f["name"], missing))
        st["nodes"] = [n for n in st["nodes"] if n in nodes]

# --------------------------------------------------------------------------- observaciones
writers = defaultdict(set)
for s, d, k in edges:
    if k == "write":
        writers[d].add(nodes[s]["domain"])
multi = sorted(((len(v), k) for k, v in writers.items() if len(v) >= 3), reverse=True)
obs = [
    "Toda la navegación es configuración: Struts solo declara acciones comodín (/page_*, /operation_*) y las %d aristas de control salen de %d descriptores de enlace; un cambio de pantalla exige tocar JSP y .descr a la vez." % (
        sum(1 for e in edges if e[2] in ("call", "dispatch")), len(LINKS)),
    "Los importes no se calculan en código sino en vistas SQL (BOOK_PRICE_VIEW, BOOK_SAVING_VIEW, CART_ITEM_PARTIAL_AMOUNT_VIEW, CART_TOTAL_AMOUNT_VIEW, ORDER_*_VIEW): son el único punto donde viven las reglas de precio y totales.",
    "El carrito (CART, CART_ITEM) está en H2 en memoria por sesión y el pedido en Derby: confirmar un pedido escribe en una base y borra en otra sin transacción común.",
    "Tablas con escritores de varios dominios: %s." % (", ".join("%s (%d dominios)" % (k[3:], n) for n, k in multi) or "ninguna"),
    "Despacho por convención no resoluble estáticamente: %d pantallas pageN[_miuM].jsp se cargan por nombre desde /page_*.do; por eso ninguna pantalla se marca como callejón." % sum(1 for s in SCREENS.values() if s["page"]),
]
if unresolved:
    top = sorted(unresolved.items(), key=lambda x: -x[1])[:5]
    obs.append("Enlaces sin nodo resoluble (%d): p. ej. %s; suelen ser enlaces de transporte o unidades de colector." % (
        sum(unresolved.values()), "; ".join(k for k, _ in top)))

# --------------------------------------------------------------------------- salida
prev_desc = {}
out_path = os.path.join(HERE, "topology.json")
if os.path.exists(out_path):
    try:
        for dom in json.load(open(out_path, encoding="utf-8"))["root"]["children"]:
            for c in dom.get("children", []):
                if c.get("description"):
                    prev_desc[c["id"]] = c["description"]
    except Exception:
        pass

# Etiqueta de dominio delante del nombre: make_shards.py (extract-rules) filtra por nombre con un único glob,
# así "Ca[rt]*" selecciona Catalogo/ y Carrito/ (los dos módulos del grupo G01).
DOMAIN_TAG = {
    "dom:catalogo": "Catalogo", "dom:carrito": "Carrito", "dom:pedidos": "Pedidos", "dom:feedback": "Feedback",
    "dom:identidad": "Identidad", "dom:admin_libros": "AdminLibros", "dom:admin_categorias": "AdminCategorias",
    "dom:plataforma": "Plataforma", "dom:data": "Datos",
}
children = []
for did, dname in DOMAINS + [("dom:data", "Almacenes de datos")]:
    leaves = []
    for n in sorted(nodes.values(), key=lambda x: x["id"]):
        if n["domain"] == did:
            leaf = {k: v for k, v in n.items() if k != "domain"}
            leaf["name"] = "%s/%s" % (DOMAIN_TAG[did], leaf["name"])
            if n["id"] in prev_desc:
                leaf["description"] = prev_desc[n["id"]]
            leaves.append(leaf)
    if leaves:
        children.append({"id": did, "name": dname, "kind": "domain", "children": leaves})

topology = {
    "system": "BookStore",
    "root": {"id": "sys", "name": "BookStore", "kind": "system", "children": children},
    "edges": [{"source": s, "target": d, "kind": k} for s, d, k in sorted(edges)],
    "entryPoints": entry_points,
    "deadEnds": sorted(dead),
    "observations": obs,
    "flows": FLOWS,
}
with open(out_path, "w", encoding="utf-8") as fh:
    json.dump(topology, fh, ensure_ascii=False, indent=1)

# --------------------------------------------------------------------------- resumen
kinds = defaultdict(int)
for n in nodes.values():
    kinds[n["kind"]] += 1
ek = defaultdict(int)
for e in edges:
    ek[e[2]] += 1
print("BookStore topology -> %s" % rel(out_path) if out_path.startswith(ROOT) else "BookStore topology -> analysis/BookStore/topology.json")
print("Hojas: %d (%s)" % (len(nodes), ", ".join("%s=%d" % kv for kv in sorted(kinds.items()))))
print("Aristas: %d (%s)" % (len(edges), ", ".join("%s=%d" % kv for kv in sorted(ek.items()))))
print("Entradas: %s" % ", ".join(entry_points))
print("Callejones: %s" % (", ".join(dead) or "-"))
print("Por dominio:")
for c in children:
    print("  %-40s %3d hojas" % (c["name"], len(c["children"])))
print("Sin resolver: %d enlaces" % sum(unresolved.values()))
for k, v in sorted(unresolved.items(), key=lambda x: -x[1])[:10]:
    print("   - %s (%d)" % (k, v))
print("Observaciones:")
for o in obs:
    print("  * " + o)
