import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AbnahmeStueckgueterHaftungVerfrachter

/-!
# Seehandel: Unterkunft bei Ausbesserung, Reisegut und Pfandrecht (§§ 671 bis 674 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 671 (`NOR12022208`), § 672 (`NOR12022209`), § 673 (`NOR12022210`), § 674 (`NOR12022211`).

Fünftes Buch ‚Seehandel‘, Fünfter Abschnitt ‚Frachtgeschäft zur Beförderung von Reisenden‘. Laut RIS in Kraft: §§ 671, 672, 674 seit 1. 3. 1939, § 673 seit 1. 1. 1940; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10). **Vorrang:** Für heutige Seereisen gehen, soweit sie gelten, die Verordnung (EG) Nr. 392/2009 (Haftung für Reisende und Gepäck auf See) und die Verordnung (EU) Nr. 1177/2010 (Fahrgastrechte, auch Unterbringung bei Ausfall oder Verspätung) vor; der Anwendungsbereich steht im Kopf des Moduls zum Überfahrtsgeld. Gerechnet ist nur der UGB-Text.

Zitate:
* **§ 671 UGB:**
  * § 671 Abs 1 Satz 1: „Muß das Schiff während der Reise ausgebessert werden, so hat der Reisende, auch wenn er die Ausbesserung nicht abwartet, das volle Überfahrtsgeld zu zahlen.“
  * § 671 Abs 1 Satz 2: „Wartet er die Ausbesserung ab, so hat ihm der Verfrachter bis zum Wiederantritte der Reise ohne besondere Vergütung Wohnung zu gewähren, auch die nach dem Überfahrtsvertrag in Ansehung der Beköstigung ihm obliegenden Pflichten weiter zu erfüllen.“
  * § 671 Abs 2: „Erbietet sich jedoch der Verfrachter, den Reisenden mit einer anderen gleich guten Schiffsgelegenheit ohne Beeinträchtigung der übrigen vertragsmäßigen Rechte des Reisenden nach dem Bestimmungshafen zu befördern und weigert sich der Reisende, von dem Anerbieten Gebrauch zu machen, so hat er auf Gewährung von Wohnung und Kost bis zum Wiederantritte der Reise nicht weiter Anspruch.“
* **§ 672 UGB:**
  * § 672: „Für die Beförderung des Reiseguts, welches der Reisende nach dem Überfahrtsvertrag an Bord zu bringen befugt ist, hat er, wenn nicht ein anderes bedungen ist, neben dem Überfahrtsgeld keine besondere Vergütung zu zahlen.“
* **§ 673 UGB:**
  * § 673 Abs 1: „Auf das an Bord gebrachte Reisegut finden die Vorschriften der §§ 561, 593, 617 Anwendung.“
  * § 673 Abs 2 Satz 1: „Ist das Reisegut von dem Schiffer oder einem dazu bestellten Dritten übernommen, so gelten für den Fall seines Verlustes oder seiner Beschädigung die §§ 606 bis 608, 610 bis 613.“
  * § 673 Abs 2 Satz 2: „Für Kostbarkeiten, Kunstgegenstände, Geld und Wertpapiere haftet der Verfrachter nur, wenn diese Art oder der Wert des Gutes bei der Übergabe dem Schiffer oder dem Dritten angegeben worden ist.“
  * § 673 Abs 3: „Auf sämtliche von dem Reisenden an Bord gebrachte Sachen finden außerdem die Vorschriften der §§ 563 bis 565, 619 Anwendung.“
* **§ 674 UGB:**
  * § 674 Abs 1: „Der Verfrachter hat wegen des Überfahrtsgeldes an den von dem Reisenden an Bord gebrachten Sachen ein Pfandrecht.“
  * § 674 Abs 2: „Das Pfandrecht besteht jedoch nur, solange die Sachen zurückbehalten oder hinterlegt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: je Paragraph ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze, bis 100 Treffer) für §§ 671 bis 674 (je 0 Treffer). Daneben die Wörter Haverei, Konnossement, Überfahrt, Überfahrtsgeld, Schiffsreise, Kreuzfahrt und Verfrachter in Rechtssätzen und Entscheidungstexten (Justiz und VwGH). Der VfGH wurde nicht abgefragt. Zu diesen Paragraphen keine Rechtssätze; in den gelesenen Entscheidungstexten keine Stelle dazu gefunden (nicht alle Treffer der Wortsuchen wurden gelesen).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 671 Abs 2 nimmt nur ‚Wohnung und Kost‘ weg und nur beim abgelehnten Angebot einer gleich guten Schiffsgelegenheit ohne Beeinträchtigung der übrigen Rechte.
* § 673 Abs 2 Satz 2 sagt ‚diese Art oder der Wert‘: eine der beiden Angaben genügt.
* § 673 Abs 2 gilt nur für übernommenes Reisegut; für nicht übernommenes sagt Abs 2 nichts.

## Befunde

