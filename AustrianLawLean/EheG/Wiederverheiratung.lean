import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiederverheiratung nach einer Todeserklärung (§§ 43, 44 EheG)

Quelle: Ehegesetz, Gesetzesnummer 10001871, RIS, Fassung vom 12. Dezember 2026, CC BY 4.0.

* **§ 43 EheG** (`NOR12024779`): „(1) Geht ein Ehegatte, nachdem der andere Ehegatte für tot erklärt worden ist, eine
  neue Ehe ein, so ist die neue Ehe nicht deshalb nichtig, weil der für tot erklärte Ehegatte noch lebt, es sei denn,
  daß beide Ehegatten bei der Eheschließung wissen, daß er die Todeserklärung überlebt hat. (2) Mit der Schließung der
  neuen Ehe wird die frühere Ehe aufgelöst. Sie bleibt auch dann aufgelöst, wenn die Todeserklärung aufgehoben wird.“
* **§ 44 EheG** (`NOR12024781`): „(1) Lebt der für tot erklärte Ehegatte noch, so kann sein früherer Ehegatte die
  Aufhebung der neuen Ehe begehren, es sei denn, daß er bei der Eheschließung wußte, daß der für tot erklärte Ehegatte
  die Todeserklärung überlebt hat. (2) Macht der frühere Ehegatte von dem ihm nach Abs. 1 zustehenden Recht Gebrauch und
  wird die neue Ehe aufgehoben, so kann er zu Lebzeiten seines Ehegatten aus der früheren Ehe eine neue Ehe nur mit
  diesem eingehen. Im übrigen bestimmen sich die Folgen der Aufhebung nach § 42.“
* **§ 24 EheG** (`NOR40112790`): „Eine Ehe ist nichtig, wenn ein Teil zur Zeit ihrer Schließung mit einer dritten Person
  in gültiger Ehe oder eingetragener Partnerschaft lebte.“

Die Todeserklärung selbst: `TEG/Verschollenheit.lean`; die eingetragene Partnerschaft wird nach § 13 Abs 1 EPG
schon durch den Tod oder die Todeserklärung aufgelöst (`EPG/Aufloesung.lean`).

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `EheG §43` (5 Treffer, Rechtssätze mit Text).

* **OGH RS0056361** (3Ob143/49; `ECLI:AT:OGH0002:1949:RS0056361`): »Unter "Todeserklärung" im Sinne der §§ 43 und 104
  EheG ist auch die "Beweisführung des Todes" gemäß dem § 10 des Gesetz vom 16.02.1883, RGBl 1883/20 (TEG) (nunmehr § 21
  TEG 1950) zu verstehen.« Im Modell: `rs0056361_beweisfuehrung_gleich`.
* **OGH RS0056367** (3Ob177/49; `ECLI:AT:OGH0002:1949:RS0056367`): »Die Vorschrift des § 43 Abs 2 Satz 1 EheG gilt nur
  für jene Fälle, in welchen die Todeserklärung des ersten Ehegatten wieder aufgehoben wurde.« Im Entscheidungstext
  (RIS, am 12. 12. 2026 gelesen) ist die Ehe schon durch die Todeserklärung selbst aufgelöst. Im Modell: Ohne Aufhebung der
  Todeserklärung gilt Satz 1 nach dem Rechtssatz nicht, die frühere Ehe ist aber nach dem Entscheidungstext durch die
  Todeserklärung aufgelöst; `fruehereEheAufgeloest` gibt `ja` aus, den Zeitpunkt lässt `aufloesung` offen
  (`fruehere_ehe_bleibt_aufgeloest`, `aufloesung_ohne_aufhebung_tag_offen`). Der Entscheidungstext sagt nicht, ob der für tot
  Erklärte lebte; die Übertragung auf den lebenden Erklärten ist die Lesart des Modells (siehe Spannungen).
* **OGH RS0048144** (3Ob190/49 und weitere; `ECLI:AT:OGH0002:1949:RS0048144`, Normen `ABGB §155; EheG §43; EheG
  §104`): zur Abstammung von Kindern der Ehegattin eines für tot Erklärten (Quelle; nicht modelliert).

## Spannungen

### Der Wortlaut des § 43 Abs 2 Satz 1 EheG kennt die Aufhebung der Todeserklärung nicht als Voraussetzung, der OGH verlangt sie, und löst die Ehe zu einem anderen Zeitpunkt auf
**Art:** Einschränkung

