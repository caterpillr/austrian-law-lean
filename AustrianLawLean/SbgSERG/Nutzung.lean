import AustrianLawLean.SbgSERG.Bestand

/-!
# Salzburg, S.ERG 2027: Ausübung, Holz, Weide, Gegenleistung, Regulierung und Vorausbezug (§§ 7 bis 25 und 43)

Salzburger Einforstungsrechtegesetz 2027 (S.ERG 2027, LGBl Nr 144/2026), Gesetzesnummer `20001627`, Wortlaut aus dem RIS
(CC BY 4.0), Fassung vom 2. Jänner 2027, in Kraft ab 1. Jänner 2027.

Fassung: Gesetzesnummer `20001627`, § 7 (`LSB40032203`), § 8 (`LSB40032204`), § 9 (`LSB40032205`), § 10 (`LSB40032206`),
§ 11 (`LSB40032207`), § 12 (`LSB40032208`), § 13 (`LSB40032209`), § 14 (`LSB40032210`), § 15 (`LSB40032211`),
§ 16 (`LSB40032212`), § 17 (`LSB40032213`), § 18 (`LSB40032214`), § 19 (`LSB40032215`), § 20 (`LSB40032216`),
§ 21 (`LSB40032217`), § 22 (`LSB40032218`), § 23 (`LSB40032219`), § 24 (`LSB40032220`), § 25 (`LSB40032221`),
§ 43 (`LSB40032238`).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 7 Abs 4 Satz 2: „Werden die Baulichkeiten innerhalb von 20 Jahren ab Sperrung der Gebühr nicht wieder hergestellt, verfällt die
  aufgespeicherte Gebühr zugunsten des Waldes.“
* § 10 Abs 1: „wobei 1,68 Raummeter Brennholz einem Festmeter Nadelnutzholz mit mindestens 18 cm Zopfstärke gleichzuhalten sind.“
  „sind 1,79 Raummeter Brennholz einem Festmeter Nadelnutzholz gleichzuhalten.“
* § 13 Satz 1: „dass ein Kreuzer österreichischer Währung 16 Cent gleichzustellen ist.“
* § 17 Satz 3: „Ein solcher Antrag kann jedoch, wenn nicht außerordentliche Verhältnisse vorliegen, nur jeweils nach Ablauf von 10
  Jahren gestellt werden.“
* § 19 Satz 2: „es darf aber die Gesamtbelastung der oder des Verpflichtete gegenüber der Urkunde ohne ihre oder seine Zustimmung
  weder vergrößert noch ohne Zustimmung der Berechtigten verkleinert werden.“
* § 43 Abs 1 Satz 1: „Vorausbezüge von Holz- und Streugebühren sind zulässig, wenn durch sie der Holzvorrat des Waldes nicht
  gefährdet und die Gebühren anderer Berechtigter nicht beeinträchtigt werden“ (oder wenn sie zur Vermeidung drohender
  Restringierungen erforderlich sind).

## Rechtsprechung

Zum S.ERG 2027 ist keine Rechtsprechung abgefragt.

## Annahmen

* Vor dem 1. Jänner 2027 antwortet keine Funktion (`none`); das bisherige Recht steht in `SbgSERG.Aenderungen`.
* Geldbeträge in Cent, Zinsfuß in Zehntelprozent (§ 35 Abs 2 nennt keine Zahl).
* § 7 Abs 4 und 5: Die Voraussetzungen (Verfall, Auflassung, Antrag) sind Eingaben.
* § 17: „nach Ablauf von 10 Jahren“ wird in vollendeten Monaten (120) gezählt; der Bezugspunkt (Festsetzung des Preises oder letzter
  Antrag) steht nicht im Gesetz und ist Eingabe.
* § 43 Abs 1: „oder“ verbindet die zwei Wege; fehlen beide, ist die Zulässigkeit offen, weil der Text kein „nur“ sagt.

## Spannungen

**Alte Sachverhalte.** § 66 regelt nur Verfahren. Ob neue Fristen und Verlustfolgen (§ 7 Abs 4 und 5) für vor 2027 begonnene
Sachverhalte gelten, sagt der Text nicht; die Funktionen antworten dann nicht oder `offen`. Beim Nachbezug (§ 43 Abs 4) und bei der
Zehnjahresfrist des § 17 ist der Wortlaut derselbe wie bisher (§§ 40 Abs 4 und 14); ein Stichtag für alte Kürzungen ist nicht modelliert.

**Wortlaut.** § 19 sagt „der oder des Verpflichtete“; § 43 regelt Vorausbezüge ohne die im bisherigen Gesetz (§ 40 Abs 1 Satz 4)
enthaltene Regel, wann ein Vorausbezug dem neuen Eigentümer entgegengehalten werden kann. Was dafür gilt, ist offen.

## Befunde

* Ein Kreuzer gilt als 16 Cent; das Kapital einer Gegenleistung von k Kreuzern bei vier Prozent ist 400 k Cent (`gegenleistung_vier_prozent`).
* Brennholz: 1,68 Raummeter je Festmeter, lang ausgeformt 1,79, außer die Urkunde bestimmt die Deckung des Abgangs durch höherwertiges
  Holz ausdrücklich (`brennholz`).
* Die Gesamtbelastung darf ohne Zustimmung weder wachsen noch schrumpfen (`gesamtbelastungZulaessig`).

## Nicht modelliert

