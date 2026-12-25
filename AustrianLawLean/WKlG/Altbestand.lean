import AustrianLawLean.WKlG.Bebauung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Kleingartengesetz 1996: Altbestand und Wärmedämmung (§ 23 Abs 1, 4, 5 und 9)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Kleingartengesetz 1996 (WKlG 1996), LGBl. für Wien
Nr. 57/1996, Gesetzesnummer `20000061`: § 23 (`LWI40013154`, Fassung ab 22. 12. 2018).

## Geltungsbeginn

Die Funktionen nehmen den Tag der Beurteilung bzw. der Baumaßnahme (`stichtag`) und geben für frühere Tage als den
22. 12. 2018 `none`. Davor lautete Abs 9 anders: `LWI40010077` nannte beim Dach nur „Anhebungen der Dachhaut“, die
älteste Fassung (`LWI40001420`) nannte weder das Dach noch die Höhengrenze. Die Stichtage im Gesetz selbst (1. März 1991, Inkrafttreten am 1. 1. 1997
(§ 25 Abs 1) und der Techniknovelle 2007) sind Tatsachen der Eingabe.
Die Schlussbestimmung § 25 ist gelesen (Abs 3 betrifft Verfahren, die am 1. Jänner 1997 anhängig waren); Übergangsbestimmungen
in den Änderungsgesetzen (LGBl.) selbst sind nicht gelesen.

Zitate:
* **§ 23 Abs 1 (Satz 3):** „Auf solchen Flächen bestehende Gebäude müssen die Abstände zu den öffentlichen Verkehrsflächen,
  zu den Achsen der Aufschließungswege und zu den Nachbargrenzen (§ 14) nicht einhalten.“
* **§ 23 Abs 4:** „Gebäude, die am 1. März 1991 bereits bestanden haben, sind im „Grünland - Erholungsgebiet -
  Kleingartengebiet“ und im „Grünland - Erholungsgebiet - Kleingartengebiet für ganzjähriges Wohnen“ auch dann zulässig,
  wenn sie die Abstände zu den Nachbargrenzen oder den Aufschließungs- und Nebenwegen nicht einhalten oder die zulässig
  bebaubare Fläche überschreiten, sofern sie eine Gesamtkubatur von höchstens 250 m³ über dem anschließenden Gelände haben,
  wobei der oberste Abschluß des Kleingartenhauses oder Kleingartenwohnhauses nicht mehr als 5,50 m über dem verglichenen
  Gelände liegen darf; ist die Gesamtkubatur größer als 250 m³ oder liegt der oberste Abschluß höher als 5,50 m über dem
  verglichenen Gelände oder weist das Gebäude die Abstände zu den Nachbargrenzen (§ 14) nicht auf, bedarf es der Zustimmung
  des Nachbarn.“
* **§ 23 Abs 5:** „Wird zusätzlich an ein Gebäude, das zum Zeitpunkt des Inkrafttretens dieses Gesetzes bereits bestanden
  hat oder bewilligt war, eine Wärmedämmung angebracht, ist das hiefür erforderliche Ausmaß weder auf die bebaute Fläche
  noch auf die zusätzliche Kubatur anzurechnen.“
* **§ 23 Abs 9:** „An zum Zeitpunkt des Inkrafttretens der Techniknovelle 2007 bereits bestehenden Kleingartenwohnhäusern
  sind Wärmedämmungen an Außenwänden sowie Änderungen des Daches zur Anbringung einer Wärmedämmung, zur Herstellung einer
  Hinterlüftungsebene oder einer Kombination dieser Maßnahmen auch dann zulässig, wenn sie die Abstände zu den
  Nachbargrenzen oder den Aufschließungs- und Nebenwegen nicht einhalten, die zulässig bebaubare Fläche überschreiten, oder
  den zulässigen obersten Abschluss des Kleingartenwohnhauses über dem verglichenen Gelände um nicht mehr als 20 cm
  überschreiten, sofern diese Gebäude nach der Baumaßnahme eine Gesamtkubatur von höchstens 265 m 3 über dem anschließenden
  Gelände haben.“

