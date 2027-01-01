import AustrianLawLean.Grundlagen.Wertung

/-!
# Sozialhilfe-Grundsatzgesetz ab 30. Dezember 2026: Arbeit, Anrechnung, Sanktionen, Härtefälle (§§ 6, 6a, 7, 9 SH-GG)

Grundsatzgesetz (Art 12 B-VG): Die Regeln richten sich an die Landesgesetzgebung. Bis zu ihrem Ausführungsgesetz gelten die heutigen
Regeln des Landes (`SHGG.Bezug2027`). Die Anrechnung der Fassung davor steht in `SHGG.Anrechnung`.

Geändert durch BGBl. I Nr. 148/2026 (Art 1).

Fassung: RIS, Fassung vom 1. Jänner 2027, CC BY 4.0, Sozialhilfe-Grundsatzgesetz (Gesetzesnummer `20010649`): § 6 (`NOR40282945`),
§ 6a (`NOR40282953`), § 7 (`NOR40282946`), § 9 (`NOR40282948`).

Zitate:
* **§ 6a Abs 1 SH-GG:** „Die dauernde Bereitschaft zum Einsatz der Arbeitskraft im Sinne von § 3 Abs. 4 umfasst insbesondere die Bereitschaft zur Annahme einer vom Arbeitsmarktservice vermittelten, nach § 9 des Arbeitslosenversicherungsgesetzes 1977 (AlVG), BGBl. Nr. 609/1977, zumutbaren Beschäftigung und die aktive Teilnahme an Maßnahmen, die der Steigerung der Arbeitsfähigkeit oder der Vermittelbarkeit dienen, insbesondere Maßnahmen zur beruflichen oder medizinischen Wiedereingliederung, zur Aus- und Weiterbildung oder Sprachkurse.“
* **§ 6a Abs 2 Z 2 SH-GG:** „Betreuungspflichten gegenüber Kindern haben, welche das zweite Lebensjahr noch nicht vollendet haben, und keiner Beschäftigung nachgehen können, weil keine geeigneten Betreuungsmöglichkeiten bestehen“
* **§ 7 Abs 4 Satz 3 SH-GG:** „Keiner Anrechnung unterliegen auch freiwillige Geldleistungen der freien Wohlfahrtspflege oder Leistungen von Dritten, die ohne rechtliche Verpflichtung erbracht werden, es sei denn, diese Leistungen werden bereits für einen ununterbrochenen Zeitraum von vier Monaten gewährt oder erreichen ein Ausmaß, sodass keine Leistungen der Sozialhilfe mehr erforderlich wären.“
* **§ 7 Abs 6 Satz 1 SH-GG:** „Personen, die während des Bezuges von Leistungen der Sozialhilfe eine Erwerbstätigkeit aufnehmen, ist ein anrechnungsfreier Freibetrag von 35 % des hieraus erzielten monatlichen Nettoeinkommens und für eine Dauer von 12 Monaten einzuräumen.“
* **§ 7 Abs 8 Z 3 SH-GG:** „soweit das verwertbare Vermögen einer bezugsberechtigten Person einen Wert des Sechsfachen, bei bezugsberechtigten Personen nach § 5 Abs. 3 Z 5 des Zwölffachen des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende nicht übersteigt (Schonvermögen).“
* **§ 9 Abs 3 Z 1 SH-GG:** „Begeht eine bezugsberechtigte Person schuldhafte Verfehlungen gemäß Abs. 3 erster Satz, ist die Leistung um mindestens 25% zu kürzen, mindestens jedoch für die Dauer der Verfehlung.“
* **§ 9 Abs 3 Z 3 Satz 1 SH-GG:** „Ein völliger Entfall ist nur bei wiederholter und beharrlicher Verfehlungzulässig und setzt einen vorherigen schriftlichen Hinweis auf diese Rechtsfolge voraus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Wortlaut von § 9 Abs 3 Z 3 hat im RIS und in der
Kundmachung ‚Verfehlungzulässig‘ ohne Abstand.