@nicht-modelliert p7@LSB40032203/abs1: Vorrang der Bewirtschaftung der berechtigten Liegenschaft; Zweckbestimmung.
@nicht-modelliert p7@LSB40032203/abs3: Erhaltungspflicht für notwendige eingeforstete Baulichkeiten; Pflicht ohne Zahl.
@nicht-modelliert p7@LSB40032203/abs5/satz3: Berücksichtigung der Wiederbesiedelung von Zulehen; Wertung.
@nicht-modelliert p7@LSB40032203/abs6/satz2: Sinngemäße Anwendung auf nicht landwirtschaftliche Baulichkeiten.
@nicht-modelliert p10@LSB40032206/abs3: Anweisung außerhalb des Einforstungswaldes an nicht ungünstigerem Ort, mit Einvernehmen; keine Zahl.
@nicht-modelliert p12@LSB40032208/abs1: Art des Kulturschutzes (Abzäunung, Verpflockung) und Material der Verpflichteten; Zweckmäßigkeit.
@nicht-modelliert p12@LSB40032208/abs2/satz1: Arbeitsleistungen der Berechtigten auf eigene Kosten; die Aufteilung folgt in Satz 2 bis 4 (`kostenanteil`).
@nicht-modelliert p14@LSB40032210/t1: Grundlage ist das Übereinkommen oder der urkundliche oder sonst belegte Umfang; Beweis.
@nicht-modelliert p15@LSB40032211/abs1/satz1: Gegenstand der Ergänzungsregulierung (Ort, Zeit, Ausmaß, Art); Aufzählung.
@nicht-modelliert p15@LSB40032211/abs2: Zweck: Ergänzung oder Änderung lückenhafter oder veralteter Urkunden; Wertung.
@nicht-modelliert p16@LSB40032212/t1: Gegenstände der Ergänzungsregulierung von Holz und Streu („insbesondere“); auch Verfall nicht angemeldeter oder nicht übernommener Mengen (Z 5), dessen Inhalt das Verfahren bestimmt.
@nicht-modelliert p16@LSB40032212/z1: Angabe der Bezugsorte und der Holzart.
@nicht-modelliert p16@LSB40032212/z2: Anmeldung, Anweisung, Entnahme und Abmaß.
@nicht-modelliert p16@LSB40032212/z3: Menge, Beschaffenheit und Preis.
@nicht-modelliert p16@LSB40032212/z4: Änderung der Bewirtschaftung des belasteten Waldes.
@nicht-modelliert p16@LSB40032212/z5: Vor- und Nachbezug und Verfall; der Inhalt wird im Verfahren bestimmt.
@nicht-modelliert p16@LSB40032212/z6: Elementarholzbezüge und subsidiäre Rechte.
@nicht-modelliert p17@LSB40032213/t1/satz1: Anpassung des Preises an die Verhältnisse; Wertung ohne Maßstab in Zahlen.
@nicht-modelliert p18@LSB40032214/t1: Wahl der Bezugsorte; Abwägung.
@nicht-modelliert p19@LSB40032215/t1/satz1: Regulierungsurkunde in erster Linie maßgebend; Rangregel.
@nicht-modelliert p20@LSB40032216/t1: Feststellung des Elementarholzanspruchs in der Ergänzungsregulierung; Verfahren.
@nicht-modelliert p21@LSB40032217/abs1: Gegenstände der Ergänzungsregulierung von Weiderechten (Z 1 bis 11, „insbesondere“).
@nicht-modelliert p21@LSB40032217/abs2/satz1: Kosten tragen die Begünstigten; die Aufteilung folgt in Satz 2.
@nicht-modelliert p21@LSB40032217/abs3/satz2: Ermittlung der Größe aus Gutachten, Anmeldungsbögen und Kataster; Beweis.
@nicht-modelliert p21@LSB40032217/abs3/satz3: Ergänzung der Grundlagen durch Unterlagen der Parteien.
@nicht-modelliert p23@LSB40032219/abs2/satz1: Zuerst die urkundlichen Aushilfsgrundstücke; im Ergebnistyp benannt.
@nicht-modelliert p24@LSB40032220/abs1/satz2: Befreiung der übrigen Grundstücke nach Möglichkeit; Ziel.
@nicht-modelliert p24@LSB40032220/abs1/satz3: Heranziehung unbelasteter Grundstücke, auch ohne Zustimmung, wenn anders nicht durchführbar; Wertung.
@nicht-modelliert p24@LSB40032220/abs1/satz4: Ermittlung nach § 29; Verweis.
@nicht-modelliert p24@LSB40032220/abs1/satz5: Höhere Bestoßung durch bessere Pflege ist keine Erweiterung der Last; Folge in `abloesungsziffer`.
@nicht-modelliert p24@LSB40032220/abs2: Zäune sinngemäß nach § 12.
@nicht-modelliert p24@LSB40032220/abs3: Entscheidung über Wald- oder Weideboden nach Anhörung der Forstbehörde und Mitteilung an die Bezirksverwaltungsbehörde; Verfahren.
@nicht-modelliert p25@LSB40032221/t1: §§ 15 bis 24 gelten sinngemäß für die erste Regulierung.
@nicht-modelliert p43@LSB40032238/abs1/satz2: Pflichtangaben einvernehmlicher Regelungen; Inhalt.
@nicht-modelliert p43@LSB40032238/abs2/satz1: Verhalten zur Abnahme von Vorausbezügen bei Schadensfällen; Ermessen.
@nicht-modelliert p43@LSB40032238/abs2/satz2: Vorausbezug auf die nächste Abrechnungsperiode für größere Maßnahmen; ‚können … in Anspruch nehmen‘ im erforderlichen Ausmaß.

Mutationstest (31. 12. 2026): 249 Mutanten, 201 gültig, alle getötet. Der Satz `auftrieb_unerheblich` hat keinen brechenden
Mutanten (Unerheblichkeit eines Umstands, beide Seiten ändern sich gleich); `abloesungsziffer` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 25 und 43 S.ERG 2027 (Salzburg): Ausübung, Brennholz, Gegenleistung, Regulierung, Vorausbezug | `gegenleistung_vier_prozent`, `brennholz_lang_mehr`

namespace AustrianLawLean.SbgSERG.Nutzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Einforstung (ab)
open AustrianLawLean.SbgSERG.Bestand (beginn)

/-- Die Art des Bezugs für § 7 Abs 2. -/
inductive Bezugsart where
  /-- Sonstige Holz- und Streumengen und Aufarbeitungsvorschriften für Brennholz. -/
  | sonstige
  /-- Bedarfsholzbezüge einschließlich Elementarholz. -/
  | bedarfsholz
  /-- Boden- und Laubstreu. -/
  | streu
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Sind Urkundenklauseln, die der freien Weiterverwendung entgegenstehen oder Aufarbeitung im Wald vorschreiben, aufgehoben?
Für Bedarfsholzbezüge einschließlich Elementarholz und für Boden- und Laubstreu gilt das nicht („Dies gilt jedoch nicht“): die
Aufhebung nach diesem Absatz tritt nicht ein (`nein`); § 9 bleibt unberührt. @key p7@LSB40032203/abs2/satz1 @key p7@LSB40032203/abs2/satz2 -/
def urkundenklauselAufgehoben (stichtag : Datum) (art : Bezugsart) : Option Wertung :=
  ab beginn stichtag (match art with | .sonstige => .ja | _ => .nein)