**Wortlaut:** § 43 Abs 2 Satz 1 EheG: „Mit der Schließung der neuen Ehe wird die frühere Ehe aufgelöst.“ (`NOR12024779`); Satz 2: „Sie bleibt auch dann aufgelöst, wenn die Todeserklärung aufgehoben wird.“

**Rechtsprechung:** OGH 3Ob177/49, 8. 6. 1949, RS0056367 (`ECLI:AT:OGH0002:1949:RS0056367`): »Die Vorschrift des § 43 Abs 2 Satz 1 EheG gilt nur für jene Fälle, in welchen die Todeserklärung des ersten Ehegatten wieder aufgehoben wurde.« Im Entscheidungstext (`JJT_19490608_OGH0002_0030OB00177_4900000_000`, RIS, 12. 12. 2026) heißt es, die Ehe sei »mit dem Tage, den [der für tot Erklärte] zufolge des Erkenntnisses […] über die Todeserklärung […] nicht mehr überlebt hat, aufgelöst worden«; die Bestimmung des Abs 2, dass die frühere Ehe mit der Abschließung einer neuen Ehe aufgelöst sei, beziehe sich »offenbar nur auf jene Fälle, in welchen die Todeserklärung des ersten Ehegatten durch einen gerichtlichen Beschluß wieder aufgehoben wurde«.

