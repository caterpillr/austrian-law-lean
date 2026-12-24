import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Tiroler Straßengesetz: Abstände baulicher Anlagen von Straßen (§ 49 Abs 2 bis 5)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000250,
Stammfassung LGBl. Nr. 13/1989 (Gesetz vom 16. November 1988). Dokumentnummern der geltenden Fassung:
§ 2 `LTI40050623` (gültig ab 26. 3. 2024), § 49 `LTI40050630` (gültig ab 26. 3. 2024).

Zitate:
* **§ 49 Abs 1:** „Für die Abstände baulicher Anlagen von den Straßen im Bereich des Baulandes, von Sonderflächen und
  Vorbehaltsflächen sowie für Gebiete und Grundflächen im Freiland, für die ein Bebauungsplan besteht, gilt die Tiroler
  Bauordnung 2022.“
* **§ 49 Abs 2 (Auszug):** „Abweichend vom Abs. 1 müssen – unbeschadet des Abs. 4 – oberirdische bauliche Anlagen von Landesstraßen B
  auf den als Freilandstraßen im Sinne des § 2 Abs. 1 Z 16 in Verbindung mit Z. 15 der Straßenverkehrsordnung 1960 geltenden Strecken
  mindestens 10 m entfernt sein. Außerhalb des im Abs. 1 genannten Bereiches müssen – unbeschadet der Abs. 4 und 5 – a) oberirdische
  bauliche Anlagen mit Ausnahme der Einfriedungen von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m, und
  b) unterirdische bauliche Anlagen von allen Landesstraßen mindestens 3 m entfernt sein.“
* **§ 49 Abs 3:** „Die Abstände nach Abs. 2 sind vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im
  Gelände eingeschnittenen Straßen von der oberen Kante der Einschnittsböschung, wenn weder ein Graben noch eine Böschung vorhanden ist,
  von der äußeren Begrenzungslinie des Straßenbanketts zu messen.“
* **§ 49 Abs 4:** „Der Straßenverwalter kann einem geringeren als dem im Abs. 2 festgelegten Abstand zustimmen, soweit dies mit den
  Schutzinteressen der Straße vereinbar ist. Bei Landesstraßen darf jedoch für Neu- und Zubauten von Gebäuden der Abstand von 5 m nicht
  unterschritten werden.“
* **§ 49 Abs 5:** „Für Einfriedungen hat die Behörde im Einzelfall auf Antrag des Straßenverwalters einen bestimmten Abstand von
  der Straße festzusetzen, soweit die Schutzinteressen der Straße dies erfordern. Bei Landesstraßen darf der Abstand für
  Einfriedungen höchstens mit 10 m, bei den übrigen Straßen höchstens mit 5 m festgesetzt werden.“
* **§ 49 Abs 6:** „Wird eine bauliche Anlage in einem geringeren als dem im Abs. 2 lit. a oder b oder nach Abs. 4 festgelegten Abstand
  errichtet oder durch einen Zubau vergrößert, so hat die Behörde auf Antrag des Straßenverwalters dem Eigentümer der baulichen Anlage
  die sofortige Beseitigung der baulichen Anlage bzw. des Zubaues aufzutragen.“
* **§ 49 Abs 7 Satz 1:** „Wird eine Einfriedung in einem geringeren als dem nach Abs. 5 festgesetzten Abstand errichtet, so hat die Behörde auf Antrag des
  Straßenverwalters dem Eigentümer der Einfriedung deren sofortige Beseitigung aufzutragen.“
* **§ 2 Abs 9:** „Schutzinteressen der Straße sind: a) die Sicherung der möglichst gefahrlosen Benützbarkeit der Straße im Rahmen des Gemeingebrauches,
  b) die Sicherung des ordnungsgemäßen Bestandes und Erhaltungszustandes der Straße, c) die Sicherung der Möglichkeit der zweckmäßigen und wirtschaftlichen Durchführung
  der erforderlichen Erhaltungsarbeiten an der Straße, d) die Sicherung der Möglichkeit des erforderlichen Ausbaues der Straße, e) die Sicherung der Leichtigkeit und
  Flüssigkeit des Verkehrs und die Wahrung des Straßenbildes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Tirol.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 17. 12. 2026 (VwGH; Lvwg und Vfgh nicht abgefragt) mit dem RIS-Kürzel `LStG Tir`: `python3 tools/ris.py judikatur "LStG Tir §49" --gericht Vwgh` ergibt sechs Rechtssätze (in `stand/`
gesichtet). Die frühere Wortsuche `Tiroler Straßengesetz Abstand` (16. 12. 2026, 19 Treffer) wurde nur zu VwGH Ra 2021/06/0195 gelesen; er nennt § 49 nicht (der „Abstand“ dort betrifft die Belagsränder).

* **VwGH Ra 2016/06/0113, Rechtssatz L04 (ECLI:AT:VWGH:2018:RA2016060113.L04.1, 29. 11. 2018; zu § 49 Abs 5 und 7):** Die ex-tunc wirkende Aufhebung der Abstandsfestsetzung nach Abs 5 »hat zur Folge, dass es im Zeitpunkt der Erlassung des angefochtenen Erkenntnisses an einer rechtskräftigen Abstandsfestsetzung fehlt, auf die sich der erteilte Beseitigungsauftrag stützen könnte«.
  Einordnung: Ein Beseitigungsauftrag nach Abs 7 (Einfriedung) setzt eine rechtskräftige Festsetzung nach Abs 5 voraus. Das stützt, dass die Sanktion für Einfriedungen nur an Abs 5 und Abs 7 anknüpft; ob Abs 2 Satz 1 oder lit a Einfriedungen
  einen festen Abstand vorgibt, sagt der Rechtssatz nicht, die Lesarten zu Einfriedungen bleiben deshalb offen. Reichweite: Beseitigungsauftrag; die Fassung des Gesetzes im damaligen Verfahren ist nicht geprüft. Letzte Instanz.