example : urkundenklauselAufgehoben ⟨2027, 1, 1⟩ .sonstige = some .ja := by decide
example : urkundenklauselAufgehoben ⟨2027, 1, 1⟩ .bedarfsholz = some .nein := by decide
example : urkundenklauselAufgehoben ⟨2027, 1, 1⟩ .streu = some .nein := by decide
example : urkundenklauselAufgehoben ⟨2026, 12, 31⟩ .sonstige = none := by decide

/-- § 7 Abs 2 Satz 3: Für die freie Weiterverwendung ist keine Entschädigung zu leisten (Betrag 0 Cent).
@key p7@LSB40032203/abs2/satz3 -/
def entschaedigungWeiterverwendung (stichtag : Datum) : Option Nat := ab beginn stichtag 0

example : entschaedigungWeiterverwendung ⟨2027, 1, 1⟩ = some 0 := by decide

/-- § 7 Abs 4 Satz 1: Lassen die Berechtigten eine notwendige eingeforstete Baulichkeit (oder Teile) verfallen, hat die Behörde auf Antrag
die laufende Gebühr zu sperren und die Aufspeicherung zu verfügen. `ja` bei Verfall und Antrag; sonst `offen` (der Satz sagt nichts).
@key p7@LSB40032203/abs4/satz1 -/
def sperrungZuVerfuegen (stichtag : Datum) (verfallenGelassen antrag : Bool) : Option Wertung :=
  ab beginn stichtag (if verfallenGelassen && antrag then .ja else .offen)

example : sperrungZuVerfuegen ⟨2027, 1, 1⟩ true true = some .ja := by decide
example : sperrungZuVerfuegen ⟨2027, 1, 1⟩ true false = some .offen := by decide
example : sperrungZuVerfuegen ⟨2027, 1, 1⟩ false true = some .offen := by decide

/-- § 7 Abs 4 Satz 2 und 3, Abs 5 Satz 4: Der Tag, bis zu dem die Baulichkeit wiederhergestellt sein muss: 20 Jahre ab Sperrung, um
`aufschubJahre` (höchstens 15, auf rechtzeitigen Antrag bei glaubhaften Gründen) verlängert. `none` vor 2027, bei mehr als 15 Jahren und
bei einer Sperrung vor dem 1. Jänner 2027: § 66 sagt nicht, ob die Frist für sie weiterläuft (das bisherige § 5 Abs 4 kannte dieselben
20 Jahre). Der Verfall betrifft die höchstens für 20 Jahre aufgespeicherte Gebühr.
@key p7@LSB40032203/abs4/satz2 @key p7@LSB40032203/abs4/satz3 @key p7@LSB40032203/abs5/satz4 -/
def verfallsfrist (stichtag sperrung : Datum) (aufschubJahre : Nat) : Option Datum :=
  if aufschubJahre ≤ 15 ∧ Datum.le beginn sperrung = true then ab beginn stichtag (Datum.plusJahre sperrung (20 + aufschubJahre))
  else none

example : verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 0 = some ⟨2047, 2, 1⟩ := by decide
example : verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 15 = some ⟨2062, 2, 1⟩ := by decide
example : verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ 16 = none := by decide
example : verfallsfrist ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 0 = some ⟨2047, 1, 1⟩ := by decide
example : verfallsfrist ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ 0 = none := by decide

/-- § 7 Abs 4 Satz 4 und Abs 5 Satz 5: Nach Fristablauf sind die Rechte auf Antrag in Geld abzulösen, „soweit“ die Baulichkeit vorher
nicht wiederhergestellt wurde und die Rechte nicht im Rahmen einer Gesamtablösung abgelöst wurden. `fristBeginn` ist der Tag, an dem die
Frist begonnen hat (Sperrung); vor dem 1. Jänner 2027 `offen` (§ 66 regelt den Übergang nicht). `ja` nur, wenn Frist abgelaufen, nicht
wiederhergestellt, nicht abgelöst und Antrag; sonst `nein` (dieser Satz).
@key p7@LSB40032203/abs4/satz4 @key p7@LSB40032203/abs5/satz5 -/
def abloesungNachFrist (stichtag fristBeginn : Datum) (fristAbgelaufen wiederhergestellt gesamtabloesung antrag : Bool) :
    Option Wertung :=
  ab beginn stichtag
    (if Datum.lt fristBeginn beginn then .offen
     else if fristAbgelaufen && !wiederhergestellt && !gesamtabloesung && antrag then .ja else .nein)

example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 2, 1⟩ true false false true = some .ja := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 2, 1⟩ true true false true = some .nein := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 2, 1⟩ true false true true = some .nein := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 2, 1⟩ true false false false = some .nein := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 2, 1⟩ false false false true = some .nein := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2027, 1, 1⟩ true false false true = some .ja := by decide
example : abloesungNachFrist ⟨2048, 1, 1⟩ ⟨2020, 2, 1⟩ true false false true = some .offen := by decide

/-- § 7 Abs 5 Satz 1 und 2: Ist eine notwendige eingeforstete Baulichkeit aufgelassen oder zugrunde gegangen, hat die Behörde auf Antrag
das Ruhen der Gebühr bis zu 20 Jahren zu verfügen (Ergebnis: die höchste Dauer in Jahren). Ist aus glaubhaften Gründen die
Wiedererrichtung zu erwarten, ist stattdessen zu sperren und aufzuspeichern. `none`, wenn eine Voraussetzung fehlt oder die
Wiedererrichtung zu erwarten ist. @key p7@LSB40032203/abs5/satz1 @key p7@LSB40032203/abs5/satz2 -/
def ruhenHoechstens (stichtag : Datum) (aufgelassenOderUntergegangen antrag wiedererrichtungZuErwarten : Bool) : Option Nat :=
  if aufgelassenOderUntergegangen && antrag && !wiedererrichtungZuErwarten then ab beginn stichtag 20 else none

example : ruhenHoechstens ⟨2027, 1, 1⟩ true true false = some 20 := by decide
example : ruhenHoechstens ⟨2027, 1, 1⟩ false true false = none := by decide
example : ruhenHoechstens ⟨2027, 1, 1⟩ true false false = none := by decide
example : ruhenHoechstens ⟨2027, 1, 1⟩ true true true = none := by decide