* **Befund:** Für Wertsachen im übernommenen Reisegut haftet der Verfrachter nur, wenn Art oder Wert bei der Übergabe angegeben waren (`kostbarkeiten_673_gdw`).

## Nicht modelliert

* @nicht-modelliert p673/abs1: Verweis auf §§ 561, 593, 617 (Kosten der Ein- und Ausladung, Fracht bei Verlust) für das an Bord gebrachte Reisegut; nur Weiterverweisung.
* @nicht-modelliert p673/abs3: Verweis auf §§ 563 bis 565, 619 für sämtliche Sachen an Bord; nur Weiterverweisung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 671 bis 674 UGB (Seehandel: Unterkunft bei Ausbesserung, Reisegut, Haftung, Pfandrecht) | `unterkunft_671_gdw`, `kostbarkeiten_673_gdw`, `pfandrecht_674_gdw`

namespace AustrianLawLean.UGB.UeberfahrtUnterkunftReisegut

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 671: Wohnung und Kost während der Ausbesserung -/

/-- Die Umstände des § 671. Alle Felder sind Pflichtangaben. -/
structure Lage671 where
  /-- Der Reisende wartet die Ausbesserung ab. -/
  wartetAb : Wertung
  /-- Der Verfrachter erbietet sich, ihn mit einer anderen gleich guten Schiffsgelegenheit nach dem Bestimmungshafen zu befördern. -/
  angebotGleichGut : Wertung
  /-- Ohne Beeinträchtigung der übrigen vertragsmäßigen Rechte des Reisenden. -/
  ohneBeeintraechtigung : Wertung
  /-- Der Reisende weigert sich, davon Gebrauch zu machen. -/
  weigert : Wertung
  deriving DecidableEq, Repr

/-- § 671 Abs 2: Verliert der Reisende den Anspruch, weil er das Angebot ablehnt? -/
def anspruchVerloren671 (l : Lage671) : Wertung :=
  Wertung.und l.angebotGleichGut (Wertung.und l.ohneBeeintraechtigung l.weigert)

/-- § 671 Abs 1 Satz 2 und Abs 2: Hat der Reisende Anspruch auf Wohnung ohne besondere Vergütung bis zum Wiederantritt? Ja, wenn er wartet und kein abgelehntes Angebot vorliegt; nein, wenn er das gleich gute Angebot ablehnt; wartet er nicht, sagt der Satz nichts.

@key p671/abs1/satz2
@key p671/abs2 -/
def wohnungsanspruch (l : Lage671) : Wertung :=
  match anspruchVerloren671 l with
  | .ja => .nein
  | .nein => match l.wartetAb with | .ja => .ja | _ => .offen
  | .offen => .offen

/-- § 671 Abs 1 Satz 2: Die Pflichten zur Beköstigung bestehen weiter, wie sie dem Verfrachter nach dem Überfahrtsvertrag obliegen. -/
def bekoestigungsanspruch (l : Lage671) (bekoestigungNachVertrag : Wertung) : Wertung :=
  match Wertung.und (wohnungsanspruch l) bekoestigungNachVertrag with
  | .ja => .ja
  | .nein => if wohnungsanspruch l = .nein then .nein else .offen
  | .offen => .offen

/-- **Befund (§ 671):** Der Wohnungsanspruch besteht genau beim Abwarten ohne verlorenes Angebot und entfällt genau beim abgelehnten gleich guten Angebot. -/
theorem unterkunft_671_gdw (a b c d : Wertung) :
    (wohnungsanspruch ⟨a, b, c, d⟩ = .ja ↔ a = .ja ∧ anspruchVerloren671 ⟨a, b, c, d⟩ = .nein) ∧
      (wohnungsanspruch ⟨a, b, c, d⟩ = .nein ↔ b = .ja ∧ c = .ja ∧ d = .ja) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Beispiele: Abwarten gibt Wohnung; abgelehntes Angebot nimmt sie und die Kost; ein beeinträchtigendes Angebot nicht; ohne vertragliche Beköstigung keine Kost. -/
theorem unterkunft_671_beispiele :
    wohnungsanspruch ⟨.ja, .nein, .ja, .ja⟩ = .ja ∧ wohnungsanspruch ⟨.ja, .ja, .nein, .ja⟩ = .ja ∧
      wohnungsanspruch ⟨.ja, .ja, .ja, .ja⟩ = .nein ∧ bekoestigungsanspruch ⟨.ja, .ja, .ja, .ja⟩ .ja = .nein ∧
      bekoestigungsanspruch ⟨.ja, .nein, .ja, .ja⟩ .ja = .ja ∧ bekoestigungsanspruch ⟨.ja, .nein, .ja, .ja⟩ .nein = .offen ∧
      wohnungsanspruch ⟨.nein, .nein, .nein, .nein⟩ = .offen := by decide

/-- Ist offen, ob der Reisende wartet, bleibt auch die Beköstigung offen. -/
theorem bekoestigung_offen_671 : bekoestigungsanspruch ⟨.offen, .nein, .nein, .nein⟩ .ja = .offen := by decide