* **VwGH 91/06/0185, Rechtssätze X01 und X02 (ECLI:AT:VWGH:1992:1991060185.X02, 13. 2. 1992) und VwGH 94/06/0212, Rechtssatz X01 (ECLI:AT:VWGH:1994:1994060212.X01):** Sie betreffen § 49 Abs 2 lit c in der damaligen Fassung (ein fester Abstand für Einfriedungen: X02 nennt
  »Einfriedungen, die nicht einen Mindestabstand von 2 m von allen Straßen einhalten«; X01 des Erkenntnisses 94/06/0212 den Bestandsschutz eines Zaunes). Die geltende Fassung hat keine lit c mehr; die Rechtssätze erg angen zu einer früheren Gliederung und werden nicht angewandt.
  Sie zeigen nur, dass die Fassung früher für Einfriedungen einen festen Abstand kannte; ein Schluss auf die heutige Fassung wäre Analogie und ist nicht gezogen.
* **VwGH 2001/06/0071 X01 und 2003/06/0084 X01:** Straßenrechtliche Vorschriften sind im Bauanzeigeverfahren der Tiroler Bauordnung nicht zu prüfen; für das Modell ohne Aussage.

Zu den modellierten Abständen nach Abs 2 bis 4 wurde keine Entscheidung gefunden („nicht gefunden“, nicht „gibt es nicht“). Alles Folgende stützt sich auf den Wortlaut.

## Befunde

* **Der Abstand hängt an der Straßenart und an der Anlage (`mindest_tabelle`):** Auf Landesstraßen B (Freilandstrecke) und L sind
  oberirdische bauliche Anlagen außer Einfriedungen 10 m entfernt zu halten, auf anderen Straßen und auf Landesstraßen B außerhalb von Freilandstrecken 5 m; unterirdische Anlagen auf allen
  Landesstraßen 3 m. Die Grenzen gehören
  zur Zone, die man einhalten muss („mindestens“ heißt Abstand ≥ Grenze; der Satz prüft je die Grenze und einen Zentimeter
  darunter). Abstände rechnet das Modell in ganzen Zentimetern. Ob eine Landesstraße B auf einer Freilandstrecke liegt (Freilandstraße im Sinn der StVO 1960), ist eine Eingabe (`Strasse.landesBFreilandstrecke`, `Strasse.landesBandereStrecke`).
* **Für Einfriedungen auf Landesstraßen L gibt es keine feste Grenze (`einfriedung_landes_l_einzelfall`):** Abs 2 lit a nimmt sie aus,
  Abs 5 lässt die Behörde einen Abstand im Einzelfall festsetzen (höchstens 10 m). Unter 10 m ist das Ergebnis `einzelfallNachAbs5`: Ein fester Abstand steht nicht im Gesetz, es kommt auf die Festsetzung an
  (das Modell kennt sie nicht); ab 10 m ist jeder Abstand eingehalten, den die Behörde nach Abs 5 festsetzen darf (‚ausreichend‘).
* **Einfriedungen an Landesstraßen B auf Freilandstrecken hängen ebenfalls an einer Lesart (`einfriedung_landes_b_lesart`):** Abs 2 Satz 1 nimmt
  Einfriedungen nicht aus und nennt nur Abs 4 („unbeschadet des Abs. 4“), was für 10 m spricht. Abs 5 Satz 2 begrenzt aber die
  Festsetzung für Einfriedungen „bei Landesstraßen“ auf höchstens 10 m, was neben einem festen Abstand von 10 m kaum Raum hätte, und
  Abs 6 knüpft die Beseitigung nur an „Abs. 2 lit. a oder b oder nach Abs. 4“, nicht an Satz 1; Abs 7 knüpft die Beseitigung einer Einfriedung an die Festsetzung nach Abs 5 (VwGH Ra 2016/06/0113 L04). Unter 10 m ist das Ergebnis
  `lesartOffen`, ab 10 m ‚ausreichend‘.
* **Einfriedungen an übrigen Straßen hängen an einer offenen Lesart (`einfriedung_uebrige_lesart`):** Abs 2 lit a lässt sich so
  lesen, dass nur Einfriedungen an Landesstraßen L ausgenommen sind (dann 5 m), oder so, dass Einfriedungen insgesamt ausgenommen
  sind und nur Abs 5 gilt („von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m“ als Abstandsangabe, und
  Abs 5 Satz 2 nennt für Einfriedungen dieselben Werte als Höchstgrenzen). Das Modell entscheidet nicht: Unter 5 m ist das
  Ergebnis `lesartOffen`, ab 5 m ‚ausreichend‘, weil dann beide Lesarten eingehalten sind. Dasselbe gilt für Landesstraßen B außerhalb von Freilandstrecken unter 5 m; zwischen 5 und 10 m
  bleibt dort wegen Abs 5 (höchstens 10 m an Landesstraßen) nur der Einzelfall (`einzelfallNachAbs5`).
* **Die Untergrenze der Zustimmung ist 5 m für Gebäude an Landesstraßen (`zustimmung_untergrenze_gebaeude`):** Der Straßenverwalter
  kann weniger zustimmen, aber nicht unter 5 m bei Neu- und Zubauten von Gebäuden an Landesstraßen. Bei anderen Anlagen und Straßen
  nennt der Wortlaut keine Untergrenze; das Modell liest das als Zustimmung ohne Untergrenze, auch bei Abstand 0 (Lesart, `zustimmung_ohne_untergrenze_lesart`). An einer Landesstraße B außerhalb von Freilandstrecken ist die Untergrenze (5 m) zugleich der Mindestabstand: dort bewirkt die Zustimmung nichts. Ob die Zustimmung erteilt ist, ist eine Tatsache (‚zustimmungErteilt‘);
  ob sie mit den Schutzinteressen vereinbar ist (Abs 4 Satz 1), ist eine Wertung je Schutzinteresse (§ 2 Abs 9 lit a bis e). `zustimmungZugelassen` gibt das Modell nur, wenn die Zustimmung erteilt ist und kein Schutzinteresse beeinträchtigt wird;
  eine erteilte, aber nicht gedeckte Zustimmung heißt `zustimmungNichtGedeckt` (ob sie dennoch wirkt, sagt das Modell nicht).