/-- § 7 Abs 6 Satz 1: Bei betrieblich begründeter Auflassung, Zusammenlegung oder Änderung ohne wesentliche Verminderung des
Betriebsumfangs kann der Verpflichtete Sperrung, Ruhen oder Ablösung von Teilgebühren gegen den Willen des Berechtigten nicht verlangen.
`nein` in diesem Fall; sonst `offen`. @key p7@LSB40032203/abs6/satz1 -/
def verlangenDesVerpflichteten (stichtag : Datum) (betrieblich : Bool) (wesentlichVermindert berechtigterDagegen : Wertung) :
    Option Wertung :=
  ab beginn stichtag
    (if betrieblich = true ∧ wesentlichVermindert = .nein ∧ berechtigterDagegen = .ja then .nein else .offen)

example : verlangenDesVerpflichteten ⟨2027, 1, 1⟩ true .nein .ja = some .nein := by decide
example : verlangenDesVerpflichteten ⟨2027, 1, 1⟩ true .ja .ja = some .offen := by decide
example : verlangenDesVerpflichteten ⟨2027, 1, 1⟩ false .nein .ja = some .offen := by decide
example : verlangenDesVerpflichteten ⟨2026, 12, 31⟩ true .nein .ja = none := by decide

/-- § 7 Abs 6 Satz 3: Kommt es in einem Fall des Satzes 1 oder 2 zu keiner Ablösung, kann Kalk- und Ziegelholz auch nicht unter Berufung
auf die Regulierungsurkunde verlangt werden (`nein`); sonst sagt der Satz nichts (`offen`). @key p7@LSB40032203/abs6/satz3 -/
def kalkZiegelholzVerlangbar (stichtag : Datum) (fallDesAbsatzes abgeloest : Bool) : Option Wertung :=
  ab beginn stichtag (if fallDesAbsatzes && !abgeloest then .nein else .offen)

example : kalkZiegelholzVerlangbar ⟨2027, 1, 1⟩ true false = some .nein := by decide
example : kalkZiegelholzVerlangbar ⟨2027, 1, 1⟩ true true = some .offen := by decide
example : kalkZiegelholzVerlangbar ⟨2027, 1, 1⟩ false false = some .offen := by decide

/-- Was der Berechtigte zum Ausüben seiner Rechte benützen will (§ 8). -/
inductive Anlage where
  | forststrasse
  | sonstigeBringung
  | materialseilbahn
  deriving DecidableEq, Repr

/-- Die Art des Rechtes, das ausgeübt wird (§ 8). -/
inductive Rechtsart where
  | holz
  | weide
  | streu
  | andereFeldservitut
  deriving DecidableEq, Repr

/-- § 8 Satz 1: Holz-, Weide- und Streubezugsrecht schließen die unentgeltliche Benützung der Forststraßen und sonstigen
Bringungsanlagen zur Ausübung dieser Rechte ein, ausgenommen forstliche Materialseilbahnen. Für die Seilbahn ist das Ergebnis `nein`;
für andere Rechte oder einen anderen Zweck sagt der Satz nichts (`offen`).
@key p8@LSB40032204/t1/satz1
@nicht-modelliert p8@LSB40032204/t1/satz2: Beitrag der Eigentümer von Ablösegrundstücken zu den Erhaltungskosten nach Vorteil, wenn nichts vereinbart ist; Anteil Wertung. -/
def benuetzungEingeschlossen (stichtag : Datum) (recht : Rechtsart) (zurAusuebung : Bool) (a : Anlage) : Option Wertung :=
  ab beginn stichtag
    (if a = .materialseilbahn then .nein
     else if recht ≠ .andereFeldservitut ∧ zurAusuebung = true then .ja else .offen)

example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .holz true .forststrasse = some .ja := by decide
example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .weide true .sonstigeBringung = some .ja := by decide
example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .streu true .forststrasse = some .ja := by decide
example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .holz true .materialseilbahn = some .nein := by decide
example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .holz false .forststrasse = some .offen := by decide
example : benuetzungEingeschlossen ⟨2027, 1, 1⟩ .andereFeldservitut true .forststrasse = some .offen := by decide
example : benuetzungEingeschlossen ⟨2026, 12, 31⟩ .holz true .forststrasse = none := by decide

/-- § 9 Satz 1 und 2: Bedarfsholzentschädigung bei anderer Bauweise: Wert des zuzuerkennenden Holzes am Stock, begrenzt durch den Wert
der erforderlichen Baustoffe (Cent). `holzwert` ist der Wert der Menge, die in Holz nötig gewesen wäre. `none`, wenn kein Bedarfsholzrecht,
der Anspruch zum Tragen kommt oder kein Antrag vorliegt. @key p9@LSB40032205/t1/satz1 @key p9@LSB40032205/t1/satz2 -/
def bedarfsholzEntschaedigung (stichtag : Datum) (bedarfsholzrecht wegenBauweiseEntfallen antrag : Bool)
    (holzwert baustoffwert : Nat) : Option Nat :=
  if bedarfsholzrecht && wegenBauweiseEntfallen && antrag then ab beginn stichtag (Nat.min holzwert baustoffwert) else none

example : bedarfsholzEntschaedigung ⟨2027, 1, 1⟩ true true true 5000 3000 = some 3000 := by decide
example : bedarfsholzEntschaedigung ⟨2027, 1, 1⟩ true true true 2000 3000 = some 2000 := by decide
example : bedarfsholzEntschaedigung ⟨2027, 1, 1⟩ false true true 2000 3000 = none := by decide
example : bedarfsholzEntschaedigung ⟨2027, 1, 1⟩ true false true 2000 3000 = none := by decide
example : bedarfsholzEntschaedigung ⟨2027, 1, 1⟩ true true false 2000 3000 = none := by decide

/-- § 9 Satz 3: Bei Verbauung eines Gewässers durch eine Wassergenossenschaft (Wasserrechtsgesetz 1959) gebührt den Eigentümern
werkholzberechtigter Liegenschaften (und von Trennstücken daraus) Holz am Stock im Wert von 50 % der Interessentenbeiträge, im Rahmen des
Anspruchs nach Satz 1 (dessen Grenze des Satzes 2 ist in `rahmenCent` einzutragen). Das Paar ist (abgerundet, aufgerundet), weil der Text
keine Rundung nennt. `none`, wenn keine Wassergenossenschaft baut oder die Liegenschaft nicht werkholzberechtigt ist.
@key p9@LSB40032205/t1/satz3 -/
def wasserverbauHolzwert (stichtag : Datum) (wassergenossenschaft werkholzberechtigt : Bool) (beitragCent rahmenCent : Nat) :
    Option (Nat × Nat) :=
  if wassergenossenschaft && werkholzberechtigt then
    ab beginn stichtag (Nat.min (beitragCent / 2) rahmenCent, Nat.min ((beitragCent + 1) / 2) rahmenCent)
  else none