## Rechtsprechung

Zur neuen Fassung keine Entscheidung abgefragt. Zu § 7 Abs 1 der Fassung davor (Einkommen unterhaltspflichtiger Angehöriger): VfGH
G 134/2025 u. a. (5. März 2026, `ECLI:AT:VFGH:2026:G134.2025`, verfassungskonforme Auslegung; siehe `SHGG.Anrechnung`).

Hinweis (gelesen, nicht verwertet): Die Abfrage `ris.py judikatur` am 1. Jänner 2027 (nur Rechtssätze) ergab für ‚Sozialhilfe-GrundsatzG §7‘ beim VfGH 7 und beim VwGH 3 Treffer. Gesichtet sind nur
die Köpfe, die Rechtssätze nicht gelesen. Zu §§ 6, 6a und 9 nicht abgefragt.

## Befunde

* **Freibetrag ohne Deckel (`shgg_freibetrag_ist_35_prozent`):** Der Freibetrag bei Erwerbsaufnahme ist genau 35 % (früher ‚bis zu‘); eine
  Deckelung wie in Oberösterreich (20 % des Basiswerts) sieht der neue Text nicht vor.
* **Doppeltes Schonvermögen bei Behinderung (`shgg_schonvermoegen_behinderung_doppelt`):** 12-mal statt 6-mal der Richtsatz.
* **Kürzung mindestens ein Viertel (`shgg_mindestkuerzung_25`):** Bei schuldhafter Verfehlung mindestens 25 %, bei der dritten Stufe nur mit
  wiederholter, beharrlicher Verfehlung und schriftlichem Hinweis.

## Annahmen und Lesarten

* Das Vermögen über dem Schonvermögen wird als Freibetrag angerechnet (‚soweit‘), wie in `SHGG.Anrechnung`.
* Der Freibetrag bei Erwerbsaufnahme läuft in den ersten zwölf Monaten; Centbeträge werden abgerundet.
* Bei § 7 Abs 6 Satz 2 ist die Summe aus Netto-Verdienst und Integrationsleistungen bis zur allgemeinen Sozialhilfe frei (‚soweit‘).

## Nicht modelliert

* @nicht-modelliert 20010649/p6/abs1/satz2: Deckung von Selbstbehalten und Kostenbeteiligungen ‚kann‘, kein Anspruch.
* @nicht-modelliert 20010649/p6/abs2/satz1: Einbeziehung in die Krankenversicherung und andere Leistungen, ‚kann‘ des Landes.
* @nicht-modelliert 20010649/p6/abs2/satz2: sinngemäße Anwendung des Sachleistungsvorrangs.
* @nicht-modelliert 20010649/p6a/abs3: Prüfung der Invalidität durch das AMS, Organisation des Landes.
* @nicht-modelliert 20010649/p6a/abs4: Mitwirkung des AMS, ‚kann‘ des Landes.
* @nicht-modelliert 20010649/p7/abs1/satz1: Anrechnungsgrundsatz (auch Auslandsvermögen), als Rechnung in `anrechenbaresVermoegen`.
* @nicht-modelliert 20010649/p7/abs1/satz3: Kürzung im Ausmaß der Anrechnung, in `partnerAnrechnung` enthalten.
* @nicht-modelliert 20010649/p7/abs2/satz2: unmittelbar erforderliche Unterstützung bleibt zulässig, Ermessen.
* @nicht-modelliert 20010649/p7/abs2/satz3: Übertragung von Ansprüchen an den Träger, ‚kann‘.
* @nicht-modelliert 20010649/p7/abs3/satz3: Vermerk des RIS zum aufgehobenen Abs 3a.
* @nicht-modelliert 20010649/p7/abs5/satz3: Pflicht des Landes, die Leistungen zu bezeichnen.
* @nicht-modelliert 20010649/p7/abs4a/satz2: Schmerzengeld und Renten als nicht verwertbares Vermögen, Vermögensseite nicht gerechnet.
* @nicht-modelliert 20010649/p7/abs5a: Bundesleistungen bei Krisen, ‚ausdrücklich als nicht anrechenbar bezeichnet‘ ist die Voraussetzung; so § 4 LWA-G.
* @nicht-modelliert 20010649/p7/abs7: Auskunfts- und Meldepflicht (Änderungen binnen eines Monats) steht im Landesrecht.
* @nicht-modelliert 20010649/p7/abs8/satz1: Einleitung des Vermögensschutzes.
* @nicht-modelliert 20010649/p7/abs8/z1: Notlage durch Verwertung, Tatfrage.
* @nicht-modelliert 20010649/p7/abs8/z2: Wohnvermögen und grundbücherliche Sicherstellung, Ermessen des Landes.
* @nicht-modelliert 20010649/p9/abs1: Kontrollsysteme, Pflicht des Landes.
* @nicht-modelliert 20010649/p9/abs2/satz1: wirksame Sanktionen bei unrechtmäßigem Bezug, Höhe legt das Land fest.
* @nicht-modelliert 20010649/p9/abs3/satz2: Einleitung der Stufen.