* **Offen in der Zustimmung nur, wo sie entscheidet (`pruefe_monoton_exakt`):** Bei festen Tatsachen ist `pruefe` in den Wertungen der Schutzinteressen monoton und exakt; offen in diesen Wertungen ist das Ergebnis nur bei erteilter
  Zustimmung zwischen Untergrenze und Mindestabstand. Daneben bleibt `lesartOffen` für die Einfriedungen (offene Lesart, unabhängig von den Wertungen); die Exaktheit betrifft nur die Wertungen, nicht die offene Lesart.
* **Im Bauland gilt grundsätzlich die Bauordnung (`bauland_nicht_modelliert`, `bauland_landes_b_freiland`):** Nach Abs 1 gilt dort die Tiroler Bauordnung 2022; Abs 2 Satz 1 („Abweichend vom
  Abs. 1“) regelt aber oberirdische bauliche Anlagen an Landesstraßen B auf Freilandstrecken auch dort. Für diesen Fall rechnet das Modell wie im Freiland (10 m, Zustimmung, Einfriedungen als offene Lesart); für alles andere im Bauland sagt es
  ‚im Bauland nicht modelliert‘.

## Nicht modelliert

* **Tiroler Bauordnung 2022 (Abs 1):** Abstände im Bauland, auf Sonder- und Vorbehaltsflächen und in Freilandgebieten mit
  Bebauungsplan; das Modell fasst all das unter `Lage.bauland`.
* **Ob eine Strecke als Freilandstraße gilt (StVO 1960):** Tatsache, die der Aufrufer über die Straßenart angibt; das Modell prüft die Strecke nicht.
* **Abs 8 (sinngemäße Geltung für Stellplätze, Aufschüttungen, ortsfeste Anlagen):** nicht modelliert.
* **Abs 5 (Festsetzung für Einfriedungen) und Abs 3 (Messpunkt):** Die Festsetzung im Einzelfall ist nicht modelliert, nur ihre
  Höchstgrenzen (Satz 2); das Modell nimmt den Abstand vom gemessenen Punkt (äußerer Rand von Graben, Böschungsfuß, obere Kante der Einschnittsböschung, zuletzt Bankett).
* **Abs 4 Satz 3 und 4 (schriftlich, Beschränkungen):** nicht modelliert.
* **Ob die Schutzinteressen beeinträchtigt werden:** Die fünf Wertungen sind Eingaben, das Modell prüft sie nicht; das Ermessen („kann … zustimmen“) steckt in der Tatsache ‚zustimmungErteilt‘.
* **Abs 6 (Beseitigung) und Abs 7 (Einfriedung):** nicht modelliert; das Modell beschreibt die Folge nicht. Dass Abs 6 Abs 2 Satz 1 nicht nennt, ist eine Wortlautfrage (siehe Befund zu Landesstraßen B).
* **§ 50 (Ablagerungen und Bäume an Straßen):** eigener Abstand von 5 m, in `TirStrG.Anrainer`.
-/

-- Modultabelle: §§ 2, 49 Tiroler Straßengesetz, VwGH Ra 2016/06/0113 | `mindest_tabelle`, `zustimmung_untergrenze_gebaeude`, `zustimmung_ohne_untergrenze_lesart`, `einfriedung_landes_l_einzelfall`, `einfriedung_landes_b_lesart`, `einfriedung_uebrige_lesart`, `pruefe_monoton_exakt`

namespace AustrianLawLean.TirStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Straßenart nach § 49 Abs 2. -/
inductive Strasse where
  /-- Landesstraße B auf einer Strecke, die als Freilandstraße im Sinn der StVO 1960 gilt (Abs 2 Satz 1). -/
  | landesBFreilandstrecke
  /-- Landesstraße B auf einer Strecke, die nicht als Freilandstraße gilt: Abs 2 Satz 1 gilt nicht, Satz 2 lit a nennt sie unter den ‚übrigen Straßen‘ (5 m). -/
  | landesBandereStrecke
  /-- Landesstraße L. -/
  | landesL
  /-- Andere öffentliche Straße. -/
  | andere
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 49 Abs 2 bis 4. -/
inductive Anlage where
  /-- Neu- oder Zubau eines Gebäudes, oberirdisch. -/
  | gebaeude
  /-- Sonstige oberirdische bauliche Anlage (ohne Einfriedung). -/
  | oberirdisch
  /-- Einfriedung (oberirdisch). -/
  | einfriedung
  /-- Unterirdische bauliche Anlage. -/
  | unterirdisch
  deriving DecidableEq, Repr

/-- Lage nach § 49 Abs 1. -/
inductive Lage where
  /-- Außerhalb des Bereichs nach Abs 1: kein Bauland, keine Sonder- oder Vorbehaltsfläche, kein Freiland mit Bebauungsplan. -/
  | freiland
  /-- Im Bereich nach Abs 1 (Bauland, Sonder- und Vorbehaltsflächen, Freiland mit Bebauungsplan): Tiroler Bauordnung 2022, nicht
      modelliert. Ausnahme: Abs 2 Satz 1 („Abweichend vom Abs. 1“) gilt für oberirdische bauliche Anlagen an Landesstraßen B auf Freilandstrecken auch hier, und das Modell rechnet es. -/
  | bauland
  deriving DecidableEq, Repr

