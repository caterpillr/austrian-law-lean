#!/usr/bin/env python3
"""Zeichnet die Karte „Wie weit ist das Projekt“: eine Treemap aller geltenden RIS-Dokumente je Gesetz, darin die
Gesetze, zu denen das Projekt Bestimmungen formalisiert hat.

    python3 tools/umfang_karte.py [--umfang site/umfang.json] [--stand stand.json] [--aus site/umfang.svg]

Fläche je Kasten = Zahl der geltenden Dokumente des Gesetzes (meist Paragraphen, Artikel, Anlagen; `tools/ris_umfang.py`).
Farbe = Anteil der Dokumente, die `stand.json` für dieses Gesetz als formalisiert führt (grau: keine). Die Karte zeigt
Umfang, nicht Qualität: Ein Paragraph im Modell ist kein vollständig geprüftes Recht (siehe Haftungsausschluss).
"""
from __future__ import annotations

import argparse
import json
import math
import sys
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
B, H = 1200, 760  # Zeichenfläche
KOPF = 54         # Platz für die Überschrift im Bild
FUSS = 40


def squarify(werte: list[float], x: float, y: float, w: float, h: float) -> list[tuple[float, float, float, float]]:
    """Squarified Treemap (Bruls, Huizing, van Wijk 2000); Werte absteigend sortiert, Ergebnis in gleicher Reihenfolge."""
    gesamt = sum(werte)
    if gesamt <= 0 or w <= 0 or h <= 0:
        return [(x, y, 0.0, 0.0)] * len(werte)
    flaechen = [v / gesamt * w * h for v in werte]
    out: list[tuple[float, float, float, float]] = []
    i = 0
    while i < len(flaechen):
        kurz = min(w, h)
        zeile = [flaechen[i]]
        j = i + 1

        def schlecht(z: list[float]) -> float:
            s = sum(z)
            return max(max(kurz * kurz * a / (s * s), s * s / (kurz * kurz * a)) for a in z)

        while j < len(flaechen) and schlecht(zeile + [flaechen[j]]) <= schlecht(zeile):
            zeile.append(flaechen[j]); j += 1
        s = sum(zeile)
        if w >= h:  # Spalte links
            bw = s / h
            yy = y
            for a in zeile:
                bh = a / bw
                out.append((x, yy, bw, bh)); yy += bh
            x += bw; w -= bw
        else:       # Zeile oben
            bh = s / w
            xx = x
            for a in zeile:
                bw = a / bh
                out.append((xx, y, bw, bh)); xx += bw
            y += bh; h -= bh
        i = j
    return out


def abgedeckt(stand: dict, vorhanden: set[tuple[str, str]]) -> tuple[dict[tuple[str, str], int], dict[tuple[str, str], str], int]:
    docs: dict[tuple[str, str], set[str]] = {}
    namen: dict[tuple[str, str], str] = {}
    ausserhalb = 0
    for n in stand["normen"]:
        k = (n.get("land") or "Bund", n["gesetzesnummer"])
        if k not in vorhanden:
            ausserhalb += 1  # Vorschrift nicht (mehr) in der geltenden Fassung des RIS (z. B. aufgehoben)
            continue
        docs.setdefault(k, set()).add(n["dokumentnummer"])
        namen.setdefault(k, n["kurz"])
    return {k: len(v) for k, v in docs.items()}, namen, ausserhalb


def farbe(anteil: float) -> str:
    """Anteil 0..1 → Grün; sichtbar schon bei kleinen Anteilen (Wurzelskala)."""
    t = min(1.0, math.sqrt(anteil))
    # von hellgrün (t=0) nach dunkelgrün (t=1)
    r = round(165 - 125 * t); g = round(214 - 94 * t); b = round(167 - 110 * t)
    return f"#{r:02x}{g:02x}{b:02x}"


def kurztext(s: str, breite: float, schrift: float) -> str:
    n = int(breite / (schrift * 0.56))
    if n < 4:
        return ""
    return s if len(s) <= n else s[: n - 1].rstrip() + "…"