## Mutation

`tools/mutiere.py`: 127 gültige Mutanten, 126 getötet; `bereitschaftGeschuldet` hat keinen gültigen Mutanten. Der Überlebende ist gleichwertig: das Vertauschen zweier Glieder in `befreit`, weil
`Wertung.oder` die Reihenfolge nicht beachtet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 6a, 7, 9 SH-GG in der Fassung ab 30. 12. 2026 (Arbeit, Anrechnung, Sanktionen) | `shgg_freibetrag_ist_35_prozent`, `shgg_schonvermoegen_behinderung_doppelt`, `shgg_mindestkuerzung_25`

set_option autoImplicit false

namespace AustrianLawLean.SHGG.Pflichten2027

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ausnahmen vom Einsatz der Arbeitskraft (§ 6a Abs 2) -/

/-- § 6a Abs 2 Z 5: noch allgemeine Schulpflicht, oder eine zielstrebig verfolgte Ausbildung, die vor 18 begonnen wurde oder den
    ersten Abschluss einer Lehre oder der Pflichtschule zum Ziel hat. -/
def ausbildungsAusnahme (schulpflichtig zielstrebig vor18Begonnen ersterAbschlussZiel : Bool) : Bool :=
  schulpflichtig || (zielstrebig && (vor18Begonnen || ersterAbschlussZiel))

/-- § 6a Abs 2 Z 3: überwiegende Betreuung pflegebedürftiger Angehöriger ab Pflegegeldstufe 3, bei Demenz oder Minderjährigen ab 1. -/
def pflegeAusnahme (stufe : Nat) (demenzOderMinderjaehrig ueberwiegend : Bool) : Bool :=
  ueberwiegend && (decide (3 ≤ stufe) || (demenzOderMinderjaehrig && decide (1 ≤ stufe)))

/-- Angaben zu den Gründen des § 6a Abs 2. -/
structure Gruende where
  /-- Z 1: Regelpensionsalter nach ASVG erreicht. -/
  regelpensionsalter : Bool
  /-- Z 2: Betreuungspflicht für ein Kind unter zwei Jahren. -/
  kindUnterZwei : Bool
  /-- Z 2: ‚keiner Beschäftigung nachgehen können, weil keine geeigneten Betreuungsmöglichkeiten bestehen‘ (Wertung). -/
  keineBetreuungsmoeglichkeit : Wertung
  /-- Z 3: `pflegeAusnahme`. -/
  pflege : Bool
  /-- Z 4: Sterbebegleitung oder Begleitung schwerstkranker Kinder (§§ 14a, 14b AVRAG). -/
  sterbebegleitung : Bool
  /-- Z 5: `ausbildungsAusnahme`. -/
  ausbildung : Bool
  /-- Z 6: Grundwehrdienst, Zivildienst oder Freiwilliges Sozialjahr. -/
  wehrZivilFsj : Bool
  /-- Z 7: Invalidität (§ 255 Abs 3 ASVG). -/
  invalid : Bool
  /-- Z 8: vergleichbar gewichtige, besonders berücksichtigungswürdige Gründe (Wertung). -/
  andere : Wertung