example : wasserverbauHolzwert ⟨2027, 1, 1⟩ true true 1001 100000 = some (500, 501) := by decide
example : wasserverbauHolzwert ⟨2027, 1, 1⟩ true true 1000 100 = some (100, 100) := by decide
example : wasserverbauHolzwert ⟨2027, 1, 1⟩ true true 100 1000 = some (50, 50) := by decide
example : wasserverbauHolzwert ⟨2027, 1, 1⟩ false true 100 1000 = none := by decide
example : wasserverbauHolzwert ⟨2027, 1, 1⟩ true false 100 1000 = none := by decide

/-- § 9 Satz 4: Zum Ausgleich für den zuerkannten Holzbezug ruht der Anspruch auf Bedarfsholz für die erfassten Teile der Baulichkeit,
solange die verwendeten Baustoffe halten; Elementarholz ruht nicht. `ja` bei zuerkanntem Bezug, laufender Haltbarkeit und Bedarfsholz;
`nein` für Elementarholz; sonst `offen`. @key p9@LSB40032205/t1/satz4 -/
def bedarfsholzRuht (stichtag : Datum) (zuerkannt haltbarkeitLaeuft elementarholz : Bool) : Option Wertung :=
  ab beginn stichtag (if elementarholz then .nein else if zuerkannt && haltbarkeitLaeuft then .ja else .offen)

example : bedarfsholzRuht ⟨2027, 1, 1⟩ true true false = some .ja := by decide
example : bedarfsholzRuht ⟨2027, 1, 1⟩ true true true = some .nein := by decide
example : bedarfsholzRuht ⟨2027, 1, 1⟩ false true false = some .offen := by decide
example : bedarfsholzRuht ⟨2027, 1, 1⟩ true false false = some .offen := by decide

/-- Das Ergebnis der Brennholzumrechnung: Raummeter in Hundertsteln, `ausgeschlossen` (nach der Urkunde keine Umrechnung) oder
`nichtGeschuldet` (die urkundliche Menge ist im bestimmten Sortiment gedeckt). -/
inductive Brennholz where
  | raummeter (hundertstel : Nat)
  | ausgeschlossen
  | nichtGeschuldet
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 2 und Abs 1 Satz 1: Raummeter je Festmeter in Hundertsteln, 168 oder bei lang ausgeformtem Rundholz im Festmaß 179.
@key p10@LSB40032206/abs1/satz1 @key p10@LSB40032206/abs1/satz2 -/
def hundertstelJeFestmeter (lang : Bool) : Nat := if lang then 179 else 168

/-- § 10 Abs 1 und 2: Kann das urkundliche Brennholz im bestimmten Sortiment nicht gedeckt werden (`nichtGedeckt`), ist höherwertiges Holz
abzugeben, umgerechnet nach `hundertstelJeFestmeter`; unzulässig ist die Umrechnung nur, wenn die Urkunde ausdrücklich bestimmt, dass dann
der Abgang durch höherwertiges Holz zu decken ist (`ausdruecklich`). Festmeter sind Nadelnutzholz mit mindestens 18 cm Zopfstärke
(Eingabe). @key p10@LSB40032206/abs2 -/
def brennholz (stichtag : Datum) (nichtGedeckt ausdruecklich lang : Bool) (festmeter : Nat) : Option Brennholz :=
  ab beginn stichtag
    (if !nichtGedeckt then .nichtGeschuldet else if ausdruecklich then .ausgeschlossen
     else .raummeter (festmeter * hundertstelJeFestmeter lang))

example : brennholz ⟨2027, 1, 1⟩ true false false 1 = some (.raummeter 168) := by decide
example : brennholz ⟨2027, 1, 1⟩ true false true 10 = some (.raummeter 1790) := by decide
example : brennholz ⟨2027, 1, 1⟩ true true true 10 = some .ausgeschlossen := by decide
example : brennholz ⟨2027, 1, 1⟩ false false true 10 = some .nichtGeschuldet := by decide
example : brennholz ⟨2026, 12, 31⟩ true false false 1 = none := by decide

/-- Lang ausgeformtes Holz ergibt je Festmeter mehr Raummeter. -/
theorem brennholz_lang_mehr (f : Nat) (hf : 0 < f) : f * hundertstelJeFestmeter false < f * hundertstelJeFestmeter true := by
  show f * 168 < f * 179
  omega

/-- § 11: Bei gemeinsamer Anmeldung wird die gemessene Gesamtmenge im Verhältnis der angemeldeten Mengen angerechnet: Zähler und Nenner
der Anrechnung des Einzelnen (ungerundet). `none` ohne angemeldete Menge oder wenn die eigene die Summe übersteigt.
@key p11@LSB40032207/t1/satz2
@nicht-modelliert p11@LSB40032207/t1/satz1: Soll-Vorschrift zur gemeinsamen Anweisung; keine Rechtsfolge. -/
def anrechnung (stichtag : Datum) (gesamtGemessen eigeneAnmeldung summeAnmeldungen : Nat) : Option (Nat × Nat) :=
  if 0 < summeAnmeldungen ∧ eigeneAnmeldung ≤ summeAnmeldungen then
    ab beginn stichtag (gesamtGemessen * eigeneAnmeldung, summeAnmeldungen)
  else none

example : anrechnung ⟨2027, 1, 1⟩ 90 1 3 = some (90, 3) := by decide
example : anrechnung ⟨2027, 1, 1⟩ 90 4 3 = none := by decide
example : anrechnung ⟨2027, 1, 1⟩ 90 0 0 = none := by decide
example : anrechnung ⟨2027, 1, 1⟩ 90 1 1 = some (90, 1) := by decide
example : anrechnung ⟨2027, 1, 1⟩ 90 2 3 = some (180, 3) := by decide