## Rechtsprechung

Abfragen beim VwGH (`ris.py judikatur "KlGG Wr 1996 §23" --gericht Vwgh --text`, 25. 12. 2026: 1 Treffer) und beim LVwG
(`--gericht Lvwg`, 25. 12. 2026: 3 Treffer, alle Texte abgerufen; VGW-112/077/3284/2024 behandelt Abs 4 nicht).

* **VwGH 20. 7. 2004, 2001/05/1212** (`ECLI:AT:VWGH:2004:2001051212.X01`): Es ist »auf den konkreten Zustand eines Gebäudes
  zum 1. März 1991 abzustellen und danach zu beurteilen ist, ob die Ausnahmeregelung anzuwenden ist oder nicht«; ein 1996
  errichteter Zubau fällt nicht darunter. Darum ist `stand1991` die Tatsache, dass gerade dieser Bauzustand am 1. März 1991
  bestand. Satz: `zubau_nach_1991_nicht_erfasst`.
* **LVwG Wien 11. 2. 2025, VGW-112/067/10792/2024** (`ECLI:AT:LVWGWI:2025:VGW.112.067.10792.2024`), zu einem
  Nebengebäude und einer flugdachähnlichen Konstruktion: »Die auftragsgegenständlichen Bauwerke sind keine Kleingartenhäuser
  – es ist ein Nebengebäude und eine flugdachähnliche Konstruktion – und sind daher vom Anwendungsbereich des § 23 Abs. 4
  WKlG 1996 nicht erfasst.« Satz: `nur_kleingartenhaeuser`. Ob gegen das Erkenntnis eine außerordentliche Revision erhoben
  wurde, ist nicht geprüft.
* **LVwG Wien 15. 2. 2022, VGW-112/072/15411/2021** (`ECLI:AT:LVWGWI:2022:VGW.112.072.15411.2021`): Eine
  Terrassenüberdachung ohne Seitenwände ist kein Gebäude und fällt nicht unter Abs 4. Nach Abs 4 zulässige Gebäude gelten
  nicht als bewilligt; das Gericht verweist auf das Bewilligungsverfahren nach § 8 (mit VfGH B 1466/98, diese
  Entscheidung ist nicht gelesen). Ob Abs 4 auf Nebengebäude anwendbar ist, ließ es offen.

„Zulässig“ (`zulaessig`, `zulaessigMitZustimmung`) heißt darum: Die genannten Abweichungen stehen nicht entgegen. Eine
Bewilligung nach § 8 ersetzt das nicht.

## Spannungen

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 23 Abs 4 erster Halbsatz nennt das Gebäude trotz
fehlender Abstände zu den Nachbargrenzen „zulässig“, der zweite Halbsatz verlangt dann die Zustimmung des Nachbarn. Das
Modell liest beide zusammen: zulässig, aber nur mit Zustimmung (`nachbarabstand_braucht_zustimmung`).

### Der Wortlaut nennt Gebäude, das LVwG Wien lässt die Übergangsregel nur für Kleingartenhäuser gelten
**Art:** Gerichte

**Wortlaut:** § 23 Abs 4: „Gebäude, die am 1. März 1991 bereits bestanden haben, sind im „Grünland - Erholungsgebiet -
Kleingartengebiet“ und im „Grünland - Erholungsgebiet - Kleingartengebiet für ganzjähriges Wohnen“ auch dann zulässig“
(`LWI40013154`).