/-- § 49 Abs 2: Mindestabstand in Zentimetern ohne Zustimmung (alle Abstände des Moduls sind ganze Zentimeter, gemessen nach
    Abs 3). `none`: der Wortlaut nennt für diese Kombination keine feste Grenze (Einfriedung: siehe `einfriedungErgebnis`; unterirdische Anlage an übrigen Straßen: lit b nennt nur Landesstraßen). -/
def mindestAbstand : Strasse → Anlage → Option Nat
  | .landesBFreilandstrecke, .einfriedung => none
  | .landesBFreilandstrecke, .unterirdisch => some 300
  | .landesBFreilandstrecke, _ => some 1000
  | .landesBandereStrecke, .einfriedung => none
  | .landesBandereStrecke, .unterirdisch => some 300
  | .landesBandereStrecke, _ => some 500
  | .landesL, .einfriedung => none
  | .landesL, .unterirdisch => some 300
  | .landesL, _ => some 1000
  | .andere, .einfriedung => none
  | .andere, .unterirdisch => none
  | .andere, _ => some 500

/-- Abweichung nach § 49 Abs 4: Untergrenze der Zustimmung des Straßenverwalters in Zentimetern (nur Neu- und Zubauten von
    Gebäuden an Landesstraßen). `none`: der Wortlaut nennt keine Untergrenze; dann gilt die Untergrenze 0 (Lesart, `zustimmung_ohne_untergrenze_lesart`). -/
def zustimmungUntergrenze : Strasse → Anlage → Option Nat
  | .landesBFreilandstrecke, .gebaeude => some 500
  | .landesBandereStrecke, .gebaeude => some 500
  | .landesL, .gebaeude => some 500
  | _, _ => none

/-- § 49 Abs 5 Satz 2: höchster Abstand in Zentimetern, den die Behörde für Einfriedungen festsetzen darf, „bei Landesstraßen …
    höchstens mit 10 m, bei den übrigen Straßen höchstens mit 5 m“. -/
def einfriedungHoechst : Strasse → Nat
  | .landesBFreilandstrecke => 1000
  | .landesBandereStrecke => 1000
  | .landesL => 1000
  | .andere => 500

/-- Schutzinteressen der Straße nach § 2 Abs 9 lit a bis e, eine Wertung je Schutzinteresse. Je `ja`: das Schutzinteresse wird beeinträchtigt, `nein`: nicht, `offen`: nicht entschieden. -/
structure Schutzinteressen where
  /-- lit a: Sicherung der möglichst gefahrlosen Benützbarkeit der Straße im Rahmen des Gemeingebrauches. -/
  gefahrloseBenuetzbarkeit : Wertung := .offen
  /-- lit b: Sicherung des ordnungsgemäßen Bestandes und Erhaltungszustandes der Straße. -/
  bestandUndErhaltungszustand : Wertung := .offen
  /-- lit c: Sicherung der Möglichkeit der zweckmäßigen und wirtschaftlichen Durchführung der erforderlichen Erhaltungsarbeiten. -/
  erhaltungsarbeiten : Wertung := .offen
  /-- lit d: Sicherung der Möglichkeit des erforderlichen Ausbaues der Straße. -/
  ausbau : Wertung := .offen
  /-- lit e: Sicherung der Leichtigkeit und Flüssigkeit des Verkehrs und Wahrung des Straßenbildes. -/
  leichtigkeitUndStrassenbild : Wertung := .offen
  deriving DecidableEq, Repr

/-- Muster: kein Schutzinteresse wird beeinträchtigt (alle `nein`); keine Voreinstellung, nur für Sätze und Beispiele. -/
def Schutzinteressen.alleNein : Schutzinteressen :=
  { gefahrloseBenuetzbarkeit := .nein, bestandUndErhaltungszustand := .nein, erhaltungsarbeiten := .nein, ausbau := .nein,
    leichtigkeitUndStrassenbild := .nein }

/-- Die fünf Wertungen als Belegung (Nummern 0 bis 4 in der Reihenfolge der Felder), für `Grundlagen.WertungSchnittstelle`. -/
def Schutzinteressen.belegung (r : Schutzinteressen) : Nat → Wertung
  | 0 => r.gefahrloseBenuetzbarkeit
  | 1 => r.bestandUndErhaltungszustand
  | 2 => r.erhaltungsarbeiten
  | 3 => r.ausbau
  | 4 => r.leichtigkeitUndStrassenbild
  | _ => .offen

/-- Kleene-„oder“ über die fünf Schutzinteressen (jedes kommt genau einmal vor). -/
def beeintraechtigtAusdruck : Ausdruck :=
  .oder (.var 0) (.oder (.var 1) (.oder (.var 2) (.oder (.var 3) (.var 4))))

/-- Wird ein Schutzinteresse der Straße beeinträchtigt? `ja`, sobald eines beeinträchtigt wird (auch wenn die übrigen offen sind), `nein`, wenn keines beeinträchtigt wird, sonst `offen`.
    Die Zustimmung ist mit den Schutzinteressen vereinbar (Abs 4 Satz 1), wenn keines beeinträchtigt wird. -/
def Schutzinteressen.beeintraechtigt (r : Schutzinteressen) : Wertung := beeintraechtigtAusdruck.wert r.belegung

/-- Der Ausdruck ist read-once: jede der fünf Wertungen kommt genau einmal vor. -/
theorem beeintraechtigt_einmalig : Einmalig beeintraechtigtAusdruck := by
  refine ⟨trivial, ⟨trivial, ⟨trivial, ⟨trivial, trivial, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
    (intro i hi; simp only [variablen, List.mem_singleton, List.mem_append] at hi ⊢; omega)