def zeichnen(umfang: dict, stand: dict) -> str:
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    deckung, namen, ausserhalb = abgedeckt(stand, vorhanden)
    kreise: dict[str, list[dict]] = {}
    for g in gesetze:
        kreise.setdefault(g["kreis"], []).append(g)
    reihe = sorted(kreise, key=lambda k: -sum(g["dokumente"] for g in kreise[k]))
    summen = [sum(g["dokumente"] for g in kreise[k]) for k in reihe]
    alle = sum(summen)
    erfasst = sum(min(deckung.get((g["kreis"], g["gesetzesnummer"]), 0), g["dokumente"]) for g in gesetze)
    mit_modell = len(deckung)
    teile: list[str] = []
    teile.append(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {B} {H}" width="{B}" height="{H}" '
        f'font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" '
        f'aria-label="Treemap der geltenden RIS-Dokumente je Gesetz, grün die Gesetze mit Modell">')
    teile.append("""<style>
:root{--bg:#ffffff;--zelle:#e4e6ea;--rand:#ffffff;--text:#1c1f24;--sub:#555b66;--kreis:#2a2f38}
@media (prefers-color-scheme: dark){:root{--bg:#14171c;--zelle:#2b3038;--rand:#14171c;--text:#e8eaee;--sub:#a4abb8;--kreis:#d6dae2}}
.k{stroke:var(--rand);stroke-width:.6}.m{stroke:var(--kreis);stroke-width:1.1}
text{fill:var(--text)}.s{fill:var(--sub)}.g{fill:none;stroke:var(--kreis);stroke-width:2}
</style>""")
    teile.append(f'<rect width="{B}" height="{H}" fill="var(--bg)"/>')
    teile.append(f'<text x="12" y="24" font-size="18" font-weight="700">Wie weit ist das Projekt? Geltende RIS-Dokumente je Gesetz</text>')
    teile.append(f'<text x="12" y="44" font-size="12.5" class="s">Fläche = Zahl der Dokumente (meist Paragraphen) des Gesetzes im RIS, Stand {escape(str(umfang.get("stand")))}; '
                 f'grün = Gesetze, aus denen das Projekt Bestimmungen formalisiert hat (dunkler = größerer Anteil)</text>')
    zonen = squarify(summen, 6, KOPF, B - 12, H - KOPF - FUSS)
    for kreis, (zx, zy, zw, zh), summe in zip(reihe, zonen, summen):
        liste = sorted(kreise[kreis], key=lambda g: -g["dokumente"])
        innen_y = zy + (15 if zh > 40 and zw > 90 else 0)
        zellen = squarify([g["dokumente"] for g in liste], zx, innen_y, zw, zh - (innen_y - zy))
        teile.append(f'<rect x="{zx:.1f}" y="{innen_y:.1f}" width="{zw:.1f}" height="{zh - (innen_y - zy):.1f}" fill="var(--zelle)"/>')  # Grund für die weggelassenen kleinen Kästen
        gruen = sorted(((g, z) for g, z in zip(liste, zellen) if (kreis, g["gesetzesnummer"]) in deckung),
                       key=lambda p: p[1][2] * p[1][3])
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if k in deckung or w * h < 80.0:  # kleine Kästen weglassen (der Grund zeigt sie als graue Fläche), hält das Bild klein (unter 0,5 MB)
                continue
            teile.append(f'<rect class="k" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="var(--zelle)">'
                         f'<title>{escape((g["titel"] or g["gesetzesnummer"])[:70])} ({g["dokumente"]} Dokumente)</title></rect>')
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if k not in deckung:
                continue
            d = min(deckung[k], g["dokumente"])
            teile.append(f'<rect class="m" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="{farbe(d / g["dokumente"])}">'
                         f'<title>{escape(namen[k])}: {d} von {g["dokumente"]} Dokumenten im Modell ({d / g["dokumente"]:.0%}); {escape(g["titel"])}</title></rect>')
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if w > 46 and h > 13 and (k in deckung or w * h > 5200):
                t = kurztext(namen[k] if k in namen else (g["titel"] or ""), w - 4, 10)
                if t:
                    attr = 'font-weight="700"' if k in deckung else 'class="s"'
                    teile.append(f'<text x="{x + 3:.1f}" y="{y + 10:.1f}" font-size="10" '
                                 f'{attr} pointer-events="none">{escape(t)}</text>')
        teile.append(f'<rect class="g" x="{zx:.1f}" y="{zy:.1f}" width="{zw:.1f}" height="{zh:.1f}"/>')
        if zh > 40 and zw > 90:
            gr = sum(deckung.get((kreis, g["gesetzesnummer"]), 0) for g in liste)
            teile.append(f'<text x="{zx + 4:.1f}" y="{zy + 11.5:.1f}" font-size="12" font-weight="700" pointer-events="none">'
                         f'{escape(kreis)} · {summe:,} Dokumente</text>'.replace(",", " "))
    anteil = erfasst / alle if alle else 0
    teile.append(f'<text x="12" y="{H - 14}" font-size="13" font-weight="600">Im Modell: {erfasst:,} von {alle:,} Dokumenten '
                 f'({anteil:.2%}) in {mit_modell} von {len(gesetze):,} Gesetzen.</text>'.replace(",", " "))
    teile.append(f'<text x="{B - 12}" y="{H - 14}" font-size="11" text-anchor="end" class="s">Umfang, nicht Qualität. Quelle: RIS (CC BY 4.0), '
                 f'stand.json. Zahlen ohne {ausserhalb} Normen aufgehobener oder nicht mehr geltender Vorschriften.</text>')
    teile.append("</svg>")
    return "\n".join(teile) + "\n"