**Rechtsprechung:** LVwG Wien 11. 2. 2025, VGW-112/067/10792/2024: »Die auftragsgegenständlichen Bauwerke sind keine
Kleingartenhäuser – es ist ein Nebengebäude und eine flugdachähnliche Konstruktion – und sind daher vom Anwendungsbereich
des § 23 Abs. 4 WKlG 1996 nicht erfasst.« Das Gericht stützt sich auf die Materialien und die Bewilligungspflicht nach
§ 8. LVwG Wien 15. 2. 2022, VGW-112/072/15411/2021, ließ die Frage für ein Nebengebäude offen. Eine Entscheidung eines
Höchstgerichts ist nicht gefunden.

**Modell:** folgt als Lesart dem Erkenntnis von 2025: Für andere Bauwerke als Kleingartenhäuser und Kleingartenwohnhäuser
gibt `bestandsschutz` nicht `zulaessig`, sondern `keinKleingartenhaus` (`nur_kleingartenhaeuser`).

### Die Materialien verlangen die Einhaltung der Ausnützbarkeit, der Wortlaut erlaubt die Überschreitung der Fläche
**Art:** Materialien

**Wortlaut:** § 23 Abs 4: zulässig auch, wenn Gebäude „die zulässig bebaubare Fläche überschreiten“ (`LWI40013154`).

**Materialien:** Beilage Nr. 31/1996, PrZ 1268/96-MDPLTG, wiedergegeben in LVwG Wien VGW-112/067/10792/2024 (selbst nicht
gelesen): ‚Festgehalten wird weiters, daß diese Übergangsbestimmung keine Abstandnahme von den Bestimmungen über die
bauliche Ausnützbarkeit des Kleingartens (§ 12) bedeutet; diese müssen daher jedenfalls eingehalten sein.‘

**Modell:** folgt dem Wortlaut: Die Überschreitung der Fläche allein schließt `zulaessig` nicht aus
(`nur_kleingartenhaeuser`, `altbau_flaeche_wortlaut`).

## Befunde

* **Die Regel hilft nach dem LVwG nur Häusern (`nur_kleingartenhaeuser`, Lesart).**
* **Der Nachbar entscheidet schon bei kleinen Häusern (`nachbarabstand_braucht_zustimmung`):** Ein Altbau von 1991, dem der
  Abstand zur Nachbargrenze fehlt, braucht die Zustimmung des Nachbarn, auch wenn er weit unter 250 m³ bleibt; fehlt nur
  der Abstand zum Weg oder ist nur die Fläche überschritten, braucht er sie bis 250 m³ und 5,50 m nicht.

## Nicht modelliert

* § 23 Abs 1 Satz 1 und 2 (Weiternutzung bis 31. Dezember 2005 und Verlängerung durch die Bezirksvertretung): ob eine Fläche
  noch eine solche ist, ist Eingabe (`uebergangsflaeche`).
* § 23 Abs 2 und 3 (Bewilligungen nach § 71 der Bauordnung), Abs 6 (alte Bebauungspläne), Abs 7 und 8 (Verordnungen und
  Abtragungsaufträge, Fristen 1997 und 1998 abgelaufen).
* Ob die Wärmedämmung das „erforderliche Ausmaß“ hat: Eingabe.
* Die Bewilligung nach § 8 selbst (siehe `WKlG.Verfahren`).
* Der Tag, an dem die Techniknovelle 2007 in Kraft trat: nicht gelesen, Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 1, 4, 5 und 9 Wiener Kleingartengesetz 1996, VwGH 2001/05/1212, LVwG Wien VGW-112/067/10792/2024 | `nur_kleingartenhaeuser`, `nachbarabstand_braucht_zustimmung`, `zubau_nach_1991_nicht_erfasst`, `daemmung_abs9_grenzen`

namespace AustrianLawLean.WKlG.Altbestand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (le)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Bauen (kubikmeter)
open AustrianLawLean.WKlG.Bebauung (Gebiet)

/-- Beginn der modellierten Fassung des § 23 (`LWI40013154`). -/
def abPar23 : Datum := ⟨2018, 12, 22⟩

/-! ## Gebäude von 1991 (§ 23 Abs 4) -/