/-- § 12 Abs 2 Satz 2 bis 4 und § 21 Abs 2 Satz 2: Anteil an Kosten in Zähler und Nenner. Ohne Vereinbarung (bei Vereinbarung `none`, dann
gilt diese) im urkundlichen Verhältnis der Weiderechte (`eigene` von `alle`), bei nicht aufgeteilten Weiderechten zu gleichen Teilen (1 von
`zahl`). @key p12@LSB40032208/abs2/satz2 @key p12@LSB40032208/abs2/satz3 @key p12@LSB40032208/abs2/satz4 @key p21@LSB40032217/abs2/satz2 -/
def kostenanteil (stichtag : Datum) (vereinbart aufgeteilt : Bool) (eigene alle zahl : Nat) : Option (Nat × Nat) :=
  if vereinbart then none
  else if aufgeteilt then (if eigene ≤ alle ∧ 0 < alle then ab beginn stichtag (eigene, alle) else none)
  else (if 0 < zahl then ab beginn stichtag (1, zahl) else none)

example : kostenanteil ⟨2027, 1, 1⟩ false true 3 10 2 = some (3, 10) := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false false 3 10 4 = some (1, 4) := by decide
example : kostenanteil ⟨2027, 1, 1⟩ true true 3 10 2 = none := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false true 11 10 2 = none := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false false 3 10 0 = none := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false true 1 1 2 = some (1, 1) := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false true 0 0 2 = none := by decide
example : kostenanteil ⟨2027, 1, 1⟩ false false 3 10 1 = some (1, 1) := by decide

/-- § 13 Satz 1: Gegenleistung in Cent, ein Kreuzer österreichischer Währung gilt als 16 Cent. Gilt mit und ohne Verfahren.
@key p13@LSB40032209/t1/satz1 -/
def gegenleistungCent (stichtag : Datum) (kreuzer : Nat) : Option Nat := ab beginn stichtag (kreuzer * 16)

example : gegenleistungCent ⟨2027, 1, 1⟩ 10 = some 160 := by decide
example : gegenleistungCent ⟨2026, 12, 31⟩ 10 = none := by decide

/-- § 13 Satz 2: Die Gegenleistungen sind, mit oder ohne Ergänzungsregulierung, auf Antrag der verpflichteten **oder** der berechtigten
Seite in Geld abzulösen. `ja` bei einem Antrag; sonst `offen` (kein „nur“). @key p13@LSB40032209/t1/satz2 -/
def gegenleistungAbzuloesen (stichtag : Datum) (antragVerpflichtete antragBerechtigte : Bool) : Option Wertung :=
  ab beginn stichtag (if antragVerpflichtete || antragBerechtigte then .ja else .offen)

example : gegenleistungAbzuloesen ⟨2027, 1, 1⟩ true false = some .ja := by decide
example : gegenleistungAbzuloesen ⟨2027, 1, 1⟩ false true = some .ja := by decide
example : gegenleistungAbzuloesen ⟨2027, 1, 1⟩ false false = some .offen := by decide

/-- § 13 Satz 3 (und § 37): Kapital des Jahresbetrags bei einem Zinsfuß in Zehntelprozent (§ 35 Abs 2). `none`, wenn die Division nicht
aufgeht oder der Zinsfuß null ist. @key p13@LSB40032209/t1/satz3 -/
def gegenleistungKapital (stichtag : Datum) (kreuzer zinsZehntel : Nat) : Option Nat :=
  match gegenleistungCent stichtag kreuzer with
  | some c => AustrianLawLean.Einforstung.kapital c zinsZehntel
  | none => none

example : gegenleistungKapital ⟨2027, 1, 1⟩ 10 40 = some 4000 := by decide
example : gegenleistungKapital ⟨2027, 1, 1⟩ 10 0 = none := by decide

/-- Bei vier Prozent ergeben k Kreuzer 400 k Cent Kapital. -/
theorem gegenleistung_vier_prozent (s : Datum) (k : Nat) (hs : Datum.le beginn s = true) :
    gegenleistungKapital s k 40 = some (k * 16 * 25) := by
  unfold gegenleistungKapital gegenleistungCent ab
  simp only [hs, ↓reduceIte]
  exact AustrianLawLean.Einforstung.kapital_vier_prozent (k * 16)

/-- § 15 Abs 1 Satz 2 und 3: Die Ergänzungsregulierung darf urkundlich festgelegte Rechte weder schmälern noch erweitern; für nur einen
Teil der Berechtigten ist sie nur zulässig, wenn die übrigen nicht beeinträchtigt werden. `nein` bei Verstoß; sonst `offen`.
@key p15@LSB40032211/abs1/satz2 @key p15@LSB40032211/abs1/satz3 -/
def ergaenzungZulaessig (stichtag : Datum) (schmaelertOderErweitert : Wertung) (nurTeil : Bool) (uebrigeBeeintraechtigt : Wertung) :
    Option Wertung :=
  ab beginn stichtag
    (if schmaelertOderErweitert = .ja ∨ (nurTeil = true ∧ uebrigeBeeintraechtigt = .ja) then .nein else .offen)

example : ergaenzungZulaessig ⟨2027, 1, 1⟩ .ja false .nein = some .nein := by decide
example : ergaenzungZulaessig ⟨2027, 1, 1⟩ .nein true .ja = some .nein := by decide
example : ergaenzungZulaessig ⟨2027, 1, 1⟩ .nein false .ja = some .offen := by decide
example : ergaenzungZulaessig ⟨2027, 1, 1⟩ .nein true .nein = some .offen := by decide
example : ergaenzungZulaessig ⟨2026, 12, 31⟩ .ja false .nein = none := by decide

/-- § 17 Satz 3: Ein Antrag auf Änderung des Bezugspreises kann ohne außerordentliche Verhältnisse „nur“ nach Ablauf von zehn Jahren
gestellt werden. `nein` bei weniger als 120 Monaten seit dem Bezugspunkt ohne außerordentliche Verhältnisse; sonst `offen` (der Preis
„kann“ abgeändert werden; § 17 Satz 2 nennt geänderte Verhältnisse, schließt andere Fälle aber nicht mit „nur“ aus).
@key p17@LSB40032213/t1/satz2 @key p17@LSB40032213/t1/satz3 -/
def preisAntrag (stichtag : Datum) (ausserordentlich : Wertung) (monate : Nat) : Option Wertung :=
  ab beginn stichtag (if monate < 120 ∧ ausserordentlich = .nein then .nein else .offen)