/-- Ergebnis für eine Anlage nach § 49 Abs 2 bis 5. -/
inductive Ergebnis where
  /-- Mindestabstand eingehalten (bei Einfriedungen ohne feste Grenze: kein nach Abs 5 zulässiger Abstand ist größer). -/
  | ausreichend
  /-- Unterschritten, nicht unter der Untergrenze, die Zustimmung des Straßenverwalters ist erteilt und mit den Schutzinteressen vereinbar (kein Schutzinteresse beeinträchtigt). -/
  | zustimmungZugelassen
  /-- Unterschritten, Zustimmung erteilt, aber ein Schutzinteresse wird beeinträchtigt: die Zustimmung ist von Abs 4 Satz 1 nicht gedeckt; ob sie dennoch wirkt, sagt das Modell nicht. -/
  | zustimmungNichtGedeckt
  /-- Unterschritten, ohne Zustimmung oder unter der Untergrenze: Verstoß gegen Abs 2; Abs 6 knüpft daran die Beseitigung auf
      Antrag des Straßenverwalters (das Modell rechnet die Folge nicht). -/
  | zuNah
  /-- Der Wortlaut nennt für diese Kombination keine feste Grenze (unterirdische Anlage an einer übrigen Straße: Abs 2 lit b nennt nur Landesstraßen). -/
  | nichtGeregelt
  /-- Einfriedung an einer Landesstraße (Abs 2 lit a nimmt sie aus): Ein fester Abstand steht nicht im Gesetz; Abs 5 lässt die Behörde im Einzelfall auf Antrag einen Abstand
      festsetzen (höchstens 10 m, an übrigen Straßen 5 m). Das Ergebnis hängt an dieser Festsetzung, die das Modell nicht kennt. -/
  | einzelfallNachAbs5
  /-- Einfriedung an einer Landesstraße B auf einer Freilandstrecke unter 10 m, an einer Landesstraße B außerhalb von Freilandstrecken oder an einer übrigen Straße unter 5 m: Ob Abs 2 sie mit
      einem festen Abstand erfasst oder nur Abs 5 gilt, ist eine offene Lesart (Dateikopf); das Modell entscheidet sie nicht. -/
  | lesartOffen
  /-- Im Bauland gilt die Tiroler Bauordnung; nicht modelliert. -/
  | imBaulandNichtModelliert
  /-- Unterschritten, Zustimmung erteilt, ob ein Schutzinteresse beeinträchtigt wird, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). `lesartOffen` hängt nicht an den Wertungen der
    Schutzinteressen und zählt hier als entschieden. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Einfriedungen nach Abs 2 und Abs 5: Ergebnis aus Straßenart und Abstand. Landesstraße L: unter 10 m Einzelfall nach Abs 5, ab 10 m ausreichend. Landesstraße B auf Freilandstrecke: unter 10 m eine offene Lesart
    (Abs 2 Satz 1 oder nur Abs 5). Landesstraße B außerhalb von Freilandstrecken: unter 5 m offene Lesart (lit a oder nur Abs 5), zwischen 5 und 10 m Einzelfall nach Abs 5, ab 10 m ausreichend.
    Übrige Straßen: unter 5 m offene Lesart, ab 5 m ausreichend (beide Lesarten eingehalten). -/
def einfriedungErgebnis (strasse : Strasse) (abstand : Nat) : Ergebnis :=
  match strasse with
  | .landesBFreilandstrecke => if decide (einfriedungHoechst strasse ≤ abstand) then .ausreichend else .lesartOffen
  | .landesL => if decide (einfriedungHoechst strasse ≤ abstand) then .ausreichend else .einzelfallNachAbs5
  | .landesBandereStrecke =>
    if decide (einfriedungHoechst strasse ≤ abstand) then .ausreichend
    else if decide (einfriedungHoechst .andere ≤ abstand) then .einzelfallNachAbs5
    else .lesartOffen
  | .andere => if decide (einfriedungHoechst strasse ≤ abstand) then .ausreichend else .lesartOffen

/-- § 49 Abs 2, 4 und 5 im Freiland ohne die Zustimmung: `some e` ist das Ergebnis, das schon aus Straße, Anlage und Abstand folgt;
    `none` heißt, der Mindestabstand ist unterschritten, die Untergrenze des Abs 4 nicht, und es kommt auf die Zustimmung an. -/
def freilandErgebnis (strasse : Strasse) (anlage : Anlage) (abstand : Nat) : Option Ergebnis :=
  match anlage with
  | .einfriedung => some (einfriedungErgebnis strasse abstand)
  | _ =>
    match mindestAbstand strasse anlage with
    | none => some .nichtGeregelt
    | some m =>
      if decide (m ≤ abstand) then some .ausreichend
      else if decide ((zustimmungUntergrenze strasse anlage).getD 0 ≤ abstand) then none
      else some .zuNah

/-- Gilt Abs 2 Satz 1 auch im Bereich nach Abs 1 („Abweichend vom Abs. 1“)? Für oberirdische bauliche Anlagen an Landesstraßen B auf Freilandstrecken. -/
def satz1GiltImBauland : Strasse → Anlage → Bool
  | .landesBFreilandstrecke, .unterirdisch => false
  | .landesBFreilandstrecke, _ => true
  | _, _ => false

/-- § 49 Abs 1, 2, 4 und 5 ohne die Zustimmung: `some e` ist das Ergebnis, das schon aus Lage, Straße, Anlage und Abstand folgt;
    `none` heißt, der Mindestabstand ist unterschritten, die Untergrenze des Abs 4 nicht, und es kommt auf die Zustimmung an. Im Bauland gilt nur Abs 2 Satz 1 (Landesstraße B, Freilandstrecke, oberirdisch). -/
def ohneZustimmung (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) : Option Ergebnis :=
  match lage with
  | .freiland => freilandErgebnis strasse anlage abstand
  | .bauland =>
    if satz1GiltImBauland strasse anlage then freilandErgebnis strasse anlage abstand else some .imBaulandNichtModelliert