/-- Art des Bauwerks. -/
inductive Bauwerk where
  /-- Kleingartenhaus oder Kleingartenwohnhaus. -/
  | kleingartenhaus
  /-- Nebengebäude, anderes Gebäude oder sonstige Konstruktion (etwa Flugdach, Terrassenüberdachung). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Bauwerk, wie § 23 Abs 4 es misst. `stand1991`: gerade dieser Bauzustand bestand am 1. März 1991 (VwGH 2001/05/1212);
    `kubatur` in dm³ über dem anschließenden Gelände, `hoehe` in cm über dem verglichenen Gelände; `nachbarabstandFehlt`,
    `wegabstandFehlt`, `flaecheUeberschritten`: was nicht eingehalten ist. -/
structure Altbau where
  stand1991 : Bool
  art : Bauwerk
  kubatur : Nat
  hoehe : Nat
  nachbarabstandFehlt : Bool
  wegabstandFehlt : Bool
  flaecheUeberschritten : Bool
  zustimmungNachbar : Bool
  deriving DecidableEq, Repr

/-- Ergebnis des § 23 Abs 4. -/
inductive Bestandsschutz
  /-- § 23 Abs 4 ist nicht einschlägig (kein Stand von 1991, keine der genannten Abweichungen, vorübergehende Nutzung). Es
      gelten die allgemeinen Regeln; „zulässig“ oder „unzulässig“ folgt daraus nicht. -/
  | nichtErfasst
  /-- Kein Kleingartenhaus oder Kleingartenwohnhaus: nach der Lesart des LVwG Wien (VGW-112/067/10792/2024) nicht erfasst.
      Der Wortlaut nennt „Gebäude“; „zulässig“ oder „unzulässig“ folgt daraus nicht. -/
  | keinKleingartenhaus
  /-- Trotz der Abweichung zulässig, ohne Zustimmung. Die Bewilligung nach § 8 ersetzt das nicht. -/
  | zulaessig
  /-- Zulässig nur mit der vorhandenen Zustimmung des Nachbarn. -/
  | zulaessigMitZustimmung
  /-- Die Zustimmung wird gebraucht und fehlt. -/
  | zustimmungFehlt
  deriving DecidableEq, Repr

/-- § 23 Abs 4: Braucht der Altbau die Zustimmung des Nachbarn? Über 250 m³, über 5,50 m oder ohne Abstand zur
    Nachbargrenze. -/
def zustimmungNoetig (a : Altbau) : Bool :=
  decide (kubikmeter 250 < a.kubatur) || decide (550 < a.hoehe) || a.nachbarabstandFehlt

/-- § 23 Abs 4. Erfasst sind nur Bauten in den beiden Kleingartengebieten im Stand von 1991, die einen der genannten Mängel
    haben, und davon (**Lesart** des LVwG Wien) nur Kleingartenhäuser und Kleingartenwohnhäuser. **Lesart:** Ohne Abweichung bei Abständen oder Fläche ist Abs 4 nicht einschlägig, auch wenn der Bau über 250 m³
    misst. `zulaessig` gilt nur für die genannten Abweichungen; den Straßenabstand (§ 14 Abs 1) erfasst Abs 4 nicht. -/
def bestandsschutz (stichtag : Datum) (g : Gebiet) (a : Altbau) : Option Bestandsschutz :=
  if le abPar23 stichtag then
    some (if !(g.istKleingarten && a.stand1991 &&
              (a.nachbarabstandFehlt || a.wegabstandFehlt || a.flaecheUeberschritten)) then .nichtErfasst
          else if a.art != .kleingartenhaus then .keinKleingartenhaus
          else if !zustimmungNoetig a then .zulaessig
          else if a.zustimmungNachbar then .zulaessigMitZustimmung else .zustimmungFehlt)
  else none

