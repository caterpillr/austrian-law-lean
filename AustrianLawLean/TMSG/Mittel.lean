import AustrianLawLean.TMSG.Bemessung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Tiroler Mindestsicherung: Einsatz der eigenen Mittel und Leistungen Dritter (§§ 15, 18 MSG Tir)

Fassung: RIS, Stand 24. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 15 `LTI40054549`, § 18 `LTI40054551` (beide seit 1. Juli 2026).

Zitate (wörtlich, Auszüge):
* **§ 15 Abs 3 lit a:** „35 v.H. des hieraus erzielten monatlichen Nettoeinkommens, höchstens jedoch 35 v.H. des
  Ausgangsbetrages nach der Ausgangsbetragsverordnung (§ 5a Abs. 2)“
* **§ 15 Abs 3 lit b:** „Der Freibetrag kann erst nach dem Ablauf von drei Jahren nach dem erstmaligen Abzug erneut in Abzug
  gebracht werden. Ist der Abzug des Freibetrages für weniger als zwölf Monate erfolgt, so ist dieser für die nicht
  ausgeschöpften Monate auch vor Ablauf dieser Frist in Abzug zu bringen.“
* **§ 15 Abs 4:** „Hätte der Hilfesuchende bzw. Mindestsicherungsbezieher Anspruch auf mehrere Freibeträge nach Abs. 3, so
  gebührt ihm nur der jeweils höchste Freibetrag.“
* **§ 15 Abs 6:** „wenn dessen Wert den Freibetrag nach Abs. 5 lit. e nicht übersteigt und nicht länger als sechs unmittelbar
  aufeinander folgende Monate Mindestsicherung bezogen wird“
* **§ 15 Abs 8:** „Bei der Berechnung der Sechsmonatsfrist nach den Abs. 6 und 7 sind auch frühere ununterbrochene Bezugszeiten
  von jeweils mindestens zwei Monaten zu berücksichtigen, wenn sie nicht länger als zwei Jahre vor dem neuerlichen
  Bezugsbeginn liegen.“
* **§ 18 Abs 3:** „so sind die Leistungen der Mindestsicherung für die Dauer dieses Anspruchsverlustes nur in jenem Ausmaß zu
  gewähren, in dem sie ihm unter Einbeziehung des Arbeitslosengeldes bzw. der Notstandshilfe in jeweils voller Höhe gebührt
  hätten.“

Beträge in Cent; der Ausgangsbetrag ist Eingabe (Verordnung).

## Geltungsbeginn

§§ 15 und 18 gelten in dieser Fassung seit 1. Juli 2026; am 30. Juni 2026 galt § 15 in der Fassung `LTI40052079`.

Zum Übergang siehe `TMSG.Bemessung`, Geltungsbeginn: Ob ein laufender Bezug neu zu bemessen ist, ist nicht geprüft.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (RIS): `judikatur "MSG Tir §15"` beim `Vwgh` (2 Rechtssätze, gelesen; beide zu früheren
Fassungen) und beim `Lvwg` (136 Treffer, nicht durchgesehen).

* VfGH 25. 6. 2024, G 55/2024: hob unter anderem § 15 Abs 2 und die Wortfolge „sein gesamtes Einkommen und“ in § 15 Abs 1
  sowie § 17 mit Ablauf des 31. März 2025 auf, weil das Gesetz dem Sozialhilfe-Grundsatzgesetz (SH-GG) nicht entsprach. Das
  Modell rechnet die heutige Fassung.
* VwGH 24. 6. 2015, Ro 2014/10/0103 (ECLI:AT:VWGH:2015:RO2014100103.J03): Ein Lebensgefährte, der selbst keine
  Mindestsicherung bezieht, hat sein Vermögen nicht einzusetzen und sich nicht nach § 15 Abs 7 zum Ersatz zu
  verpflichten.

## Befunde