example : preisAntrag ⟨2027, 1, 1⟩ .nein 119 = some .nein := by decide
example : preisAntrag ⟨2027, 1, 1⟩ .nein 120 = some .offen := by decide
example : preisAntrag ⟨2027, 1, 1⟩ .ja 1 = some .offen := by decide
example : preisAntrag ⟨2027, 1, 1⟩ .offen 1 = some .offen := by decide
example : preisAntrag ⟨2026, 12, 31⟩ .nein 119 = none := by decide

/-- § 19 Satz 2: Eine Neuregelung darf die Gesamtbelastung gegenüber der Urkunde ohne Zustimmung des Verpflichteten nicht vergrößern und
ohne Zustimmung der Berechtigten nicht verkleinern. `nein` bei fehlender Zustimmung; sonst `offen` (auch die übrigen Voraussetzungen).
@key p19@LSB40032215/t1/satz2 -/
def gesamtbelastungZulaessig (stichtag : Datum) (urkunde neu : Nat) (verpflichteterStimmtZu berechtigteStimmenZu : Bool) :
    Option Wertung :=
  ab beginn stichtag
    (if (urkunde < neu ∧ verpflichteterStimmtZu = false) ∨ (neu < urkunde ∧ berechtigteStimmenZu = false) then .nein else .offen)

example : gesamtbelastungZulaessig ⟨2027, 1, 1⟩ 100 101 false true = some .nein := by decide
example : gesamtbelastungZulaessig ⟨2027, 1, 1⟩ 100 101 true false = some .offen := by decide
example : gesamtbelastungZulaessig ⟨2027, 1, 1⟩ 100 99 true false = some .nein := by decide
example : gesamtbelastungZulaessig ⟨2027, 1, 1⟩ 100 99 false true = some .offen := by decide
example : gesamtbelastungZulaessig ⟨2027, 1, 1⟩ 100 100 false false = some .offen := by decide
example : gesamtbelastungZulaessig ⟨2026, 12, 31⟩ 100 101 false true = none := by decide

/-- § 21 Abs 3 Satz 1 (auch § 29 Abs 1 Satz 4, § 35 Abs 2 Satz 3): Nicht aufgeteilte Weiderechte werden ohne Übereinkommen nach dem
Größenverhältnis der urkundlich berechtigten Liegenschaften aufgeteilt: Zähler und Nenner. `none` bei Übereinkommen.
@key p21@LSB40032217/abs3/satz1 -/
def weiderechtAnteil (stichtag : Datum) (uebereinkommen : Bool) (eigeneGroesse alleGroessen : Nat) : Option (Nat × Nat) :=
  if uebereinkommen then none
  else if eigeneGroesse ≤ alleGroessen ∧ 0 < alleGroessen then ab beginn stichtag (eigeneGroesse, alleGroessen) else none

example : weiderechtAnteil ⟨2027, 1, 1⟩ false 5 20 = some (5, 20) := by decide
example : weiderechtAnteil ⟨2027, 1, 1⟩ true 5 20 = none := by decide
example : weiderechtAnteil ⟨2027, 1, 1⟩ false 21 20 = none := by decide
example : weiderechtAnteil ⟨2027, 1, 1⟩ false 1 1 = some (1, 1) := by decide
example : weiderechtAnteil ⟨2027, 1, 1⟩ false 0 0 = none := by decide

/-- § 22: Die Ausübung einer Gruppe kann auf Teile des Gebietes verwiesen werden, wenn zweckmäßig und für Berechtigte und Verpflichtete
nicht nachteilig; fehlt eines, `nein`, sonst `offen` („kann“). @key p22@LSB40032218/t1 -/
def gruppenverweisung (stichtag : Datum) (zweckmaessig nachteilig : Wertung) : Option Wertung :=
  ab beginn stichtag (if zweckmaessig = .nein ∨ nachteilig = .ja then .nein else .offen)

example : gruppenverweisung ⟨2027, 1, 1⟩ .nein .nein = some .nein := by decide
example : gruppenverweisung ⟨2027, 1, 1⟩ .ja .ja = some .nein := by decide
example : gruppenverweisung ⟨2027, 1, 1⟩ .ja .nein = some .offen := by decide

/-- § 23 Abs 1: Ersatz wird geschuldet, wenn die Rechte nicht gedeckt sind, bei Wald wegen Bewirtschaftung ohne Rücksicht auf die Rechte
oder Verschulden des Verpflichteten, sonst (nicht Wald) nur bei Verschulden. Ist eine Tatsache offen, offen.
@key p23@LSB40032219/abs1/satz1 @key p23@LSB40032219/abs1/satz2 @key p23@LSB40032219/abs1/satz3 -/
def ersatzpflicht (stichtag : Datum) (ungedeckt : Wertung) (wald : Bool) (bewirtschaftung verschulden : Wertung) : Option Wertung :=
  ab beginn stichtag
    (let grund : Wertung :=
       if verschulden = .ja ∨ (wald = true ∧ bewirtschaftung = .ja) then .ja
       else if verschulden = .nein ∧ (wald = false ∨ bewirtschaftung = .nein) then .nein
       else .offen
     if ungedeckt = .nein ∨ grund = .nein then .nein
     else if ungedeckt = .ja ∧ grund = .ja then .ja else .offen)

example : ersatzpflicht ⟨2027, 1, 1⟩ .ja true .ja .nein = some .ja := by decide
example : ersatzpflicht ⟨2027, 1, 1⟩ .ja true .nein .ja = some .ja := by decide
example : ersatzpflicht ⟨2027, 1, 1⟩ .ja false .ja .nein = some .nein := by decide
example : ersatzpflicht ⟨2027, 1, 1⟩ .ja false .nein .ja = some .ja := by decide
example : ersatzpflicht ⟨2027, 1, 1⟩ .nein true .ja .ja = some .nein := by decide
example : ersatzpflicht ⟨2027, 1, 1⟩ .ja true .offen .nein = some .offen := by decide
example : ersatzpflicht ⟨2026, 12, 31⟩ .ja true .ja .nein = none := by decide

/-- Die Form des Ersatzes nach § 23 Abs 2 in ihrer Reihenfolge. -/
inductive Ersatzform where
  | aushilfsgrundstueck
  | anderesGrundstueckOderNaturalersatz
  | rente
  | geldabloesung
  deriving DecidableEq, Repr