/-- Musteraltbau: 1991 vorhandenes Kleingartenhaus, 200 m³, 5 m, nur der Wegabstand fehlt. -/
def musteraltbau : Altbau := ⟨true, .kleingartenhaus, kubikmeter 200, 500, false, true, false, false⟩

/-- **Grenzen** beidseitig: 250 m³ und 5,50 m gehen ohne Zustimmung, je 1 dm³ bzw. 1 cm mehr nicht. -/
theorem bestandsschutz_grenzen :
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with kubatur := kubikmeter 250, hoehe := 550 } = some .zulaessig ∧
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with kubatur := kubikmeter 250 + 1 } = some .zustimmungFehlt ∧
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with hoehe := 551 } = some .zustimmungFehlt ∧
    bestandsschutz ⟨2027, 3, 1⟩ .ganzjaehrigesWohnen
      { musteraltbau with hoehe := 551, zustimmungNachbar := true } = some .zulaessigMitZustimmung ∧
    bestandsschutz ⟨2027, 3, 1⟩ .voruebergehend musteraltbau = some .nichtErfasst ∧
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with wegabstandFehlt := false } = some .nichtErfasst ∧
    bestandsschutz ⟨2018, 12, 21⟩ .kleingartengebiet musteraltbau = none := by decide

/-- **Nur Kleingartenhäuser** (LVwG Wien, Lesart): Ein Nebengebäude, dem nur der Wegabstand fehlt, ist nicht `zulaessig`; auch
    mit Zustimmung nicht. -/
theorem nur_kleingartenhaeuser :
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with art := .sonstiges } = some .keinKleingartenhaus ∧
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet
      { musteraltbau with art := .sonstiges, zustimmungNachbar := true } = some .keinKleingartenhaus ∧
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet
      { musteraltbau with art := .sonstiges, stand1991 := false } = some .nichtErfasst := by decide

/-- § 23 Abs 4 nach dem Wortlaut: Nur die Fläche ist überschritten, das Haus ist klein: `zulaessig` (die Materialien verlangen
    anderes, siehe „Spannungen“). -/
theorem altbau_flaeche_wortlaut :
    bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet
      { musteraltbau with wegabstandFehlt := false, flaecheUeberschritten := true } = some .zulaessig := by decide

/-- **Fehlt der Nachbarabstand, braucht es die Zustimmung,** gleich wie klein der Bau ist. -/
theorem nachbarabstand_braucht_zustimmung (a : Altbau) (h : a.nachbarabstandFehlt = true) :
    zustimmungNoetig a = true := by
  simp [zustimmungNoetig, h]

example : bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet
    { musteraltbau with nachbarabstandFehlt := true, wegabstandFehlt := false, kubatur := kubikmeter 30 }
    = some .zustimmungFehlt := by decide

/-- **Ein Zubau nach 1991 ist nicht erfasst** (VwGH 2001/05/1212), bei jedem Gebiet und jedem Stichtag ab der Fassung. -/
theorem zubau_nach_1991_nicht_erfasst (g : Gebiet) (a : Altbau) (s : Datum) (hs : le abPar23 s = true)
    (h : a.stand1991 = false) : bestandsschutz s g a = some .nichtErfasst := by
  simp [bestandsschutz, hs, h]

example : bestandsschutz ⟨2027, 3, 1⟩ .kleingartengebiet { musteraltbau with stand1991 := false }
    = some .nichtErfasst := zubau_nach_1991_nicht_erfasst _ _ _ (by decide) rfl

/-! ## Abstände auf Übergangsflächen (§ 23 Abs 1 Satz 3) -/

/-- § 23 Abs 1 Satz 3: Bestehende Gebäude auf Übergangsflächen müssen die Abstände des § 14 nicht einhalten. `some true`: von
    den Abständen befreit; `none`: keine Übergangsfläche oder neu errichtet, dann gilt § 14. -/
def abstandsfrei (stichtag : Datum) (uebergangsflaeche bestehend : Bool) : Option Bool :=
  if le abPar23 stichtag && uebergangsflaeche && bestehend then some true else none