* **Unbewegliches Wohnvermögen wird nach sechs Monaten nicht verwertet, aber nur gegen Ersatzverpflichtung und Sicherstellung (`liegenschaft_grenze`):** Nach
  dem sechsten Monat muss sich der Bezieher zum Ersatz verpflichten und eine Sicherstellung anbieten; vorherige Bezugszeiten
  ab zwei Monaten zählen mit, wenn sie in die letzten zwei Jahre fallen (`vorbezug_grenze`).

## Spannungen

### Einkommen Dritter: Vergleich mit der Bemessungsgrundlage oder mit dem individuellen Grundleistungsbedarf
**Art:** Ergänzung

**Wortlaut:** § 18 Abs 2: „das eine für diese Person nach § 5a Abs. 1 vorgesehene Bemessungsgrundlage übersteigt“
(`LTI40054551`)

**Rechtsprechung:** LVwG Tirol, 2. 12. 2026, LVwG-2026/47/3128-3: zieht vom Einkommen den Gesamtbedarf aus Lebensunterhalt und
Wohnbedarf (699,30 Euro) ab, nicht die Bemessungsgrundlage (860,92 Euro).

**Modell:** `anrechnung` nimmt die Schwelle als Eingabe; nach dem Wortlaut ist es die Bemessungsgrundlage
(`schwelle_aendert_anrechnung` zeigt den Unterschied).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 15 Abs 8: Ob eine frühere Bezugszeit ‚nicht länger als zwei Jahre vor dem neuerlichen Bezugsbeginn liegt‘, wenn sie
  darüber hinaus begann, aber danach endete, sagt der Wortlaut nicht (`Vorbezug.zaehlt` gibt dann `offen`).

## Nicht modelliert

* Die Verordnung nach § 15 Abs 2 (LGBl. Nr. 21/2025, zuletzt geändert durch LGBl. Nr. 44/2026). Sie nimmt unter anderem die
  Familienbeihilfe und den Kinderabsetzbetrag (§ 1 Abs 1 lit a und b) und das Pflegegeld (§ 3 lit a) von der Anrechnung beim
  Einkommen aus; diese Beträge gehören nicht in `netto` oder `einkommen`.
* Die Aufteilung der Sonderzahlungen auf die Monate (§ 15 Abs 1 lit b).
* Ob ein Gegenstand unter § 15 Abs 5 lit a bis d fällt oder ob die Verwertung eine Notlage auslöst (Eingabe `notwendig`), die
  Schenkung in der Haushaltsgemeinschaft (Abs 5 lit e Satz 2) und das Alter beim Erwerb nach Abs 3 lit a (Tatsachen).