SEITE_HTML = r"""<div id="umfang-karte" class="umfang">
<style>
.umfang{--zelle:#e4e6ea;--rand:#fff;--text:#1c1f24;--sub:#555b66;--kreis:#2a2f38;margin:1rem 0}
@media (prefers-color-scheme: dark){.umfang{--zelle:#2b3038;--rand:#14171c;--text:#e8eaee;--sub:#a4abb8;--kreis:#d6dae2}}
.umfang .leiste{display:flex;flex-wrap:wrap;gap:.6rem;align-items:center;margin-bottom:.5rem}
.umfang button,.umfang input{font:inherit;padding:.25rem .6rem}
.umfang svg{width:100%;height:auto;display:block;border:1px solid var(--zelle)}
.umfang .zk{stroke:var(--rand);stroke-width:.6;cursor:pointer}.umfang .zm{stroke:var(--kreis);stroke-width:1.1;cursor:pointer}
.umfang .zg{fill:none;stroke:var(--kreis);stroke-width:2;pointer-events:none}.umfang .zs{stroke:#d33;stroke-width:2.2}
.umfang text{fill:var(--text);pointer-events:none;font-family:inherit}.umfang .sub{fill:var(--sub)}
.umfang .tip{position:fixed;z-index:10;max-width:26rem;padding:.4rem .6rem;background:#111;color:#fff;font-size:.85rem;border-radius:4px;display:none;pointer-events:none}
.umfang .info{margin:.6rem 0;padding:.5rem .8rem;border-left:4px solid var(--kreis);background:var(--zelle)}
</style>
<div class="leiste"><button id="uk-zurueck" hidden>← Gesamtbild</button><span id="uk-pfad"></span>
<input id="uk-suche" type="search" placeholder="Gesetz suchen (Titel, Kürzel)" size="28"><span id="uk-treffer" class="sub"></span></div>
<svg id="uk-svg" viewBox="0 0 1200 720"></svg>
<div id="uk-info" class="info">Klick auf die Überschrift eines Landes (oder des Bundes) zoomt hinein, Klick auf ein Gesetz zeigt Einzelheiten, Fahren über einen Kasten den Titel.</div>
<div class="tip" id="uk-tip"></div>
<script type="application/json" id="uk-daten">__DATEN__</script>
<script>
(function(){
var D=JSON.parse(document.getElementById('uk-daten').textContent),G=D.gesetze,NS='http://www.w3.org/2000/svg';
var svg=document.getElementById('uk-svg'),tip=document.getElementById('uk-tip'),info=document.getElementById('uk-info');
var zur=document.getElementById('uk-zurueck'),pfad=document.getElementById('uk-pfad'),such=document.getElementById('uk-suche'),tr=document.getElementById('uk-treffer');
var W=1200,H=720,fokus=null,LR={'Burgenland':'LrBgld','Kärnten':'LrK','Niederösterreich':'LrNO','Oberösterreich':'LrOO','Salzburg':'LrSbg','Steiermark':'LrStmk','Tirol':'LrT','Vorarlberg':'LrVbg','Wien':'LrW'};
function squarify(v,x,y,w,h){var t=v.reduce(function(a,b){return a+b},0),out=[],i=0;if(t<=0||w<=0||h<=0)return v.map(function(){return[x,y,0,0]});
 var a=v.map(function(e){return e/t*w*h});
 while(i<a.length){var k=Math.min(w,h),z=[a[i]],j=i+1;
  var bad=function(z){var s=z.reduce(function(p,q){return p+q},0);return Math.max.apply(null,z.map(function(e){return Math.max(k*k*e/(s*s),s*s/(k*k*e))}))};
  while(j<a.length&&bad(z.concat([a[j]]))<=bad(z)){z.push(a[j]);j++}
  var s=z.reduce(function(p,q){return p+q},0);
  if(w>=h){var bw=s/h,yy=y;z.forEach(function(e){var bh=e/bw;out.push([x,yy,bw,bh]);yy+=bh});x+=bw;w-=bw}
  else{var bh2=s/w,xx=x;z.forEach(function(e){var bw2=e/bh2;out.push([xx,y,bw2,bh2]);xx+=bw2});y+=bh2;h-=bh2}
  i=j}
 return out}
function el(n,a,t){var e=document.createElementNS(NS,n);for(var k in a)e.setAttribute(k,a[k]);if(t!=null)e.textContent=t;return e}
function farbe(p){var t=Math.min(1,Math.sqrt(p));return'rgb('+Math.round(165-125*t)+','+Math.round(214-94*t)+','+Math.round(167-110*t)+')'}
function fmt(n){return String(n).replace(/\B(?=(\d{3})+(?!\d))/g,' ')}
function kurz(s,w,f){var n=Math.floor(w/(f*0.56));if(n<4)return'';return s.length<=n?s:s.slice(0,n-1)+'…'}
var kreise={};G.forEach(function(g){(kreise[g[0]]=kreise[g[0]]||[]).push(g)});
var reihe=Object.keys(kreise).sort(function(a,b){return sum(kreise[b])-sum(kreise[a])});
function sum(l){return l.reduce(function(a,g){return a+g[3]},0)}
function cov(l){return l.reduce(function(a,g){return a+Math.min(g[4],g[3])},0)}
function rislink(g){var k=g[0]==='Bund'?'Bundesnormen':LR[g[0]];return'https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage='+k+'&Gesetzesnummer='+g[1]}
var q='';
function zeichneKreis(kn,x,y,w,h,gross){
 var l=kreise[kn].slice().sort(function(a,b){return b[3]-a[3]}),top=gross?0:(h>40&&w>90?15:0);
 var z=squarify(l.map(function(g){return g[3]}),x,y+top,w,h-top);
 var rest=[];
 l.forEach(function(g,i){var r=z[i];if(r[2]*r[3]<0.4)return;var c=g[4]>0,tr_=q&&(g[2]+' '+g[5]).toLowerCase().indexOf(q)>=0;
  var e=el('rect',{x:r[0].toFixed(1),y:r[1].toFixed(1),width:r[2].toFixed(1),height:r[3].toFixed(1),'class':(c?'zm':'zk')+(tr_?' zs':''),fill:c?farbe(Math.min(g[4],g[3])/g[3]):'var(--zelle)'});
  e.addEventListener('mousemove',function(ev){tip.style.display='block';tip.style.left=Math.min(ev.clientX+14,window.innerWidth-420)+'px';tip.style.top=(ev.clientY+14)+'px';
   tip.textContent=(g[5]||g[2]||g[1])+' — '+g[2]+' · '+fmt(g[3])+' Dokumente'+(c?' · '+g[4]+' im Modell ('+Math.round(100*Math.min(g[4],g[3])/g[3])+' %)':'')});
  e.addEventListener('mouseleave',function(){tip.style.display='none'});
  e.addEventListener('click',function(ev){ev.stopPropagation();info.innerHTML='';var b=el('b',{},0);info.appendChild(document.createElement('b')).textContent=g[2]||g[1];
   info.appendChild(document.createElement('br'));info.appendChild(document.createTextNode(g[0]+' · Gesetzesnummer '+g[1]+' · '+fmt(g[3])+' geltende Dokumente im RIS · im Modell: '+(c?g[4]+' ('+(g[5]||'')+')':'nichts')+' · '));
   var a=document.createElement('a');a.href=rislink(g);a.textContent='Gesetz im RIS';a.target='_blank';a.rel='noopener';info.appendChild(a)});
  svg.appendChild(e);
  if((c||tr_)||(r[2]*r[3]>(gross?3200:5200))){var f=gross?12:10;if(r[2]>46&&r[3]>f+3){var t=kurz(c&&g[5]?g[5]:g[2],r[2]-4,f);if(t)svg.appendChild(el('text',{x:(r[0]+3).toFixed(1),y:(r[1]+f).toFixed(1),'font-size':f,'font-weight':c?700:400,'class':c?'':'sub'},t))}}});
 svg.appendChild(el('rect',{'class':'zg',x:x,y:y,width:w,height:h}));
 if(top)svg.appendChild(el('text',{x:x+4,y:y+11.5,'font-size':12,'font-weight':700},kn+' · '+fmt(sum(l))+' Dokumente'));
 var rr=svg.lastChild;
}
function neu(){while(svg.firstChild)svg.removeChild(svg.firstChild);q=such.value.trim().toLowerCase();tip.style.display='none';
 if(fokus){zeichneKreis(fokus,6,6,W-12,H-12,true);zur.hidden=false;pfad.textContent=fokus+' · '+fmt(sum(kreise[fokus]))+' Dokumente, '+cov(kreise[fokus])+' im Modell'}
 else{zur.hidden=true;pfad.textContent='Gesamtbild';var z=squarify(reihe.map(function(k){return sum(kreise[k])}),6,6,W-12,H-12);
  reihe.forEach(function(k,i){var r=z[i];zeichneKreis(k,r[0],r[1],r[2],r[3],false);
   var s=el('rect',{x:r[0],y:r[1],width:r[2],height:r[3],fill:'transparent',style:'cursor:zoom-in'});s.addEventListener('click',function(){fokus=k;neu()});
   var c=el('rect',{x:r[0],y:r[1],width:r[2],height:15,fill:'transparent',style:'cursor:zoom-in'});c.addEventListener('click',function(){fokus=k;neu()});svg.appendChild(c)})}
 var n=0;if(q)G.forEach(function(g){if((g[2]+' '+g[5]).toLowerCase().indexOf(q)>=0)n++});tr.textContent=q?n+' Treffer (rot umrandet)':''}
zur.addEventListener('click',function(){fokus=null;neu()});such.addEventListener('input',neu);
svg.addEventListener('click',function(ev){if(!fokus)return});
var tot=sum(G),cv=cov(G),mg=G.filter(function(g){return g[4]>0}).length;
document.getElementById('uk-info').insertAdjacentHTML('afterend','<p><b>Im Modell: '+fmt(cv)+' von '+fmt(tot)+' Dokumenten ('+(100*cv/tot).toFixed(2).replace('.',',')+' %) in '+mg+' von '+fmt(G.length)+' Gesetzen.</b> Stand RIS '+D.stand+'. Umfang, nicht Qualität.</p>');
neu()})();
</script>
</div>"""