/-- § 6a Abs 2: ist die Person vom Einsatz der Arbeitskraft ausgenommen?
    @key 20010649/p6a/abs2/satz1
    @key 20010649/p6a/abs2/z1
    @key 20010649/p6a/abs2/z2
    @key 20010649/p6a/abs2/z3
    @key 20010649/p6a/abs2/z4
    @key 20010649/p6a/abs2/z5
    @key 20010649/p6a/abs2/z6
    @key 20010649/p6a/abs2/z7
    @key 20010649/p6a/abs2/z8 -/
def befreit (g : Gruende) : Wertung :=
  if g.regelpensionsalter || g.pflege || g.sterbebegleitung || g.ausbildung || g.wehrZivilFsj || g.invalid then .ja
  else Wertung.oder (if g.kindUnterZwei then g.keineBetreuungsmoeglichkeit else .nein) g.andere

/-- § 6a Abs 1: Muss die Person zur Arbeit und zu Maßnahmen bereit sein? Nein nur bei Befreiung.
    @key 20010649/p6a/abs1 -/
def bereitschaftGeschuldet (g : Gruende) : Wertung := Wertung.nicht (befreit g)

/-- Muster: keine Gründe. -/
def keineGruende : Gruende :=
  { regelpensionsalter := false, kindUnterZwei := false, keineBetreuungsmoeglichkeit := .nein, pflege := false,
    sterbebegleitung := false, ausbildung := false, wehrZivilFsj := false, invalid := false, andere := .nein }

/-- Jeder Grund befreit; ohne Grund ist die Bereitschaft geschuldet; ein Kind unter zwei befreit nur ohne Betreuung. -/
example :
    bereitschaftGeschuldet keineGruende = .ja ∧
    befreit { keineGruende with regelpensionsalter := true } = .ja ∧
    befreit { keineGruende with pflege := true } = .ja ∧
    befreit { keineGruende with sterbebegleitung := true } = .ja ∧
    befreit { keineGruende with ausbildung := true } = .ja ∧
    befreit { keineGruende with wehrZivilFsj := true } = .ja ∧
    befreit { keineGruende with invalid := true } = .ja ∧
    befreit { keineGruende with kindUnterZwei := true, keineBetreuungsmoeglichkeit := .ja } = .ja ∧
    befreit { keineGruende with kindUnterZwei := true } = .nein ∧
    befreit { keineGruende with keineBetreuungsmoeglichkeit := .ja } = .nein ∧
    befreit { keineGruende with andere := .offen } = .offen ∧
    pflegeAusnahme 3 false true = true ∧ pflegeAusnahme 2 false true = false ∧ pflegeAusnahme 1 true true = true ∧
    pflegeAusnahme 5 true false = false ∧
    ausbildungsAusnahme true false false false = true ∧ ausbildungsAusnahme false true true false = true ∧
    ausbildungsAusnahme false true false true = true ∧ ausbildungsAusnahme false false true true = false ∧
    ausbildungsAusnahme false true false false = false := by
  decide

/-! ## Anrechnung (§ 7) -/

/-- § 7 Abs 1 Satz 2: vom Einkommen des unterhaltspflichtigen Angehörigen oder Lebensgefährten im Haushalt zählt, was die
    Bemessungsgrundlage für ihn und die ihm gegenüber Unterhaltsberechtigten übersteigt.
    @key 20010649/p7/abs1/satz2 -/