/-! ## § 672: Entgelt für Reisegut -/

/-- Das Ergebnis zum Entgelt. -/
inductive Entgelt672 where
  /-- Keine besondere Vergütung neben dem Überfahrtsgeld. -/
  | keineBesondereVerguetung
  /-- Es gilt die abweichende Vereinbarung. -/
  | nachVereinbarung
  /-- § 672 regelt es nicht. -/
  | nichtGeregelt
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 672: Für das Reisegut, das der Reisende nach dem Vertrag an Bord bringen darf, ist neben dem Überfahrtsgeld nichts zu zahlen, wenn nicht ein anderes bedungen ist.

@key p672/t1 -/
def entgeltReisegut (befugtNachVertrag anderesBedungen : Wertung) : Entgelt672 :=
  match befugtNachVertrag, anderesBedungen with
  | .ja, .nein => .keineBesondereVerguetung
  | .ja, .ja => .nachVereinbarung
  | .nein, _ => .nichtGeregelt
  | _, _ => .offen

/-- **Befund (§ 672):** Kein Zusatzentgelt genau beim erlaubten Gut ohne abweichende Vereinbarung. -/
theorem entgelt_672_gdw (b a : Wertung) :
    entgeltReisegut b a = .keineBesondereVerguetung ↔ b = .ja ∧ a = .nein := by
  cases b <;> cases a <;> decide

/-- Beispiel: Die Vereinbarung geht vor; nicht erlaubtes Gut regelt der Paragraph nicht. -/
theorem entgelt_672_beispiele :
    entgeltReisegut .ja .ja = .nachVereinbarung ∧ entgeltReisegut .nein .nein = .nichtGeregelt ∧
      entgeltReisegut .offen .nein = .offen := by decide

/-! ## § 673: Haftung für das Reisegut -/

/-- Art des Gutes nach § 673 Abs 2 Satz 2. -/
inductive Sorte673 where
  /-- Kostbarkeiten, Kunstgegenstände, Geld oder Wertpapiere. -/
  | wertsache
  /-- Anderes Reisegut. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 673 Abs 2: Haftet der Verfrachter für Verlust oder Beschädigung? Nur bei übernommenem Gut (vom Schiffer oder dazu bestellten Dritten), für das §§ 606 bis 608 gelten (deren Ergebnis ist die Eingabe); Wertsachen nur, wenn ihre Art oder ihr Wert bei der Übergabe angegeben war; bei nicht übernommenem Gut sagt Abs 2 nichts.

@key p673/abs2/satz1
@key p673/abs2/satz2 -/
def haftungReisegut (uebernommen : Wertung) (s : Sorte673) (artAngegeben wertAngegeben haftungNach606bis608 : Wertung) : Wertung :=
  match uebernommen with
  | .ja =>
    match s with
    | .sonstiges => haftungNach606bis608
    | .wertsache => Wertung.und (Wertung.oder artAngegeben wertAngegeben) haftungNach606bis608
  | _ => .offen

/-- **Befund (§ 673 Abs 2):** Für übernommene Wertsachen braucht die Haftung eine Angabe von Art oder Wert; ohne beide ist sie ausgeschlossen, für sonstiges Gut gilt §§ 606 bis 608. -/
theorem kostbarkeiten_673_gdw (a w h : Wertung) :
    (haftungReisegut .ja .wertsache a w h = .ja ↔ (a = .ja ∨ w = .ja) ∧ h = .ja) ∧
      haftungReisegut .ja .wertsache .nein .nein h = .nein ∧ haftungReisegut .ja .sonstiges a w h = h ∧
      haftungReisegut .nein .sonstiges a w h = .offen := by
  cases a <;> cases w <;> cases h <;> decide

/-! ## § 674: Pfandrecht -/

/-- § 674: Wegen des Überfahrtsgeldes besteht ein Pfandrecht an den an Bord gebrachten Sachen, nur solange sie zurückbehalten oder hinterlegt sind.

@key p674/abs1
@key p674/abs2 -/
def pfandrechtUeberfahrtsgeld (anBordGebracht forderungOffen zurueckbehalten hinterlegt : Wertung) : Wertung :=
  Wertung.und (Wertung.und anBordGebracht forderungOffen) (Wertung.oder zurueckbehalten hinterlegt)

/-- **Befund (§ 674):** Das Pfandrecht besteht genau bei an Bord gebrachten Sachen, offener Forderung und Zurückbehaltung oder Hinterlegung; wird beides beendet, erlischt es. -/
theorem pfandrecht_674_gdw (a f z h : Wertung) :
    (pfandrechtUeberfahrtsgeld a f z h = .ja ↔ a = .ja ∧ f = .ja ∧ (z = .ja ∨ h = .ja)) ∧
      pfandrechtUeberfahrtsgeld a f .nein .nein = .nein := by
  cases a <;> cases f <;> cases z <;> cases h <;> decide

end AustrianLawLean.UGB.UeberfahrtUnterkunftReisegut