* § 17 (Verfolgung von Ansprüchen gegen Dritte, Vorausleistung) und § 18 Abs 1.
* Die Fassungen vor dem 1. Juli 2026: Die Funktionen mit `stichtag` sagen dort `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 18 MSG Tir (Freibeträge, Vermögen, Einkommen Dritter) | `vorbezug_grenze`, `liegenschaft_grenze`, `schwelle_aendert_anrechnung`

namespace AustrianLawLean.TMSG.Mittel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.TMSG.Bemessung (fassungGilt)

/-- § 15 Abs 3 lit a und b: die Höhe des Freibetrags: 35 v.H. des Nettoeinkommens, höchstens 35 v.H. des Ausgangsbetrags. -/
def freibetragBetrag (netto ausgangsbetrag : Nat) : Nat :=
  min (netto * 35 / 100) (ausgangsbetrag * 35 / 100)

/-- Die Umstände, die einen Freibetrag nach § 15 Abs 3 geben. -/
structure Erwerb where
  /-- Lit a: Behindertenpass nach § 40 BBG und Erwerb. -/
  behindertenpass : Bool
  /-- Lit a: Erwerb trotz vorgerückten Alters. -/
  vorgeruecktesAlter : Bool
  /-- Lit a: alleinerziehend, erwerbstätig, mindestens ein Kind bis zum Ende des Pflichtschulalters betreut. -/
  alleinerziehendMitSchulkind : Bool
  /-- Lit b: Erwerbstätigkeit während des Bezugs aufgenommen. -/
  aufgenommenImBezug : Bool

/-- Der Stand des Freibetrags nach § 15 Abs 3 lit b. -/
structure Aufnahmefreibetrag where
  /-- Monate, für die er seit dem erstmaligen Abzug schon abgezogen wurde. -/
  abgezogeneMonate : Nat
  /-- Tag des erstmaligen Abzugs; `none`, wenn noch nie abgezogen. -/
  erstmals : Option Datum

/-- § 15 Abs 3 lit b: Steht der Freibetrag am Tag `tag` offen? Ja bei nicht ausgeschöpften Monaten (unter zwölf); sonst erst
    nach dem Ablauf von drei Jahren nach dem erstmaligen Abzug, also nach dem dritten Jahrestag. Lesart: Danach steht er
    offen, gleich wie viele Monate seit dem ersten Abzug verbraucht sind (eine zweite Runde verfolgt das Modell nicht). Ob
    Abzüge nach der Fassung vor dem 1. Juli 2026 als „erstmaliger Abzug“ zählen, regelt das Gesetz nicht; die Eingabe
    entscheidet das nicht. -/
def aufnahmeOffen (a : Aufnahmefreibetrag) (tag : Datum) : Bool :=
  match a.erstmals with
  | none => true
  | some d => decide (a.abgezogeneMonate < 12) || Datum.lt (Datum.plusJahre d 3) tag

/-- § 15 Abs 3 und 4: der anzurechnende Freibetrag; bei mehreren Gründen nur einmal, der höchste (beide Arten sind gleich hoch).
    `none` vor dem 1. Juli 2026. -/
def freibetrag (stichtag : Datum) (e : Erwerb) (a : Aufnahmefreibetrag) (netto ausgangsbetrag : Nat) : Option Nat :=
  if !fassungGilt stichtag then none
  else
    let litA := e.behindertenpass || e.vorgeruecktesAlter || e.alleinerziehendMitSchulkind
    let litB := e.aufgenommenImBezug && aufnahmeOffen a stichtag
    some (if litA || litB then freibetragBetrag netto ausgangsbetrag else 0)

/-- § 15 Abs 5 lit e (Lesart: je Aufruf für eine Person mit ihren gesamten Ersparnissen, ohne Zusammenrechnung im Haushalt):
    Freibetrag für Ersparnisse: das Sechsfache des Ausgangsbetrages bei Grundleistungen, das Zweifache bei
    Zusatzleistungen. -/
def sparFreibetrag (ausgangsbetrag : Nat) (zusatzleistung : Bool) : Nat :=
  ausgangsbetrag * (if zusatzleistung then 2 else 6)

/-- Die Zahl der Bezugsmonate, die nach § 15 Abs 8 nicht länger als zwei Jahre vor dem neuen Bezugsbeginn liegen. -/
structure Vorbezug where
  /-- Beginn der früheren ununterbrochenen Bezugszeit. -/
  beginn : Datum
  /-- Ende der früheren Bezugszeit. -/
  ende : Datum
  /-- Dauer in vollen Monaten. -/
  monate : Nat

/-- § 15 Abs 8: Zählt die frühere Bezugszeit? Mindestens zwei Monate; liegt sie ganz in den zwei Jahren vor dem neuen Beginn:
    `ja`; endete sie vorher: `nein`; reicht sie über die Grenze oder sind die Angaben unmöglich (Ende vor Beginn oder nach
    dem neuen Beginn): `offen`. -/
def Vorbezug.zaehlt (v : Vorbezug) (neuerBeginn : Datum) : Wertung :=
  let grenze := DatumZurueck.monateZurueck neuerBeginn 24
  if Datum.lt v.ende v.beginn || Datum.lt neuerBeginn v.ende then offen
  else if v.monate < 2 then nein
  else if Datum.le grenze v.beginn then ja
  else if Datum.lt v.ende grenze then nein
  else offen

/-- § 15 Abs 6 bis 8: die Monate, die für die Sechsmonatsgrenze mindestens und höchstens zählen (offene frühere Zeiten nur
    in der Obergrenze). -/
def bezugsmonate (laufend : Nat) (neuerBeginn : Datum) : List Vorbezug → Nat × Nat
  | [] => (laufend, laufend)
  | v :: rest =>
    let r := bezugsmonate laufend neuerBeginn rest
    match v.zaehlt neuerBeginn with
    | .ja => (r.1 + v.monate, r.2 + v.monate)
    | .nein => r
    | .offen => (r.1, r.2 + v.monate)

/-- § 15 Abs 6 bis 8: Ist länger als sechs Monate bezogen? Steht es unabhängig von den offenen Zeiten fest, so `ja` oder
    `nein`, sonst `offen`. -/
def ueberSechsMonate (laufend : Nat) (neuerBeginn : Datum) (frueher : List Vorbezug) : Wertung :=
  let r := bezugsmonate laufend neuerBeginn frueher
  if 6 < r.1 then ja else if r.2 ≤ 6 then nein else offen

/-- § 15 Abs 5 und 6: Muss bewegliches Vermögen (Wert in Cent) eingesetzt werden? `nein` bei Gegenständen nach lit a bis d
    (`notwendig`) und bei Ersparnissen bis zum Freibetrag; der übersteigende Wert ist einzusetzen. Sonstiges bewegliches
    Vermögen bis zum Freibetrag: vorerst nicht, solange nicht länger als sechs Monate bezogen wird. `ja` heißt: einzusetzen
    (ganz oder, bei Ersparnissen, der übersteigende Teil). Lesart: Ersparnisse bis zum Freibetrag bleiben auch nach sechs
    Monaten frei, weil Abs 5 sie „jedenfalls“ ausnimmt; nach dem Wortlaut erfasst Abs 6 („vorerst“) auch anderes bewegliches
    Vermögen und damit möglicherweise auch sie. -/
def beweglichEinsetzen (stichtag : Datum) (notwendig ersparnis : Bool) (wert ausgangsbetrag monate : Nat)
    (zusatzleistung : Bool) : Option Bool :=
  if !fassungGilt stichtag then none
  else if notwendig then some false
  else if ersparnis then some (decide (sparFreibetrag ausgangsbetrag zusatzleistung < wert))
  else some (decide (sparFreibetrag ausgangsbetrag zusatzleistung < wert) || decide (6 < monate))

/-- § 15 Abs 7: Muss sich der Bezieher, dessen Wohnimmobilie nicht verwertet werden darf, zum Ersatz verpflichten und eine
    Sicherstellung anbieten? Ja nach mehr als sechs unmittelbar aufeinander folgenden Monaten. -/
def ersatzverpflichtung (stichtag : Datum) (dientWohnbedarf : Bool) (monate : Nat) : Option Bool :=
  if !fassungGilt stichtag then none
  else some (dientWohnbedarf && decide (6 < monate))

/-- § 18 Abs 2: der Teil des Einkommens eines im Haushalt lebenden Unterhaltspflichtigen oder Lebensgefährten, der als
    bedarfsdeckend zählt: Einkommen über der Schwelle (nach dem Wortlaut seine Bemessungsgrundlage, siehe Spannungen), nach
    Abzug seiner Unterhaltsverpflichtungen. -/
def anrechnung (einkommen schwelle unterhalt : Nat) : Nat := einkommen - schwelle - unterhalt

/-- § 18 Abs 2 letzter Satz: Die Leistungen der hilfesuchenden Person aus der Bemessungsgrundlage werden um die Anrechnung
    reduziert. -/
def reduziert (leistung anzurechnen : Nat) : Nat := leistung - anzurechnen

/-- § 18 Abs 3: Verliert der Hilfesuchende Arbeitslosengeld oder Notstandshilfe ganz oder teilweise, so wird mit der vollen
    Höhe gerechnet: Bedarf minus voller Anspruch, nicht minus der gekürzten Zahlung. -/
def bedarfRest (bedarf voll ausbezahlt : Nat) (verlust : Bool) : Nat :=
  bedarf - (if verlust then voll else ausbezahlt)

/-- § 18 Abs 2: Rechenregel auf natürlichen Zahlen: Abzug der Unterhaltspflichten vor oder nach dem Vergleich mit der
    Bemessungsgrundlage ergibt dasselbe. -/
theorem anrechnung_reihenfolge (e b u : Nat) : anrechnung e b u = e - u - b := by
  unfold anrechnung; omega

/-- § 18 Abs 2: Mit den Zahlen aus LVwG-2026/47/3128-3 (Cent) zählt nach dem Erkenntnis um 161,62 Euro mehr als nach dem
    Wortlaut. -/
theorem schwelle_aendert_anrechnung :
    anrechnung 388233 69930 0 = 318303 ∧ anrechnung 388233 86092 0 = 302141 := by
  decide

/-- § 18 Abs 2: Bis zur Bemessungsgrundlage wird nichts angerechnet, darüber hinaus höchstens der Überschuss. -/
theorem anrechnung_grenzen (e b u : Nat) :
    (e ≤ b → anrechnung e b u = 0) ∧ anrechnung e b u ≤ e - b := by
  unfold anrechnung; omega

/-- § 18 Abs 3: Der Anspruchsverlust erhöht die Leistung nie: Sie ist höchstens so groß wie ohne Verlust. -/
theorem verlust_erhoeht_nicht (bedarf voll ausbezahlt : Nat) (h : ausbezahlt ≤ voll) :
    bedarfRest bedarf voll ausbezahlt true ≤ bedarfRest bedarf voll ausbezahlt false := by
  simp only [bedarfRest, ite_true, Bool.false_eq_true, ite_false]
  omega

/-- § 15 Abs 3: Der Freibetrag ist nie höher als 35 v.H. des Einkommens und nie höher als 35 v.H. des Ausgangsbetrags. -/
theorem freibetrag_grenzen (n a : Nat) :
    freibetragBetrag n a ≤ n * 35 / 100 ∧ freibetragBetrag n a ≤ a * 35 / 100 :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- § 15 Abs 3 lit b: Nach zwölf Monaten gesperrt bis einschließlich zum dritten Jahrestag, am Tag danach offen; nicht
    ausgeschöpfte Monate bleiben offen. -/
theorem aufnahme_drei_jahre :
    aufnahmeOffen ⟨12, some ⟨2027, 3, 1⟩⟩ ⟨2030, 3, 1⟩ = false ∧ aufnahmeOffen ⟨12, some ⟨2027, 3, 1⟩⟩ ⟨2030, 3, 2⟩ = true ∧
    aufnahmeOffen ⟨11, some ⟨2027, 3, 1⟩⟩ ⟨2028, 6, 1⟩ = true ∧ aufnahmeOffen ⟨0, none⟩ ⟨2027, 1, 1⟩ = true := by
  decide +kernel

/-- § 15 Abs 3 und 4: beide Gründe zugleich geben keinen doppelten Freibetrag; ohne Grund keiner; davor keine Antwort. -/
theorem freibetrag_beispiel :
    freibetrag ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ ⟨0, none⟩ 100000 120000 = some 35000 ∧
    freibetrag ⟨2026, 7, 1⟩ ⟨false, false, false, false⟩ ⟨0, none⟩ 100000 120000 = some 0 ∧
    freibetrag ⟨2026, 7, 1⟩ ⟨false, false, true, false⟩ ⟨0, none⟩ 200000 120000 = some 42000 ∧
    freibetrag ⟨2026, 6, 30⟩ ⟨true, false, false, false⟩ ⟨0, none⟩ 100000 120000 = none := by
  decide +kernel

/-- § 15 Abs 8: ab zwei Monaten, mit dem Zweijahresfenster an beiden Rändern. -/
theorem vorbezug_grenze :
    (Vorbezug.zaehlt ⟨⟨2026, 8, 1⟩, ⟨2026, 9, 30⟩, 2⟩ ⟨2028, 1, 1⟩) = ja ∧
    (Vorbezug.zaehlt ⟨⟨2026, 8, 1⟩, ⟨2026, 9, 30⟩, 1⟩ ⟨2028, 1, 1⟩) = nein ∧
    (Vorbezug.zaehlt ⟨⟨2026, 8, 1⟩, ⟨2026, 9, 30⟩, 2⟩ ⟨2028, 8, 1⟩) = ja ∧
    (Vorbezug.zaehlt ⟨⟨2026, 8, 1⟩, ⟨2026, 9, 30⟩, 2⟩ ⟨2028, 8, 2⟩) = offen ∧
    (Vorbezug.zaehlt ⟨⟨2026, 8, 1⟩, ⟨2026, 9, 30⟩, 2⟩ ⟨2028, 10, 2⟩) = nein ∧
    (Vorbezug.zaehlt ⟨⟨2030, 1, 1⟩, ⟨2029, 1, 1⟩, 5⟩ ⟨2028, 1, 1⟩) = offen := by
  decide +kernel

/-- § 15 Abs 6 und 8: Drei laufende Monate und vier frühere ergeben sieben; liegt die frühere Zeit zu weit zurück, drei; reicht
    sie über die Grenze, ist offen, außer das Ergebnis steht schon fest. -/
theorem bezugsmonate_beispiel :
    ueberSechsMonate 3 ⟨2028, 1, 1⟩ [⟨⟨2026, 8, 1⟩, ⟨2026, 11, 30⟩, 4⟩] = ja ∧
    ueberSechsMonate 3 ⟨2028, 1, 1⟩ [⟨⟨2024, 8, 1⟩, ⟨2024, 11, 30⟩, 4⟩] = nein ∧
    ueberSechsMonate 3 ⟨2028, 1, 1⟩ [⟨⟨2025, 11, 1⟩, ⟨2026, 3, 30⟩, 4⟩] = offen ∧
    ueberSechsMonate 10 ⟨2028, 1, 1⟩ [⟨⟨2025, 11, 1⟩, ⟨2026, 3, 30⟩, 4⟩] = ja := by
  decide +kernel

/-- § 15 Abs 5 und 6: Ersparnisse genau bis zum Sechsfachen bleiben; sonstiges Vermögen darunter wird ab dem siebenten
    Monat eingesetzt; Notwendiges nie. -/
theorem beweglich_grenzen :
    beweglichEinsetzen ⟨2027, 1, 1⟩ false true 720000 120000 9 false = some false ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ false true 720001 120000 0 false = some true ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ false true 240001 120000 0 true = some true ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ false false 1000 120000 6 false = some false ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ false false 1000 120000 7 false = some true ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ true false 99999999 120000 60 false = some false ∧
    beweglichEinsetzen ⟨2026, 6, 30⟩ false true 0 120000 0 false = none := by
  decide +kernel

/-- § 15 Abs 7: sechs Monate genügen noch nicht, der siebente schon. -/
theorem liegenschaft_grenze :
    ersatzverpflichtung ⟨2027, 1, 1⟩ true 6 = some false ∧ ersatzverpflichtung ⟨2027, 1, 1⟩ true 7 = some true ∧
    ersatzverpflichtung ⟨2027, 1, 1⟩ false 24 = some false ∧ ersatzverpflichtung ⟨2026, 6, 30⟩ true 24 = none := by
  decide +kernel

end AustrianLawLean.TMSG.Mittel