def partnerAnrechnung (einkommen bemessungsgrundlage : Nat) : Nat := einkommen - bemessungsgrundlage

/-- § 7 Abs 2 Satz 1: Müssen Ansprüche gegen Dritte verfolgt werden? Nicht, wenn es offenbar aussichtslos oder unzumutbar ist; bei
    Unterhalt für Menschen mit Behinderung (§ 5 Abs 3 Z 5) ab 25 ist es unzumutbar.
    @key 20010649/p7/abs2/satz1 -/
def verfolgungspflicht (unterhalt behindert : Bool) (alterVollendet : Nat) (offenbarAussichtslosOderUnzumutbar : Wertung) : Wertung :=
  if unterhalt && behindert && decide (25 ≤ alterVollendet) then .nein else Wertung.nicht offenbarAussichtslosOderUnzumutbar

/-- Art der Einkunft (§ 7 Abs 3 bis 5). -/
inductive Einkunft where
  /-- Familienbeihilfe, Kinderabsetzbetrag, Absetzbeträge nach § 33 Abs 4 EStG, Kinderzuschlag (Abs 4 Satz 1). -/
  | familienleistung
  /-- Sonderzahlungen (§ 67 Abs 1 EStG) oder therapeutisches Taschengeld (Abs 4 Satz 2). -/
  | sonderzahlungOderTherapiegeld
  /-- Freiwillige Leistungen ohne Rechtspflicht (Abs 4 Satz 3): seit wie vielen Monaten ununterbrochen, und ob sie so hoch sind, dass
      keine Sozialhilfe mehr nötig wäre. -/
  | freiwillig (monate : Nat) (deckt : Bool)
  /-- Schmerzengeld, Versehrtenrente und Gleichartiges (Abs 4a). -/
  | schmerzengeldOderRente
  /-- Öffentliche Mittel für Sonderbedarf, etwa Behinderung oder Pflege (Abs 5). -/
  | sonderbedarf
  /-- Leistungen nach dem AlVG (Abs 3 Satz 1). -/
  | alvg

/-- § 7 Abs 3 bis 5: Bleibt die Einkunft anrechnungsfrei? `offen`, wenn nur das Land es vorsieht.
    @key 20010649/p7/abs3/satz1
    @key 20010649/p7/abs4/satz1
    @key 20010649/p7/abs4/satz2
    @key 20010649/p7/abs4/satz3
    @key 20010649/p7/abs4a/satz1
    @key 20010649/p7/abs5/satz1
    @key 20010649/p7/abs5/satz2 -/
def anrechnungsfrei : Einkunft → Wertung
  | .familienleistung => .ja
  | .sonderzahlungOderTherapiegeld => .offen
  | .freiwillig monate deckt => if 4 ≤ monate || deckt then .nein else .ja
  | .schmerzengeldOderRente => .ja
  | .sonderbedarf => .ja
  | .alvg => .nein

/-- § 7 Abs 3 Satz 2: Höchstens 50 % des durch Fehlverhalten verlorenen AlVG-Anspruchs dürfen ausgeglichen werden.
    @key 20010649/p7/abs3/satz2 -/
def alvgAusgleichMax (differenz : Nat) : Nat := differenz / 2

/-- § 7 Abs 6 Satz 1: Freibetrag bei Erwerbsaufnahme während des Bezugs: 35 % des Nettoeinkommens im `monat` (1 bis 12).
    @key 20010649/p7/abs6/satz1 -/
def erwerbsfreibetrag (netto monat : Nat) : Nat := if 1 ≤ monat ∧ monat ≤ 12 then netto * 35 / 100 else 0

/-- § 7 Abs 6 Satz 2: frei bleibender geringfügiger Zuverdienst bei Grundleistung nach § 5a Abs 3 oder Zuschlag nach § 5b Abs 2, 36
    Monate lang, soweit Verdienst und Integrationsleistungen die allgemeine Sozialhilfe nicht übersteigen.
    @key 20010649/p7/abs6/satz2 -/