/-- § 49 Abs 2 bis 5 mit der gebildeten Wertung ‚beeintraechtigt‘ (`ja`: ein Schutzinteresse der Straße wird beeinträchtigt). `zustimmungErteilt` ist eine Tatsache: Der Straßenverwalter hat dem geringeren
    Abstand zugestimmt. Die Zustimmung zählt nur, wo `ohneZustimmung` kein Ergebnis liefert; sie ist von Abs 4 Satz 1 gedeckt, wenn kein Schutzinteresse beeinträchtigt wird. -/
def pruefeW (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (zustimmungErteilt : Bool) (beeintraechtigt : Wertung) : Ergebnis :=
  match ohneZustimmung lage strasse anlage abstand with
  | some e => e
  | none =>
    if zustimmungErteilt then
      match beeintraechtigt with
      | nein => .zustimmungZugelassen
      | ja => .zustimmungNichtGedeckt
      | offen => .offen
    else .zuNah

/-- § 49 Abs 2 bis 5: eine Wertung je Schutzinteresse der Straße (§ 2 Abs 9 lit a bis e). -/
def pruefe (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (zustimmungErteilt : Bool) (s : Schutzinteressen) : Ergebnis :=
  pruefeW lage strasse anlage abstand zustimmungErteilt s.beeintraechtigt

/-! ## Sätze -/

/-- **Satz (Mindestabstand, § 49 Abs 2 lit a und b):** Auf Landesstraßen L oberirdisch 10 m, unterirdisch 3 m, auf Landesstraßen B
    (Freilandstrecke) oberirdisch 10 m, außerhalb von Freilandstrecken und auf anderen Straßen oberirdisch 5 m; je die Grenze und ein Zentimeter darunter. Unterschritten
    ist die Anlage ‚zu nah‘, wenn der Straßenverwalter nicht zustimmt (Abs 4). -/
theorem mindest_tabelle :
    pruefeW .freiland .landesL .oberirdisch 1000 false nein = .ausreichend ∧
      pruefeW .freiland .landesL .oberirdisch 999 false nein = .zuNah ∧
      pruefeW .freiland .landesL .unterirdisch 300 false nein = .ausreichend ∧
      pruefeW .freiland .landesL .unterirdisch 299 false nein = .zuNah ∧
      pruefeW .freiland .andere .oberirdisch 500 false nein = .ausreichend ∧
      pruefeW .freiland .andere .oberirdisch 499 false nein = .zuNah ∧
      pruefeW .freiland .landesBFreilandstrecke .oberirdisch 1000 false nein = .ausreichend ∧
      pruefeW .freiland .landesBFreilandstrecke .oberirdisch 999 false nein = .zuNah ∧
      pruefeW .freiland .landesBFreilandstrecke .unterirdisch 300 false nein = .ausreichend ∧
      pruefeW .freiland .landesBFreilandstrecke .unterirdisch 299 false nein = .zuNah ∧
      pruefeW .freiland .landesBandereStrecke .oberirdisch 500 false nein = .ausreichend ∧
      pruefeW .freiland .landesBandereStrecke .oberirdisch 499 false nein = .zuNah ∧
      pruefeW .freiland .landesBandereStrecke .unterirdisch 300 false nein = .ausreichend ∧
      pruefeW .freiland .landesBandereStrecke .unterirdisch 299 false nein = .zuNah := by
  decide

/-- **Satz (Landesstraße B außerhalb von Freilandstrecken):** Dort gilt Abs 2 Satz 1 nicht: ein Gebäude in 7 m Abstand ist ‚zu nah‘ an einer Landesstraße B auf einer Freilandstrecke (10 m), aber ausreichend
    an einer Landesstraße B außerhalb von Freilandstrecken (5 m, ‚übrige Straßen‘ nach lit a). -/
theorem landes_b_freilandstrecke_unterschied :
    pruefeW .freiland .landesBFreilandstrecke .gebaeude 700 false nein = .zuNah ∧
      pruefeW .freiland .landesBandereStrecke .gebaeude 700 false nein = .ausreichend := by
  decide

/-- **Satz (Untergrenze der Zustimmung, § 49 Abs 4):** Bei Gebäuden an Landesstraßen ist die Zustimmung bis 5 m zulässig, darunter
    nicht; erteilt, aber mit beeinträchtigtem Schutzinteresse, ist sie nicht gedeckt. An einer Landesstraße B außerhalb von Freilandstrecken
    fällt die Untergrenze (5 m) mit dem Mindestabstand (5 m, ‚übrige Straßen‘) zusammen: Dort verbessert eine Zustimmung nie etwas, jeder Abstand unter 5 m ist ‚zu nah‘. -/
theorem zustimmung_untergrenze_gebaeude :
    pruefeW .freiland .landesBFreilandstrecke .gebaeude 500 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .landesBFreilandstrecke .gebaeude 499 true nein = .zuNah ∧
      pruefeW .freiland .landesL .gebaeude 500 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .landesL .gebaeude 499 true nein = .zuNah ∧
      pruefeW .freiland .landesBandereStrecke .gebaeude 499 true nein = .zuNah ∧
      pruefeW .freiland .landesL .gebaeude 500 true ja = .zustimmungNichtGedeckt ∧
      pruefeW .freiland .landesL .gebaeude 500 false nein = .zuNah := by
  decide

/-- **Satz (ohne Untergrenze, Lesart):** Bei anderen Anlagen und Straßen nennt der Wortlaut keine Untergrenze der Zustimmung; das Modell liest das als Zustimmung ohne Untergrenze, auch bei Abstand 0.
    Der Unterschied zu Gebäuden an Landesstraßen (Untergrenze 5 m): dort ist 4,99 m ‚zu nah‘, hier schon 0 m zulässig. Ohne erteilte Zustimmung bleibt es bei ‚zu nah‘. -/
theorem zustimmung_ohne_untergrenze_lesart :
    pruefeW .freiland .andere .gebaeude 0 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .andere .gebaeude 0 false nein = .zuNah ∧
      pruefeW .freiland .andere .gebaeude 200 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .landesL .oberirdisch 0 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .landesL .gebaeude 0 true nein = .zuNah := by
  decide

/-- **Satz (Zustimmung als Tatsache, Voraussetzung als Wertung):** Mit erteilter Zustimmung zählt, ob ein Schutzinteresse beeinträchtigt wird: ‚nein‘ ergibt `zustimmungZugelassen`, ‚ja‘ `zustimmungNichtGedeckt`,
    ‚offen‘ bleibt offen. -/
theorem zustimmung_und_schutzinteressen :
    pruefeW .freiland .landesL .gebaeude 700 true nein = .zustimmungZugelassen ∧
      pruefeW .freiland .landesL .gebaeude 700 true ja = .zustimmungNichtGedeckt ∧
      pruefeW .freiland .landesL .gebaeude 700 true offen = .offen ∧
      pruefeW .freiland .landesL .gebaeude 700 false offen = .zuNah := by
  decide

/-- **Satz (ein Schutzinteresse entscheidet):** Wird eines der fünf Schutzinteressen beeinträchtigt, ist die Zustimmung nicht gedeckt, auch wenn die übrigen offen sind; sind alle nicht beeinträchtigt, ist sie gedeckt;
    ist eines offen und keines beeinträchtigt, bleibt es offen. -/
theorem ein_schutzinteresse_entscheidet :
    pruefe .freiland .landesL .gebaeude 700 true { ausbau := .ja } = .zustimmungNichtGedeckt ∧
      pruefe .freiland .landesL .gebaeude 700 true Schutzinteressen.alleNein = .zustimmungZugelassen ∧
      pruefe .freiland .landesL .gebaeude 700 true { Schutzinteressen.alleNein with erhaltungsarbeiten := .offen } = .offen := by
  decide

/-- **Satz (Einfriedung auf Landesstraße L, Abs 2 lit a und Abs 5):** Unter 10 m nennt der Wortlaut keine feste Grenze; das Ergebnis ist `einzelfallNachAbs5` (es hängt an der Festsetzung der Behörde), nie ‚zulässig‘ und
    nie ‚zu nah‘, auch mit Zustimmung; ab 10 m ist jeder nach Abs 5 zulässige Abstand eingehalten. -/
theorem einfriedung_landes_l_einzelfall :
    pruefeW .freiland .landesL .einfriedung 0 false nein = .einzelfallNachAbs5 ∧
      pruefeW .freiland .landesL .einfriedung 999 true nein = .einzelfallNachAbs5 ∧
      pruefeW .freiland .landesL .einfriedung 1000 false nein = .ausreichend := by
  decide

/-- **Satz (Einfriedung an Landesstraße B, offene Lesart):** Auf einer Freilandstrecke hängt das Ergebnis unter 10 m an der Lesart von Abs 2 Satz 1 und
    Abs 5 und bleibt offen, auch mit Zustimmung; ab 10 m sind beide Lesarten eingehalten. Eine sonstige oberirdische Anlage in
    demselben Abstand ist dagegen zu nah. Außerhalb von Freilandstrecken ist es unter 5 m eine offene Lesart und zwischen 5 und 10 m der Einzelfall nach Abs 5. -/
theorem einfriedung_landes_b_lesart :
    pruefeW .freiland .landesBFreilandstrecke .einfriedung 999 false nein = .lesartOffen ∧
      pruefeW .freiland .landesBFreilandstrecke .einfriedung 0 true ja = .lesartOffen ∧
      pruefeW .freiland .landesBFreilandstrecke .einfriedung 1000 false nein = .ausreichend ∧
      pruefeW .freiland .landesBFreilandstrecke .oberirdisch 999 false nein = .zuNah ∧
      pruefeW .freiland .landesBandereStrecke .einfriedung 499 false nein = .lesartOffen ∧
      pruefeW .freiland .landesBandereStrecke .einfriedung 500 false nein = .einzelfallNachAbs5 ∧
      pruefeW .freiland .landesBandereStrecke .einfriedung 999 false nein = .einzelfallNachAbs5 ∧
      pruefeW .freiland .landesBandereStrecke .einfriedung 1000 false nein = .ausreichend := by
  decide

/-- **Satz (Einfriedung an übrigen Straßen, offene Lesart):** Unter 5 m hängt das Ergebnis an der Lesart von Abs 2 lit a und bleibt
    offen, auch ohne Zustimmung; ab 5 m sind beide Lesarten eingehalten (lit a mit 5 m oder Abs 5 mit höchstens 5 m). -/
theorem einfriedung_uebrige_lesart :
    pruefeW .freiland .andere .einfriedung 499 false nein = .lesartOffen ∧
      pruefeW .freiland .andere .einfriedung 0 true ja = .lesartOffen ∧
      pruefeW .freiland .andere .einfriedung 500 false nein = .ausreichend := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition): Im Bauland gibt das Modell für alles außer oberirdischen Anlagen an Landesstraßen B auf Freilandstrecken kein Ergebnis über die Abstände, auch nicht ‚zulässig‘. -/
theorem bauland_nicht_modelliert (a : Anlage) (d : Nat) (z : Bool) (w : Wertung) :
    pruefeW .bauland .landesL a d z w = .imBaulandNichtModelliert ∧ pruefeW .bauland .andere a d z w = .imBaulandNichtModelliert ∧
      pruefeW .bauland .landesBandereStrecke a d z w = .imBaulandNichtModelliert := by
  cases a <;> simp [pruefeW, ohneZustimmung, satz1GiltImBauland]

/-- **Satz (Landesstraße B, Freilandstrecke, im Bauland):** Abs 2 Satz 1 gilt dort trotz Abs 1: ein Gebäude in 7 m Abstand ist zu nah, in 10 m ausreichend; eine unterirdische Anlage und
    Anlagen an anderen Straßen bleiben ‚im Bauland nicht modelliert‘. -/
theorem bauland_landes_b_freiland :
    pruefeW .bauland .landesBFreilandstrecke .gebaeude 700 false nein = .zuNah ∧
      pruefeW .bauland .landesBFreilandstrecke .gebaeude 1000 false nein = .ausreichend ∧
      pruefeW .bauland .landesBFreilandstrecke .gebaeude 500 true nein = .zustimmungZugelassen ∧
      pruefeW .bauland .landesBFreilandstrecke .einfriedung 999 false nein = .lesartOffen ∧
      pruefeW .bauland .landesBFreilandstrecke .unterirdisch 100 false nein = .imBaulandNichtModelliert ∧
      pruefeW .bauland .landesL .gebaeude 700 false nein = .imBaulandNichtModelliert := by
  decide

/-- Hilfssatz: Das Freiland-Ergebnis ohne die Zustimmung ist nie der Offen-Ausgang. -/
theorem freilandErgebnis_nicht_offen (s : Strasse) (a : Anlage) (d : Nat) : freilandErgebnis s a d ≠ some .offen := by
  cases s <;> cases a <;> simp only [freilandErgebnis, einfriedungErgebnis, mindestAbstand] <;>
    (repeat' split) <;> simp

/-- Hilfssatz: Was ohne die Zustimmung feststeht, ist nie der Offen-Ausgang. -/
theorem ohneZustimmung_nicht_offen (l : Lage) (s : Strasse) (a : Anlage) (d : Nat) :
    ohneZustimmung l s a d ≠ some .offen := by
  cases l <;> simp only [ohneZustimmung]
  · exact freilandErgebnis_nicht_offen s a d
  · split
    · exact freilandErgebnis_nicht_offen s a d
    · simp

/-- **Satz (Offen-Ausgang, `Grundlagen.WertungSchnittstelle`):** Bei festen Tatsachen (Lage, Straße, Anlage, Abstand, erteilte Zustimmung) ist die Prüfung in den fünf Wertungen der Schutzinteressen (Belegung nach
    `Schutzinteressen.belegung`) monoton und exakt: offen nur, wo die Wertungen entscheiden und offen sind. -/
theorem pruefe_monoton_exakt (l : Lage) (s : Strasse) (a : Anlage) (d : Nat) (z : Bool) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (fun b : Nat → Wertung => pruefeW l s a d z (beeintraechtigtAusdruck.wert b)) ∧
      Exakt (fun b : Nat → Wertung => pruefeW l s a d z (beeintraechtigtAusdruck.wert b)) := by
  cases h : ohneZustimmung l s a d with
  | some e =>
    have hc : ∀ w, pruefeW l s a d z w = e := fun w => by simp [pruefeW, h]
    have he : e ≠ .offen := fun he => ohneZustimmung_nicht_offen l s a d (by rw [h, he])
    letI := Verfeinerbar.flach Ergebnis.offen
    refine ⟨fun b b' _ => Or.inr (by simp only [hc]), fun b ho => (ho ?_).elim⟩
    show pruefeW l s a d z (beeintraechtigtAusdruck.wert b) ≠ Ergebnis.offen
    rw [hc]; exact he
  | none =>
    cases z with
    | false =>
      have hc : ∀ w, pruefeW l s a d false w = .zuNah := fun w => by simp [pruefeW, h]
      letI := Verfeinerbar.flach Ergebnis.offen
      refine ⟨fun b b' _ => Or.inr (by simp only [hc]), fun b ho => (ho ?_).elim⟩
      show pruefeW l s a d false (beeintraechtigtAusdruck.wert b) ≠ Ergebnis.offen
      rw [hc]; decide
    | true =>
      exact flach_monoton_exakt Ergebnis.offen (fun b : Nat → Wertung => beeintraechtigtAusdruck.wert b)
        (fun _ => .zustimmungNichtGedeckt) (fun _ => .zustimmungZugelassen)
        (fun b => by cases hb : beeintraechtigtAusdruck.wert b <;> simp [pruefeW, h])
        (ausdruck_monoton _) (einmalig_exakt _ beeintraechtigt_einmalig) (fun _ _ _ => rfl) (fun _ _ _ => rfl)
        (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Carport an einer Landesstraße L in 12 m Abstand im Freiland ist eingehalten. -/
example : pruefeW .freiland .landesL .oberirdisch 1200 false nein = .ausreichend := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 6 m Abstand unterschreitet 10 m; die Zustimmung des Straßenverwalters ist bis 5 m
    möglich. -/
example : pruefeW .freiland .landesBFreilandstrecke .gebaeude 600 true nein = .zustimmungZugelassen := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 7 m Abstand, ohne Zustimmung, ist unter 10 m: zu nah. -/
example : pruefeW .freiland .landesBFreilandstrecke .gebaeude 700 false nein = .zuNah := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße L in 7 m Abstand, Zustimmung erteilt, Schutzinteressen offen: offen. -/
example : pruefe .freiland .landesL .gebaeude 700 true {} = .offen := by decide

/-- Beispiel: Eine unterirdische Anlage an einer übrigen Straße: lit b nennt nur Landesstraßen, nicht geregelt. -/
example : pruefeW .freiland .andere .unterirdisch 100 false nein = .nichtGeregelt := by decide

/-- Beispiel: Im Bauland entscheidet die Bauordnung, nicht dieses Gesetz. -/
example : pruefeW .bauland .landesL .gebaeude 200 true offen = .imBaulandNichtModelliert := by decide

end AustrianLawLean.TirStrG.Bauabstand