**Modell:** Beide Wege führen dazu, dass die frühere Ehe aufgelöst ist: nach dem Wortlaut mit der Schließung der neuen Ehe, nach dem Entscheidungstext schon durch die Todeserklärung mit dem Tag, den der für tot Erklärte nicht mehr überlebt hat (Todestag der Todeserklärung, § 9 Abs 1 TEG). Offen ist nur der **Zeitpunkt**. Lebt der für tot Erklärte, ist die Todeserklärung nicht aufgehoben und wussten nicht beide Ehegatten der neuen Ehe, dass er lebt, gibt `fruehereEheAufgeloest` daher `ja` aus (`fruehere_ehe_bleibt_aufgeloest`, `Faelle.Verschollen.fall_ehen_ohne_aufhebung`), und `aufloesung` nennt beide Tage als Lesarten (`Lesart.todestag` nach 3Ob177/49, `Lesart.eheschliessung` nach dem Wortlaut) und lässt den Tag offen, wo sie verschieden ausgehen (`aufloesung_ohne_aufhebung_tag_offen`). Das Modell weicht damit vom Rechtssatz allein ab, nicht vom Entscheidungstext, soweit dieser reicht. **Eigene Lesart (Analogie):** Der Entscheidungstext sagt nicht, ob der für tot Erklärte tatsächlich noch lebte, und die Vermutung des § 9 Abs 1 TEG ist widerleglich (RS0075752). Dass die Todeserklärung die frühere Ehe auch dann auflöst, wenn er lebt und die Todeserklärung nicht aufgehoben ist, überträgt das Modell auf diesen Fall; dafür spricht die Systematik: Die neue Ehe besteht nach § 43 Abs 1 und § 44 Abs 1 EheG auch bei lebendem Erklärten, und § 8 EheG (Doppelehe) setzt voraus, dass die frühere Ehe aufgelöst ist; eine Entscheidung dazu gibt es nicht (Issue #908, für den Zeitpunkt und den Fall „beide wussten“ weiter offen). In beiden Lesarten ist die frühere Ehe spätestens mit der Schließung der neuen aufgelöst, sofern der Todestag nicht nach der Eheschließung liegt (`aufloesung_spaetestens_eheschliessung`). Neuere Rechtsprechung zu § 43 Abs 2 EheG gibt es im RIS nicht (Abfrage `EheG §43` am 12. 12. 2026: fünf Rechtssätze; zur Frage äußert sich nur RS0056367).

## Befunde

* **Wissen wirkt in §§ 43 und 44 verschieden (`wissen_tabelle`, `wusste_allein_kein_aufhebungsrecht`):** Wusste nur der
  wiederverheiratete Ehegatte, dass der für tot Erklärte lebt, ist die neue Ehe nach § 43 Abs 1 nicht deshalb nichtig
  (dafür müssten „beide“ es wissen), er kann sie aber nach § 44 Abs 1 nicht aufheben lassen. Wusste er es nicht, ist die
  neue Ehe geschützt und er kann ihre Aufhebung begehren, gleich was der neue Ehegatte wusste.
* **Die frühere Ehe ist aufgelöst, wenn nicht beide wussten, der Zeitpunkt ist offen
  (`fruehere_ehe_bleibt_aufgeloest`, `aufloesung_ohne_aufhebung_tag_offen`):** § 43 Abs 2; die frühere Ehe ist mit der Schließung der
  neuen aufgelöst und bleibt es nach der Aufhebung der Todeserklärung. Gilt Satz 1 nach RS0056367 nur bei Aufhebung, so löst
  nach dem Entscheidungstext schon die Todeserklärung die Ehe auf; das Modell gibt in beiden Fällen `ja` aus. Bei
  nicht aufgehobener Todeserklärung und lebendem Erklärten ist der **Zeitpunkt** offen (`Lesart.todestag`: der Tag, den der
  Erklärte nicht mehr überlebt hat, nach 3Ob177/49; `Lesart.eheschliessung`: der Tag der Eheschließung, nach dem Wortlaut); ist
  die Todeserklärung aufgehoben, gilt Satz 1 und damit der Tag der Eheschließung. Wussten beide Ehegatten der neuen Ehe, dass der für tot Erklärte lebt, sagt
  der Wortlaut des Abs 2 dasselbe; die Systematik spricht dagegen: § 43 Abs 1 nimmt diesen Fall vom Schutz aus, und
  Nichtigkeit wegen Doppelehe setzt nach § 24 voraus, dass die frühere Ehe bei der Schließung der neuen noch
  „gültig“ war. Löste die neue Ehe die frühere auch dann auf, liefe die Ausnahme in Abs 1 leer. Das Modell gibt dort
  `offen` aus (Lesart; Rechtsprechung dazu nicht gesucht); auch die Todeserklärung selbst löst die Ehe nach dem
  Entscheidungstext auf, ob das auch dann gilt, ist nicht entschieden (`aufloesungOffen`).
* **Nach der Aufhebung nur der frühere Ehegatte (`nach_aufhebung_nur_frueherer`):** Zu Lebzeiten des für tot Erklärten
  ist nach § 44 Abs 2 eine neue Ehe nur mit ihm möglich; danach mit jedem (im Rahmen der übrigen Ehehindernisse, nicht
  modelliert).

## Nicht modelliert

* Was die Todeserklärung allein (vor einer neuen Ehe) für die frühere Ehe bedeutet: Die §§ 43 f regeln das nicht
  ausdrücklich; nach dem Entscheidungstext zu RS0056367 löst die Todeserklärung die Ehe selbst auf (siehe Spannungen); das Modell
  nutzt das nur für den Zeitpunkt nach einer neuen Ehe. Ob die frühere Ehe aufgelöst ist, wenn beide Ehegatten der neuen Ehe wussten, dass der für tot Erklärte
  lebt: offen (siehe Befunde). Der vermutete Todestag ist Eingabe (`TEG.Todeszeitpunkt.todestag`); seine Widerlegung (RS0075752) ist nicht modelliert.
* `Lage.fuerTotErklaerterLebt` ist ein Wert für zwei Zeitpunkte: § 43 Abs 1 meint die Eheschließung, § 44 Abs 1 das
  Begehren der Aufhebung. Stirbt der für tot Erklärte nach der neuen Eheschließung, gehen sie auseinander (nicht
  modelliert).
* Die Nichtigkeit der neuen Ehe nach den allgemeinen Regeln (Doppelehe), wenn beide wussten (`NeueEhe.nichtGeschuetzt`
  heißt nur: § 43 Abs 1 schützt nicht); die Folgen der Aufhebung nach § 42, § 104 EheG, Fristen der Aufhebungsklage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 43, 44 EheG, OGH RS0056361 | `wissen_tabelle`, `wusste_allein_kein_aufhebungsrecht`, `fruehere_ehe_bleibt_aufgeloest`, `aufloesung_ohne_aufhebung_tag_offen`, `tagOffen_gdw`

namespace AustrianLawLean.EheG.Wiederverheiratung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Worauf die Annahme des Todes beruht (RS0056361: beides ist „Todeserklärung“ im Sinn des § 43). -/
inductive Grundlage where
  /-- Todeserklärung nach §§ 2 bis 7 TEG. -/
  | todeserklaerung
  /-- Beweisführung des Todes nach § 21 TEG. -/
  | beweisfuehrungDesTodes
  deriving DecidableEq, Repr

/-- Die Lage nach der Wiederverheiratung. Alle Felder sind Tatsachen, ohne Voreinstellung. -/
structure Lage where
  /-- Todeserklärung oder Beweisführung des Todes. -/
  grundlage : Grundlage
  /-- Der für tot erklärte Ehegatte lebt noch. -/
  fuerTotErklaerterLebt : Bool
  /-- Der wiederverheiratete (frühere) Ehegatte wusste bei der Eheschließung, dass der für tot Erklärte die
      Todeserklärung überlebt hat. -/
  wiederverheirateterWusste : Bool
  /-- Der neue Ehegatte wusste es bei der Eheschließung. -/
  neuerEhegatteWusste : Bool
  deriving DecidableEq, Repr

/-- Was § 43 Abs 1 EheG zur neuen Ehe sagt. -/
inductive NeueEhe where
  /-- Der für tot Erklärte lebt nicht: Die Frage der Doppelehe stellt sich nicht. -/
  | keinFall
  /-- Die neue Ehe ist nicht deshalb nichtig, weil der für tot Erklärte lebt. -/
  | nichtNichtigDeshalb
  /-- Beide wussten es: § 43 Abs 1 schützt die neue Ehe nicht (ob sie nichtig ist, regeln andere Bestimmungen, nicht
      modelliert). -/
  | nichtGeschuetzt
  deriving DecidableEq, Repr

/-- § 43 Abs 1 EheG. -/
def neueEhe (l : Lage) : NeueEhe :=
  if !l.fuerTotErklaerterLebt then .keinFall
  else if l.wiederverheirateterWusste && l.neuerEhegatteWusste then .nichtGeschuetzt
  else .nichtNichtigDeshalb

/-- § 43 Abs 2 EheG: Die frühere Ehe ist mit der Schließung der neuen aufgelöst und bleibt es, auch wenn die
    Todeserklärung aufgehoben wird. Sie ist es auch bei nicht aufgehobener Todeserklärung: Nach RS0056367 gilt Satz 1 zwar
    nur bei Aufhebung, nach dem Entscheidungstext 3Ob177/49 ist die Ehe aber schon durch die Todeserklärung aufgelöst; offen
    ist dort nur der Zeitpunkt (`aufloesung`). Dass das auch bei lebendem Erklärten gilt, ist die Lesart des Modells (Spannungen). Wussten beide Ehegatten der neuen Ehe, dass der für tot Erklärte lebt, ist das
    Ergebnis offen (Wortlaut gegen Systematik mit § 43 Abs 1 und § 24, Lesart). Ist er tatsächlich tot, ist die Ehe
    aufgelöst. Ob die Todeserklärung aufgehoben ist, ändert daran nichts (es entscheidet nur über den Zeitpunkt). -/
def fruehereEheAufgeloest (l : Lage) : Wertung :=
  if l.fuerTotErklaerterLebt && l.wiederverheirateterWusste && l.neuerEhegatteWusste then .offen
  else .ja

/-- Die zwei Lesarten für den Tag, an dem die frühere Ehe aufgelöst ist, solange die Todeserklärung nicht aufgehoben ist. -/
inductive Lesart where
  /-- 3Ob177/49: Die Todeserklärung löst die Ehe mit dem Tag auf, den der für tot Erklärte nicht mehr überlebt hat. -/
  | todestag
  /-- Wortlaut § 43 Abs 2 Satz 1: Die Ehe wird mit der Schließung der neuen Ehe aufgelöst. -/
  | eheschliessung
  deriving DecidableEq, Repr

/-- Der Tag der Auflösung der früheren Ehe nach einer Lesart (nur sinnvoll, wenn die Ehe aufgelöst ist, also
    `fruehereEheAufgeloest l = .ja`). Ist der für tot Erklärte tot, endet die Ehe mit dem Todestag. Lebt er und ist die
    Todeserklärung aufgehoben, gilt Satz 1 (RS0056367): der Tag der Eheschließung. Lebt er und ist sie nicht aufgehoben,
    gilt die Lesart. `todestag` ist der Tag, den die Todeserklärung als Todestag feststellt (§ 9 Abs 1 TEG),
    `eheschliessung` der Tag der Schließung der neuen Ehe. -/
def aufloesungstag (lesart : Lesart) (l : Lage) (todeserklaerungAufgehoben : Bool) (todestag eheschliessung : Datum) :
    Datum :=
  if !l.fuerTotErklaerterLebt then todestag
  else if todeserklaerungAufgehoben then eheschliessung
  else match lesart with
    | .todestag => todestag
    | .eheschliessung => eheschliessung

/-- Wann die frühere Ehe aufgelöst ist. -/
inductive Aufloesung where
  /-- Aufgelöst an diesem Tag; beide Lesarten nennen denselben Tag. -/
  | am (tag : Datum)
  /-- Aufgelöst, der Tag ist offen: `todestag` (3Ob177/49) und `eheschliessung` (Wortlaut) sind verschieden. -/
  | tagOffen (todestag eheschliessung : Datum)
  /-- Ob die frühere Ehe aufgelöst ist, ist offen (`fruehereEheAufgeloest l = .offen`). -/
  | aufloesungOffen
  deriving DecidableEq, Repr

/-- § 43 Abs 2 EheG mit RS0056367: Ob und wann ist die frühere Ehe aufgelöst? Offen, wo die Auflösung selbst offen ist; sonst
    der Tag, wenn beide Lesarten ihn gleich nennen, sonst „Tag offen“. -/
def aufloesung (l : Lage) (todeserklaerungAufgehoben : Bool) (todestag eheschliessung : Datum) : Aufloesung :=
  if fruehereEheAufgeloest l = .offen then .aufloesungOffen
  else
    let t := aufloesungstag .todestag l todeserklaerungAufgehoben todestag eheschliessung
    let e := aufloesungstag .eheschliessung l todeserklaerungAufgehoben todestag eheschliessung
    if t = e then .am t else .tagOffen t e

/-- § 44 Abs 1 EheG: Kann der frühere (wiederverheiratete) Ehegatte die Aufhebung der neuen Ehe begehren? -/
def aufhebungBegehrbar (l : Lage) : Bool := l.fuerTotErklaerterLebt && !l.wiederverheirateterWusste

/-- § 44 Abs 2 EheG: Nach der Aufhebung der neuen Ehe kann der frühere Ehegatte zu Lebzeiten des für tot Erklärten eine
    neue Ehe nur mit diesem eingehen (`mitFrueherem`); ist dieser gestorben, steht § 44 Abs 2 nicht entgegen. -/
def neueEheNachAufhebungMoeglich (fuerTotErklaerterLebt mitFrueherem : Bool) : Bool :=
  !fuerTotErklaerterLebt || mitFrueherem

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (Wissen, alle Fälle):** Für alle Belegungen, wenn der für tot Erklärte lebt: § 43 Abs 1 schützt die neue Ehe
    genau dann nicht, wenn beide wussten; § 44 Abs 1 gibt das Aufhebungsrecht genau dann, wenn der wiederverheiratete
    Ehegatte nicht wusste. -/
theorem wissen_tabelle (g : Grundlage) (w n : Bool) :
    neueEhe ⟨g, true, w, n⟩ = (if w && n then .nichtGeschuetzt else .nichtNichtigDeshalb) ∧
    aufhebungBegehrbar ⟨g, true, w, n⟩ = !w := by
  cases w <;> cases n <;> exact ⟨rfl, rfl⟩

/-- **Satz (nur der Wiederverheiratete wusste):** Die neue Ehe ist nicht deshalb nichtig, aber er kann ihre Aufhebung
    nicht begehren. -/
theorem wusste_allein_kein_aufhebungsrecht (g : Grundlage) :
    neueEhe ⟨g, true, true, false⟩ = .nichtNichtigDeshalb ∧ aufhebungBegehrbar ⟨g, true, true, false⟩ = false := by
  cases g <;> decide

/-- **Beispiel (jeder Ausgang von `neueEhe`):** Lebt der für tot Erklärte nicht: kein Fall; beide wussten: nicht
    geschützt; keiner wusste: nicht nichtig und Aufhebung begehrbar. -/
theorem neueEhe_beispiele :
    neueEhe ⟨.todeserklaerung, false, true, true⟩ = .keinFall ∧
    neueEhe ⟨.todeserklaerung, true, true, true⟩ = .nichtGeschuetzt ∧
    neueEhe ⟨.todeserklaerung, true, false, false⟩ = .nichtNichtigDeshalb ∧
    aufhebungBegehrbar ⟨.todeserklaerung, true, false, true⟩ = true ∧
    aufhebungBegehrbar ⟨.todeserklaerung, false, false, false⟩ = false := by
  decide

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (§ 43 Abs 2 mit RS0056367):** Für jede Lage, in der nicht beide Ehegatten der neuen Ehe vom Überleben
    wussten, ist die frühere Ehe aufgelöst (`ja`), gleich ob die Todeserklärung aufgehoben ist; wussten beide und lebt der
    für tot Erklärte, ist es offen. -/
theorem fruehere_ehe_bleibt_aufgeloest (l : Lage)
    (h : (l.fuerTotErklaerterLebt && l.wiederverheirateterWusste && l.neuerEhegatteWusste) = false) :
    fruehereEheAufgeloest l = .ja ∧ fruehereEheAufgeloest ⟨l.grundlage, true, true, true⟩ = .offen := by
  simp [fruehereEheAufgeloest, h]

/-- **Satz (Auflösung ohne Aufhebung der Todeserklärung, Zeitpunkt offen; Beispiel zu RS0056367):** Der für tot Erklärte lebt, die
    Todeserklärung ist nicht aufgehoben, nicht beide Ehegatten der neuen Ehe wussten es: Die frühere Ehe ist aufgelöst; der
    Tag ist der Todestag der Todeserklärung (14. 2. 2026) oder der Tag der Eheschließung (1. 6. 2028), und das Modell lässt ihn
    offen. Sind beide Tage gleich, ist er bestimmt. -/
theorem aufloesung_ohne_aufhebung_tag_offen :
    fruehereEheAufgeloest ⟨.todeserklaerung, true, false, false⟩ = .ja ∧
    aufloesung ⟨.todeserklaerung, true, false, false⟩ false ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ =
      .tagOffen ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ ∧
    aufloesung ⟨.todeserklaerung, true, false, true⟩ false ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ =
      .tagOffen ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ ∧
    aufloesung ⟨.todeserklaerung, true, false, false⟩ false ⟨2028, 6, 1⟩ ⟨2028, 6, 1⟩ = .am ⟨2028, 6, 1⟩ := by
  decide

/-- **Satz (jeder andere Ausgang von `aufloesung`):** Ist die Todeserklärung aufgehoben, gilt Satz 1: aufgelöst mit der
    Eheschließung (1. 6. 2028), auch wenn beide Lesarten sonst auseinandergingen. Ist der für tot Erklärte tot, endet die Ehe
    mit dem Todestag. Wussten beide Ehegatten der neuen Ehe und lebt er, ist die Auflösung selbst offen, mit und ohne
    Aufhebung. -/
theorem aufloesung_beispiele :
    aufloesung ⟨.todeserklaerung, true, false, false⟩ true ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ = .am ⟨2028, 6, 1⟩ ∧
    aufloesung ⟨.todeserklaerung, false, false, false⟩ false ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ = .am ⟨2026, 2, 14⟩ ∧
    aufloesung ⟨.todeserklaerung, true, true, true⟩ false ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ = .aufloesungOffen ∧
    aufloesung ⟨.todeserklaerung, true, true, true⟩ true ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ = .aufloesungOffen := by
  decide

/-- **Satz (Auflösung offen genau dann, wenn die Auflösung selbst offen ist):** `aufloesungOffen` steht genau dann, wenn
    `fruehereEheAufgeloest` offen ist. Der Tag ist genau dann offen, wenn die Auflösung feststeht und die beiden Lesarten
    verschiedene Tage nennen (`tagOffen_gdw`). -/
theorem aufloesungOffen_gdw (l : Lage) (a : Bool) (t e : Datum) :
    aufloesung l a t e = .aufloesungOffen ↔ fruehereEheAufgeloest l = .offen := by
  unfold aufloesung
  split <;> simp_all <;> split <;> simp

/-- **Satz (Tag offen genau dann, wenn zwei Lesarten verschieden ausgehen):** Ist
    die Auflösung entschieden, ist der Tag genau dann offen, wenn die beiden Lesarten verschiedene Tage nennen; sonst ist
    er der gemeinsame Tag. Die Lesart ist hier die einzige offene Eingabe (die Funktion hat keine `Wertung` als Eingabe,
    daher kein `Monoton` im Sinn der Schnittstelle). -/
theorem tagOffen_gdw (l : Lage) (a : Bool) (t e : Datum) (h : fruehereEheAufgeloest l = .ja) :
    (aufloesung l a t e = .tagOffen (aufloesungstag .todestag l a t e) (aufloesungstag .eheschliessung l a t e) ↔
      aufloesungstag .todestag l a t e ≠ aufloesungstag .eheschliessung l a t e) ∧
    (aufloesungstag .todestag l a t e = aufloesungstag .eheschliessung l a t e →
      aufloesung l a t e = .am (aufloesungstag .todestag l a t e)) := by
  have h' : ¬ fruehereEheAufgeloest l = .offen := by rw [h]; decide
  unfold aufloesung
  simp only [h', ↓reduceIte]
  by_cases hg : aufloesungstag .todestag l a t e = aufloesungstag .eheschliessung l a t e
  · simp [hg]
  · simp [hg]

/-- **Satz (spätestens mit der Eheschließung):** Liegt der Todestag nicht nach der Eheschließung, ist die frühere Ehe in
    beiden Lesarten spätestens am Tag der Eheschließung aufgelöst: jeder Tag, den `aufloesung` nennt, liegt nicht nach ihr. -/
theorem aufloesung_spaetestens_eheschliessung (l : Lage) (a : Bool) (t e : Datum) (h : Datum.le t e = true) :
    (∀ d, aufloesung l a t e = .am d → Datum.le d e = true) ∧
    (∀ d1 d2, aufloesung l a t e = .tagOffen d1 d2 → Datum.le d1 e = true ∧ Datum.le d2 e = true) := by
  have hl : Datum.le e e = true := by
    simp [Datum.le]
  have key : ∀ lesart, Datum.le (aufloesungstag lesart l a t e) e = true := by
    intro lesart
    unfold aufloesungstag
    cases lesart <;> split <;> try assumption
    all_goals (split <;> try assumption)
    all_goals (split <;> assumption)
  unfold aufloesung
  split
  · simp
  · refine ⟨?_, ?_⟩
    · intro d hd
      dsimp only at hd
      split at hd
      · simp at hd; subst hd; exact key .todestag
      · simp at hd
    · intro d1 d2 hd
      dsimp only at hd
      split at hd
      · simp at hd
      · simp at hd; obtain ⟨rfl, rfl⟩ := hd; exact ⟨key .todestag, key .eheschliessung⟩

/-- **Satz (§ 44 Abs 2):** Zu Lebzeiten des für tot Erklärten nur mit ihm, danach ohne diese Schranke. -/
theorem nach_aufhebung_nur_frueherer :
    neueEheNachAufhebungMoeglich true false = false ∧ neueEheNachAufhebungMoeglich true true = true ∧
    neueEheNachAufhebungMoeglich false false = true := by
  decide

/-- **Satz (RS0056361, ausgewiesen):** Der Satz folgt unmittelbar aus den Definitionen (`Lage.grundlage` geht in keine
    Rechtsfolge ein); er hält fest, dass das Modell dem Rechtssatz folgt. Für die Rechtsfolgen der §§ 43, 44 macht es keinen Unterschied, ob der Tod durch
    Todeserklärung oder durch Beweisführung des Todes angenommen wurde. -/
theorem rs0056361_beweisfuehrung_gleich (l b w n : Bool) :
    neueEhe ⟨.todeserklaerung, l, w, n⟩ = neueEhe ⟨.beweisfuehrungDesTodes, l, w, n⟩ ∧
    aufhebungBegehrbar ⟨.todeserklaerung, l, w, n⟩ = aufhebungBegehrbar ⟨.beweisfuehrungDesTodes, l, w, n⟩ ∧
    fruehereEheAufgeloest ⟨.todeserklaerung, l, w, n⟩ = fruehereEheAufgeloest ⟨.beweisfuehrungDesTodes, l, w, n⟩ ∧
    aufloesung ⟨.todeserklaerung, l, w, n⟩ b ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ =
      aufloesung ⟨.beweisfuehrungDesTodes, l, w, n⟩ b ⟨2026, 2, 14⟩ ⟨2028, 6, 1⟩ :=
  ⟨rfl, rfl, rfl, rfl⟩

end AustrianLawLean.EheG.Wiederverheiratung