/-- § 23 Abs 2: Zuerst die Aushilfsgrundstücke, dann ein anderes Grundstück oder Naturalersatz (auch ohne Zustimmung), sonst, ohne
Übereinkommen, eine jährliche Rente, die auf der verpflichteten Liegenschaft sicherzustellen ist, sofern keine Geldablösung nach dem
3. Abschnitt stattfindet. `none`, wenn ein Übereinkommen erreicht ist (dann dessen Inhalt).
@key p23@LSB40032219/abs2/satz2 @key p23@LSB40032219/abs2/satz3 -/
def ersatzform (stichtag : Datum) (aushilfeReicht naturalersatzMoeglich uebereinkommen geldabloesung : Bool) : Option Ersatzform :=
  if aushilfeReicht then ab beginn stichtag .aushilfsgrundstueck
  else if naturalersatzMoeglich then ab beginn stichtag .anderesGrundstueckOderNaturalersatz
  else if uebereinkommen then none
  else ab beginn stichtag (if geldabloesung then .geldabloesung else .rente)

example : ersatzform ⟨2027, 1, 1⟩ true false false false = some .aushilfsgrundstueck := by decide
example : ersatzform ⟨2027, 1, 1⟩ false true false false = some .anderesGrundstueckOderNaturalersatz := by decide
example : ersatzform ⟨2027, 1, 1⟩ false false true false = none := by decide
example : ersatzform ⟨2027, 1, 1⟩ false false false false = some .rente := by decide
example : ersatzform ⟨2027, 1, 1⟩ false false false true = some .geldabloesung := by decide

/-- § 24 Abs 1 Satz 1 und 6: Bei einer späteren Ablösung zählt die urkundliche Berechtigungsziffer, nicht die höhere Auftriebsziffer nach
der Trennung von Wald und Weide. @key p24@LSB40032220/abs1/satz6
@nicht-modelliert p24@LSB40032220/abs1/satz1: Trennung von Wald und Weide ist auf Antrag „anzustreben“; kein Anspruch. -/
def abloesungsziffer (stichtag : Datum) (urkundlich _auftrieb : Nat) : Option Nat := ab beginn stichtag urkundlich

/-- Die höhere Auftriebsziffer ist unerheblich. -/
theorem auftrieb_unerheblich (s : Datum) (u a b : Nat) : abloesungsziffer s u a = abloesungsziffer s u b := rfl

example : abloesungsziffer ⟨2027, 1, 1⟩ 10 25 = some 10 := by decide

/-- § 43 Abs 1 Satz 1: Vorausbezüge sind zulässig, wenn Holzvorrat und Gebühren anderer nicht berührt werden oder sie zur Vermeidung
drohender Restringierungen erforderlich sind. `ja` bei einem der Wege; sonst `offen` (kein „nur“ im Text).
@key p43@LSB40032238/abs1/satz1 -/
def vorausbezugZulaessig (stichtag : Datum) (vorratGefaehrdet andereBeeintraechtigt gegenRestringierung : Wertung) : Option Wertung :=
  ab beginn stichtag
    (if (vorratGefaehrdet = .nein ∧ andereBeeintraechtigt = .nein) ∨ gegenRestringierung = .ja then .ja else .offen)

example : vorausbezugZulaessig ⟨2027, 1, 1⟩ .nein .nein .nein = some .ja := by decide
example : vorausbezugZulaessig ⟨2027, 1, 1⟩ .ja .nein .ja = some .ja := by decide
example : vorausbezugZulaessig ⟨2027, 1, 1⟩ .ja .nein .nein = some .offen := by decide
example : vorausbezugZulaessig ⟨2026, 12, 31⟩ .nein .nein .nein = none := by decide

/-- § 43 Abs 3: Verhältnismäßiger Abzug (Restringierung), wenn der Ertrag die urkundlichen Gebühren aller nicht deckt: Zähler und Nenner
der gekürzten Gebühr. `none`, wenn der Ertrag reicht (kein Abzug nach diesem Satz), ein anderes Übereinkommen getroffen wurde oder der
unbedeckte Teil bei dauernder Unzulänglichkeit abgelöst wird. @key p43@LSB40032238/abs3 -/
def restringierung (stichtag : Datum) (uebereinkommen abgeloest : Bool) (eigeneGebuehr alleGebuehren ertrag : Nat) :
    Option (Nat × Nat) :=
  if uebereinkommen = false ∧ abgeloest = false ∧ ertrag < alleGebuehren ∧ eigeneGebuehr ≤ alleGebuehren then
    ab beginn stichtag (eigeneGebuehr * ertrag, alleGebuehren)
  else none

example : restringierung ⟨2027, 1, 1⟩ false false 30 100 80 = some (2400, 100) := by decide
example : restringierung ⟨2027, 1, 1⟩ false false 30 100 100 = none := by decide
example : restringierung ⟨2027, 1, 1⟩ true false 30 100 80 = none := by decide
example : restringierung ⟨2027, 1, 1⟩ false true 30 100 80 = none := by decide
example : restringierung ⟨2027, 1, 1⟩ false false 101 100 80 = none := by decide
example : restringierung ⟨2027, 1, 1⟩ false false 100 100 80 = some (8000, 100) := by decide

/-- § 43 Abs 4: Nachbezug nach Kürzung wegen unrichtiger forsttechnischer Ansätze: höchstens die Differenz zwischen gekürztem und vollem
Bezug und höchstens aus dem Überschuss, höchstens „drei Wirtschaftsdezennien“ zurück (`dezennienZurueck`, Eingabe, weil die Länge
nicht im Gesetz steht). `none` bei mehr als drei Dezennien oder wenn die Kürzung nicht unter diesen Satz fällt.
@key p43@LSB40032238/abs4 -/
def nachbezug (stichtag : Datum) (falscheAnsaetze : Bool) (ueberschuss gekuerzt voll dezennienZurueck : Nat) : Option Nat :=
  if falscheAnsaetze = true ∧ gekuerzt ≤ voll ∧ dezennienZurueck ≤ 3 then
    ab beginn stichtag (Nat.min ueberschuss (voll - gekuerzt))
  else none

example : nachbezug ⟨2027, 1, 1⟩ true 100 60 80 3 = some 20 := by decide
example : nachbezug ⟨2027, 1, 1⟩ true 5 60 80 1 = some 5 := by decide
example : nachbezug ⟨2027, 1, 1⟩ true 100 60 80 4 = none := by decide
example : nachbezug ⟨2027, 1, 1⟩ false 100 60 80 1 = none := by decide
example : nachbezug ⟨2027, 1, 1⟩ true 100 80 80 1 = some 0 := by decide

end AustrianLawLean.SbgSERG.Nutzung