theorem abstandsfrei_beispiele :
    abstandsfrei ⟨2027, 3, 1⟩ true true = some true ∧ abstandsfrei ⟨2027, 3, 1⟩ true false = none ∧
    abstandsfrei ⟨2027, 3, 1⟩ false true = none := by decide

/-! ## Wärmedämmung an Bauten vom 1. 1. 1997 (§ 23 Abs 5) -/

/-- § 23 Abs 5: Von der angebrachten Dämmung (Fläche oder Kubatur) wird nur angerechnet, was über das erforderliche Ausmaß
    hinausgeht, wenn das Gebäude am 1. 1. 1997 bestand oder bewilligt war. `none`: Fassung noch nicht in Kraft, oder das
    Gebäude ist nicht erfasst; dann sagt Abs 5 nichts, und das Modell rechnet nicht. -/
def daemmungAnrechnung (stichtag : Datum) (bestandOderBewilligt1997 : Bool) (angebracht erforderlich : Nat) : Option Nat :=
  if le abPar23 stichtag && bestandOderBewilligt1997 then some (angebracht - erforderlich) else none

theorem daemmung_abs5_beispiele :
    daemmungAnrechnung ⟨2027, 3, 1⟩ true 20000 20000 = some 0 ∧
    daemmungAnrechnung ⟨2027, 3, 1⟩ true 25000 20000 = some 5000 ∧
    daemmungAnrechnung ⟨2027, 3, 1⟩ false 20000 20000 = none ∧
    daemmungAnrechnung ⟨2018, 12, 21⟩ true 1 1 = none := by decide

/-! ## Dämmung an Kleingartenwohnhäusern (§ 23 Abs 9) -/

/-- § 23 Abs 9: `bestandBei2007`: das Kleingartenwohnhaus bestand beim Inkrafttreten der Techniknovelle 2007;
    `massnahme`: Wärmedämmung an Außenwänden oder eine der genannten Änderungen des Daches; `ueberHoehe`: Überschreitung des
    zulässigen obersten Abschlusses in cm; `kubaturNachher`: Gesamtkubatur nach der Maßnahme in dm³. -/
structure Daemmvorhaben where
  bestandBei2007 : Bool
  massnahme : Bool
  ueberHoehe : Nat
  kubaturNachher : Nat
  deriving DecidableEq, Repr

/-- § 23 Abs 9: Deckt die Erleichterung die Maßnahme (trotz fehlender Abstände, überschrittener Fläche oder bis zu 20 cm
    Höhe)? `false` heißt nur, dass Abs 9 nicht hilft, nicht dass die Maßnahme verboten ist. -/
def abs9Gedeckt (stichtag : Datum) (v : Daemmvorhaben) : Option Bool :=
  if le abPar23 stichtag then
    some (v.bestandBei2007 && v.massnahme && decide (v.ueberHoehe ≤ 20) && decide (v.kubaturNachher ≤ kubikmeter 265))
  else none

theorem daemmung_abs9_grenzen :
    abs9Gedeckt ⟨2027, 3, 1⟩ ⟨true, true, 20, kubikmeter 265⟩ = some true ∧
    abs9Gedeckt ⟨2027, 3, 1⟩ ⟨true, true, 21, kubikmeter 265⟩ = some false ∧
    abs9Gedeckt ⟨2027, 3, 1⟩ ⟨true, true, 20, kubikmeter 265 + 1⟩ = some false ∧
    abs9Gedeckt ⟨2027, 3, 1⟩ ⟨false, true, 0, 0⟩ = some false ∧
    abs9Gedeckt ⟨2027, 3, 1⟩ ⟨true, false, 0, 0⟩ = some false ∧
    abs9Gedeckt ⟨2018, 12, 21⟩ ⟨true, true, 0, 0⟩ = none := by decide

end AustrianLawLean.WKlG.Altbestand