def interaktiv(umfang: dict, stand: dict) -> str:
    """Block für die Webseite: Treemap mit Hover, Klick-Zoom und Suche, in reinem HTML/JS ohne Fremdbibliothek."""
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    deckung, namen, _ = abgedeckt(stand, vorhanden)
    zeilen = [[g["kreis"], g["gesetzesnummer"], (g["titel"] or "")[:110], g["dokumente"],
               deckung.get((g["kreis"], g["gesetzesnummer"]), 0), namen.get((g["kreis"], g["gesetzesnummer"]), "")]
              for g in gesetze]
    daten = json.dumps({"stand": umfang.get("stand"), "gesetze": zeilen}, ensure_ascii=False, separators=(",", ":"))
    return SEITE_HTML.replace("__DATEN__", daten.replace("</", "<\\/"))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--umfang", default=str(ROOT / "site" / "umfang.json"))
    ap.add_argument("--stand", default=str(ROOT / "stand.json"))
    ap.add_argument("--aus", default=str(ROOT / "site" / "umfang.svg"))
    a = ap.parse_args()
    svg = zeichnen(json.loads(Path(a.umfang).read_text(encoding="utf-8")), json.loads(Path(a.stand).read_text(encoding="utf-8")))
    Path(a.aus).write_text(svg, encoding="utf-8")
    print(f"{a.aus}: {len(svg) // 1024} KiB")
    return 0


if __name__ == "__main__":
    sys.exit(main())