def zuverdienstFrei (beguenstigt geringfuegig : Bool) (monat netto integrationsleistungen allgemeineSozialhilfe : Nat) : Nat :=
  if beguenstigt && geringfuegig && decide (1 ≤ monat) && decide (monat ≤ 36) then
    min netto (allgemeineSozialhilfe - integrationsleistungen)
  else 0

/-- § 7 Abs 8 Z 3: Schonvermögen, das Sechsfache, bei Menschen mit Behinderung das Zwölffache des Basiswerts.
    @key 20010649/p7/abs8/z3 -/
def schonvermoegen (basis : Nat) (behindert : Bool) : Nat := basis * (if behindert then 12 else 6)

/-- Anzurechnendes Vermögen (nur der Teil über dem Schonvermögen). -/
def anrechenbaresVermoegen (basis verwertbar : Nat) (behindert : Bool) : Nat := verwertbar - schonvermoegen basis behindert

/-- Beispiele (Basis 1 000 Euro). -/
example :
    partnerAnrechnung 200000 170000 = 30000 ∧ partnerAnrechnung 100000 170000 = 0 ∧
    verfolgungspflicht true true 25 .nein = .nein ∧ verfolgungspflicht true true 24 .nein = .ja ∧
    verfolgungspflicht true false 40 .offen = .offen ∧ verfolgungspflicht false true 40 .ja = .nein ∧
    anrechnungsfrei .familienleistung = .ja ∧ anrechnungsfrei .sonderzahlungOderTherapiegeld = .offen ∧
    anrechnungsfrei (.freiwillig 3 false) = .ja ∧ anrechnungsfrei (.freiwillig 4 false) = .nein ∧
    anrechnungsfrei (.freiwillig 1 true) = .nein ∧ anrechnungsfrei .schmerzengeldOderRente = .ja ∧
    anrechnungsfrei .sonderbedarf = .ja ∧ anrechnungsfrei .alvg = .nein ∧ alvgAusgleichMax 40000 = 20000 ∧
    erwerbsfreibetrag 80000 12 = 28000 ∧ erwerbsfreibetrag 80000 13 = 0 ∧ erwerbsfreibetrag 80000 0 = 0 ∧
    zuverdienstFrei true true 36 30000 82600 100000 = 17400 ∧ zuverdienstFrei true true 36 10000 82600 100000 = 10000 ∧
    zuverdienstFrei true true 37 10000 82600 100000 = 0 ∧ zuverdienstFrei false true 1 10000 82600 100000 = 0 ∧
    zuverdienstFrei true false 1 10000 82600 100000 = 0 ∧ zuverdienstFrei true true 0 10000 82600 100000 = 0 ∧
    schonvermoegen 100000 false = 600000 ∧ anrechenbaresVermoegen 100000 750000 false = 150000 ∧
    anrechenbaresVermoegen 100000 750000 true = 0 := by
  decide

/-- Der Freibetrag bei Erwerbsaufnahme ist genau 35 %, auch für hohe Verdienste (ein Deckel steht nicht im Text). -/
theorem shgg_freibetrag_ist_35_prozent (netto : Nat) : erwerbsfreibetrag netto 1 = netto * 35 / 100 := by
  simp [erwerbsfreibetrag]

/-- Bei Behinderung ist das Schonvermögen doppelt so hoch. -/
theorem shgg_schonvermoegen_behinderung_doppelt (basis : Nat) : schonvermoegen basis true = 2 * schonvermoegen basis false := by
  simp only [schonvermoegen]
  simp only [reduceIte, Bool.false_eq_true]
  omega

/-! ## Sanktionen (§ 9) und Härtefälle (§ 6) -/

/-- § 9 Abs 2 Satz 2: Verwaltungsstrafe darf es für die Verletzung von § 6a Abs 1 (Arbeitsbereitschaft) und § 7 Abs 2 (Ansprüche
    gegen Dritte) nicht geben; sonst sagt das Gesetz nichts.
    @key 20010649/p9/abs2/satz2 -/
def verwaltungsstrafeErlaubt (verletztArbeitsbereitschaftOderVerfolgung : Bool) : Wertung :=
  if verletztArbeitsbereitschaftOderVerfolgung then .nein else .offen

/-- § 9 Abs 3 Z 1: Mindestkürzung in Prozent, nur bei schuldhafter Verfehlung (mindestens für deren Dauer).
    @key 20010649/p9/abs3/satz1
    @key 20010649/p9/abs3/z1 -/
def mindestkuerzung (mangelndeBereitschaft schuldhaft : Bool) : Option Nat :=
  if mangelndeBereitschaft && schuldhaft then some 25 else none

/-- § 9 Abs 3 Z 2: Weitergehende Kürzungen ‚können‘ bei Wiederholung erfolgen.
    @key 20010649/p9/abs3/z2 -/
def weitergehendeKuerzung (wiederholtSchuldhaft : Bool) : Wertung := if wiederholtSchuldhaft then .offen else .nein

/-- § 9 Abs 3 Z 3: Der völlige Entfall ist nur bei wiederholter und beharrlicher Verfehlung und nach schriftlichem Hinweis zulässig;
    liegt das vor, bleibt er Ermessen. Der Bedarf der unterhaltsberechtigten Angehörigen im Haushalt bleibt gedeckt.
    @key 20010649/p9/abs3/z3/satz1
    @key 20010649/p9/abs3/z3/satz2 -/
def voelligerEntfall (wiederholt beharrlich schriftlicherHinweis : Bool) : Wertung :=
  if wiederholt && beharrlich && schriftlicherHinweis then .offen else .nein

/-- § 6 Abs 1 Satz 1: Zusätzliche Härtefallleistung ‚können‘ nur gewährt werden, wenn sie zur Vermeidung besonderer Härten nötig ist,
    der Bedarf nicht durch die Pauschalen gedeckt ist und das im Einzelnen nachgewiesen wird.
    @key 20010649/p6/abs1/satz1 -/
def haertefallLeistung (besondereHaerte : Wertung) (bedarfDurchPauschalenGedeckt nachgewiesen : Bool) : Wertung :=
  if bedarfDurchPauschalenGedeckt || !nachgewiesen then .nein else Wertung.und besondereHaerte .offen

example :
    verwaltungsstrafeErlaubt true = .nein ∧ verwaltungsstrafeErlaubt false = .offen ∧
    mindestkuerzung true true = some 25 ∧ mindestkuerzung true false = none ∧ mindestkuerzung false true = none ∧
    weitergehendeKuerzung true = .offen ∧ weitergehendeKuerzung false = .nein ∧
    voelligerEntfall true true true = .offen ∧ voelligerEntfall false true true = .nein ∧ voelligerEntfall true false true = .nein ∧
    voelligerEntfall true true false = .nein ∧
    haertefallLeistung .ja false true = .offen ∧ haertefallLeistung .nein false true = .nein ∧
    haertefallLeistung .ja true true = .nein ∧ haertefallLeistung .ja false false = .nein := by
  decide

/-- Die Mindestkürzung ist 25 % und setzt beides voraus: mangelnde Bereitschaft und Schuld. -/
theorem shgg_mindestkuerzung_25 (b s : Bool) : mindestkuerzung b s = some 25 ↔ b = true ∧ s = true := by
  cases b <;> cases s <;> decide


/-- Pflegegeldstufe 0 befreit nie; der Zuverdienst ist schon im ersten Monat frei. -/
example :
    pflegeAusnahme 0 true true = false ∧ zuverdienstFrei true true 1 10000 82600 100000 = 10000 := by
  decide

end AustrianLawLean.SHGG.Pflichten2027
