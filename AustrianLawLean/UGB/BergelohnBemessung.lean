import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.BergungHilfeleistung

/-!
# Seehandel: Bemessung des Berge- und Hilfslohns (§§ 744 bis 748 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 744 (`NOR12022281`), § 745 (`NOR12022282`), § 746 (`NOR12022283`), § 747 (`NOR12022284`), § 748 (`NOR12022285`).

Zum Vorrang: Übereinkommen über Hilfeleistung und Bergung in Seenot (Brüssel 1910, RGBl. Nr. 33/1913, Gesetzesnummer `10011193`): Art 6 (`NOR40057629`), Art 7 (`NOR40057630`), Art 8 (`NOR40057631`), Art 15 (`NOR40057638`).

Fünftes Buch ‚Seehandel‘, Achter Abschnitt ‚Bergung und Hilfsleistung in Seenot‘ (Anspruch und Höchstbetrag: §§ 740 bis 743, `BergungHilfeleistung`). Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

**Vorrang des Übereinkommens.** Österreich ist laut RIS Vertragspartei; wann die Regeln von 1910 gelten, sagt Art 15 (gerechnet in `BergungHilfeleistung.regime`). Die Funktionen, bei denen die beiden Texte auseinandergehen oder das Übereinkommen schweigt, nehmen das Recht als Eingabe `r`: Art 6 lässt Betrag und Verhältnis unter Vereinbarung oder Gericht (die Verteilung zwischen Eigentümer, Kapitän und Besatzung folgt dem Heimatrecht des Schiffes, `BergelohnVerteilung`); Art 7 (Anfechtung) nennt ‚Arglist oder Verheimlichung‘, wo § 747 die arglistige Täuschung nennt; Art 8 zählt ähnliche Umstände auf, aber ohne ‚insbesondere‘, ohne die Fracht- und Überfahrtsansprüche beim Wert und ohne die Regel zu Geld und Bruchteil, und kennt die Herabsetzung mit denselben Gründen wie § 748. Zu Geld und Bruchteil und zu den Kosten des § 746 sagen Art 6 bis 9 nichts: Im Übereinkommensfall und bei offenem Recht ist das Ergebnis dort `offen`.

Zitate:
* **§ 744 UGB:**
  * § 744 Abs 1: „In Ermangelung einer Vereinbarung der Parteien ist der Betrag des Berge- oder Hilfslohns unter Berücksichtigung der Umstände des Falles nach billigem Ermessen zu bestimmen.“
  * § 744 Abs 2: „Das gleiche gilt, unbeschadet der Vorschrift des § 749, von dem Verhältnis, in dem der Berge- oder Hilfslohn unter mehrere an der Bergung oder Hilfsleistung Beteiligte zu verteilen ist.“
  * § 744 Abs 3 Satz 1: „Der Berge- oder Hilfslohn ist in Geld festzusetzen.“
  * § 744 Abs 3 Satz 2: „Er darf ohne den übereinstimmenden Antrag der Beteiligten nicht auf einen Bruchteil des Wertes der geborgenen oder geretteten Gegenstände festgesetzt werden.“
* **§ 745 UGB:**
  * § 745 Abs 1: „Bei der Bestimmung des Betrags des Berge- oder Hilfslohns kommen insbesondere in Anschlag: der erzielte Erfolg, die Anstrengungen und Verdienste der tätig gewesenen Personen, die Gefahr, die dem geborgenen oder geretteten Schiffe und den darauf befindlichen Personen oder Sachen gedroht hat, die Gefahr, welcher die an der Bergung oder Rettung Beteiligten sich und ihre Fahrzeuge ausgesetzt haben, die verwendete Zeit, die entstandenen Kosten und Schäden, die Gefahr einer Haftung oder anderer Nachteile, der sich die an der Bergung oder Rettung Beteiligten unterzogen haben, der Wert des von ihnen in Gefahr gebrachten Materials, gegebenenfalls auch die besondere Zweckbestimmung des bergenden oder rettenden Schiffes.“
  * § 745 Abs 2: „Der Wert der geborgenen oder geretteten Gegenstände, mit Einschluß des erhalten gebliebenen Anspruchs auf Fracht- und Überfahrtsgelder, ist nur an zweiter Stelle zu berücksichtigen.“
  * § 745 Abs 3: „Auf die im § 744, Abs. 2, vorgesehene Verteilung finden diese Vorschriften entsprechende Anwendung.“
* **§ 746 UGB:**
  * § 746: „In den Berge- oder Hilfslohn sind nicht enthalten die Kosten und Gebühren der Behörden, die von den geborgenen oder geretteten Gegenständen zu entrichtenden Zölle und sonstigen Ausgaben sowie die Kosten zum Zwecke der Aufbewahrung, Erhaltung, Abschätzung und Veräußerung dieser Gegenstände.“
* **§ 747 UGB:**
  * § 747 Satz 1: „Ein über die Bergung oder Hilfsleistung geschlossener Vertrag kann von dem Gericht auf Antrag geändert oder für nichtig erklärt werden, wenn der Vertrag zur Zeit und unter dem Einfluß der Gefahr geschlossen ist und die vereinbarten Bedingungen unbillig sind.“
  * § 747 Satz 2: „Das gleiche gilt, wenn einer der Vertragschließenden zu dem Vertragschluß durch arglistige Täuschung bestimmt worden ist oder der Berge- oder Hilfslohn in einem außerordentlichen Maße nach der einen oder anderen Richtung außer Verhältnis zu den geleisteten Diensten steht.“
* **§ 748 UGB:**
  * § 748: „Der Berge- oder Hilfslohn kann herabgesetzt oder gänzlich versagt werden, wenn die Berger oder Retter die Notwendigkeit der Bergung oder Hilfsleistung durch ihre Schuld herbeigeführt oder sich des Diebstahls, der Verheimlichung oder anderer unredlicher Handlungen schuldig gemacht haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. ‚Bergelohn‘: Die Treffer betreffen den Fund (§ 403 ABGB, etwa 3Ob739/53, 4Ob89/51, 2Ob46/95), nicht die Seerettung.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 744 Abs 3 Satz 2 verbietet die Bruchteilsfestsetzung ‚ohne den übereinstimmenden Antrag‘; dass sie mit Antrag zulässig ist, sagt der Satz nicht ausdrücklich. Das Modell liest ihn so (Umkehrschluss): Mit Antrag ist sie zulässig.
* § 745 Abs 1 sagt ‚insbesondere‘: Andere Umstände sind nicht ausgeschlossen, haben aber keine genannte Stufe. Abs 2 reiht nur den Wert gegenüber den Umständen des Abs 1.
* § 747 nennt Anfechtungsgründe des Handelsrechts; die des ABGB bleiben unberührt (`nichtNach747`, nicht ‚verboten‘).
* § 748 spricht von ‚kann‘: Ob und wie weit das Gericht kürzt, ist Ermessen.

## Befunde

* **Kein fester Tarif (`ermessen_nur_ohne_vereinbarung`):** Wer nichts vereinbart, bekommt den Lohn, den das Gericht für billig hält; gilt § 749, verteilt er sich nach dessen Quoten.
* **In Geld, Anteil am Wert nur auf beiderseitigen Antrag (`bergelohn_festsetzung_beispiele`):** Ohne diesen Antrag darf der Lohn nicht als Bruchteil festgesetzt werden.
* **Der Wert des Geretteten zählt erst an zweiter Stelle (`wert_steht_hinten`, `umstaende_beispiele`).**
* **Zölle und Aufbewahrung sind nicht im Lohn (`nicht_enthalten_746`).**
* **Ein in der Not geschlossener Vertrag kann geändert werden (`vertragsaenderung_beispiele`), und unredliche Retter können leer ausgehen (`bergelohn_herabsetzung_beispiele`).**
* **Ausländische Schiffe: Das Übereinkommen weicht ab (`uebereinkommen_abweichung_bemessung`).** Dort genügt auch Verheimlichung, um den Vertrag anzufechten; zur Form des Lohns sagt es nichts.

**Annahmen:** Unbestimmte Begriffe (billig, unbillig, außerordentlich, Gefahr, Einfluss) sind Wertungen. Den Höchstbetrag (§ 741 Abs 2) wendet `BergelohnVerteilung.verteile749` an.

## Nicht modelliert

* @nicht-modelliert 10001702/p745/abs3: Abs 1 und 2 gelten entsprechend für die Verteilung nach § 744 Abs 2; der Verweis ändert die Rangfolge nicht.
* Die Höhe des Lohnes und das Ermessen selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 744 bis 748 UGB (Berge- und Hilfslohn: billiges Ermessen, Geld und Bruchteil, Rang der Umstände, Kosten außerhalb des Lohns, Anfechtung des Vertrags, Herabsetzung) | `ermessen_nur_ohne_vereinbarung`, `bergelohn_festsetzung_beispiele`, `wert_steht_hinten`, `nicht_enthalten_746`, `vertragsaenderung_beispiele`, `bergelohn_herabsetzung_beispiele`, `uebereinkommen_abweichung_bemessung`

namespace AustrianLawLean.UGB.BergelohnBemessung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.BergungHilfeleistung (Regime)

/-! ## § 744: Maßstab, Verteilung, Form der Festsetzung -/

/-- Woraus sich der Betrag oder das Verteilungsverhältnis ergibt. -/
inductive Grundlage where
  | vereinbarung
  | billigesErmessen
  | verteilungNach749
  | offen
  deriving DecidableEq, Repr

/-- § 744 Abs 1: In Ermangelung einer Vereinbarung ist der Betrag nach billigem Ermessen unter Berücksichtigung der Umstände zu bestimmen; eine Formel nennt der Text nicht.
    @key 10001702/p744/abs1 -/
def grundlageBetrag (vereinbarung : Wertung) : Grundlage :=
  match vereinbarung with
  | .ja => .vereinbarung
  | .nein => .billigesErmessen
  | .offen => .offen

/-- § 744 Abs 2: Dasselbe gilt für das Verteilungsverhältnis unter mehreren Beteiligten, unbeschadet des § 749: Wo § 749 anwendbar ist, gilt dessen Verteilung (Abreden gegen Abs 1 und 2 sind nichtig).
    @key 10001702/p744/abs2 -/
def grundlageVerteilung (paragraph749Anwendbar vereinbarung : Wertung) : Grundlage :=
  match paragraph749Anwendbar with
  | .ja => .verteilungNach749
  | .nein => grundlageBetrag vereinbarung
  | .offen => .offen

/-- Die Art, in der der Lohn festgesetzt wird. -/
inductive Festsetzungsart where
  | geld
  | bruchteilDesWertes
  | sachleistung
  deriving DecidableEq, Repr

/-- § 744 Abs 3: Der Lohn ist in Geld festzusetzen (Satz 1) und darf ohne den übereinstimmenden Antrag der Beteiligten nicht auf einen Bruchteil des Wertes festgesetzt werden (Satz 2). Ergebnis: ob die Festsetzung in dieser Art nach Abs 3 zulässig ist. Lesart zu Satz 2: Mit übereinstimmendem Antrag ist der Bruchteil zulässig. Das Übereinkommen von 1910 sagt dazu nichts: in seinem Anwendungsfall und bei offenem Recht `offen`.
    @key 10001702/p744/abs3/satz1, 10001702/p744/abs3/satz2 -/
def festsetzungZulaessig (r : Regime) (art : Festsetzungsart) (uebereinstimmenderAntrag : Wertung) : Wertung :=
  match r with
  | .uebereinkommen | .offen => .offen
  | .unternehmensgesetzbuch =>
    match art with
    | .geld => .ja
    | .sachleistung => .nein
    | .bruchteilDesWertes => uebereinstimmenderAntrag

/-! ## § 745: Umstände -/

/-- Die in § 745 Abs 1 und 2 genannten Umstände; `anderer` steht für die, die das ‚insbesondere‘ offen lässt. -/
inductive Umstand where
  | erfolg
  | anstrengungenUndVerdienste
  | gefahrSchiffPersonenSachen
  | gefahrDerRetter
  | verwendeteZeit
  | kostenUndSchaeden
  | haftungsgefahrOderNachteile
  | wertDesGefaehrdetenMaterials
  | zweckbestimmungDesRettendenSchiffes
  | wertDesGeretteten
  | anderer
  deriving DecidableEq, Repr

/-- § 745 Abs 1 und 2: Die Stufe, an der ein Umstand berücksichtigt wird: die Umstände des Abs 1 an erster Stelle, der Wert der geretteten Gegenstände samt erhaltenen Fracht- und Überfahrtsansprüchen an zweiter; für ungenannte Umstände nennt der Text keine.
    @key 10001702/p745/abs1, 10001702/p745/abs2 -/
def stufe : Umstand → Option Nat
  | .wertDesGeretteten => some 2
  | .anderer => none
  | _ => some 1

/-- § 745 Abs 2: Geht Umstand `a` dem Umstand `b` vor? Nur das Verhältnis des Wertes zu den Umständen des Abs 1 ist geregelt.
    @key 10001702/p745/abs2 -/
def gehtVor (a b : Umstand) : Wertung :=
  match stufe a, stufe b with
  | some x, some y => if x < y then .ja else if y < x then .nein else .offen
  | _, _ => .offen

/-! ## § 746: Was nicht im Lohn enthalten ist -/

/-- Die Posten des § 746. -/
inductive Posten where
  | behoerdlicheKostenUndGebuehren
  | zoelleUndSonstigeAusgabenDerGegenstaende
  | aufbewahrungErhaltungAbschaetzungVeraeusserung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 746: Ist der Posten im Berge- oder Hilfslohn enthalten? Die aufgezählten sind es nicht; über andere sagt § 746 nichts. Das Übereinkommen von 1910 regelt die Frage nicht (`offen`, ebenso bei offenem Recht).
    @key 10001702/p746/t1 -/
def imLohnEnthalten (r : Regime) (p : Posten) : Wertung :=
  match r with
  | .uebereinkommen | .offen => .offen
  | .unternehmensgesetzbuch =>
    match p with
    | .sonstiges => .offen
    | _ => .nein

/-! ## § 747: Anfechtung des Vertrags -/

/-- Ergebnis des § 747. -/
inductive Vertragsaenderung where
  /-- Das Gericht kann den Vertrag ändern oder für nichtig erklären. -/
  | gerichtKann
  /-- § 747 bzw. Art 7 des Übereinkommens gibt dafür keine Handhabe (andere Anfechtungsgründe bleiben unberührt). -/
  | nichtNach747
  | offen
  deriving DecidableEq, Repr

/-- § 747: Auf Antrag kann das Gericht den über Bergung oder Hilfsleistung geschlossenen Vertrag ändern oder für nichtig erklären, wenn er zur Zeit und unter dem Einfluss der Gefahr geschlossen und die Bedingungen unbillig sind (Satz 1) oder wenn ein Vertragschließender durch arglistige Täuschung bestimmt wurde oder der Lohn außerordentlich außer Verhältnis zu den Diensten steht (Satz 2). Im Fall des Übereinkommens (Art 7) genügt außerdem die Verheimlichung. Bei offenem Recht `offen`.
    @key 10001702/p747/t1/satz1, 10001702/p747/t1/satz2 -/
def vertragsaenderung747 (r : Regime) (antrag zurZeitDerGefahr unterEinflussDerGefahr unbillig arglistigeTaeuschung
    verheimlichung ausserordentlichesMissverhaeltnis : Wertung) : Vertragsaenderung :=
  let grundUgb := Wertung.oder (Wertung.und (Wertung.und zurZeitDerGefahr unterEinflussDerGefahr) unbillig)
    (Wertung.oder arglistigeTaeuschung ausserordentlichesMissverhaeltnis)
  let ergebnis (grund : Wertung) : Vertragsaenderung :=
    match Wertung.und antrag grund with
    | .ja => .gerichtKann
    | .nein => .nichtNach747
    | .offen => .offen
  match r with
  | .unternehmensgesetzbuch => ergebnis grundUgb
  | .uebereinkommen => ergebnis (Wertung.oder grundUgb verheimlichung)
  | .offen => .offen

/-! ## § 748: Herabsetzung oder Versagung -/

/-- Ergebnis des § 748. -/
inductive Kuerzung where
  /-- Der Lohn kann herabgesetzt oder gänzlich versagt werden. -/
  | kannHerabgesetztOderVersagtWerden
  | keinGrundNach748
  | offen
  deriving DecidableEq, Repr

/-- § 748: Der Lohn kann herabgesetzt oder versagt werden, wenn die Retter die Notwendigkeit durch Schuld herbeigeführt oder sich des Diebstahls, der Verheimlichung oder anderer unredlicher Handlungen schuldig gemacht haben. Art 8 des Übereinkommens nennt dieselben Gründe.
    @key 10001702/p748/t1 -/
def herabsetzung748 (notwendigkeitSchuldhaftHerbeigefuehrt diebstahl verheimlichung andereUnredlicheHandlung : Wertung) : Kuerzung :=
  match Wertung.oder (Wertung.oder notwendigkeitSchuldhaftHerbeigefuehrt diebstahl) (Wertung.oder verheimlichung andereUnredlicheHandlung) with
  | .ja => .kannHerabgesetztOderVersagtWerden
  | .nein => .keinGrundNach748
  | .offen => .offen

/-! ## Sätze -/

/-- **Befund (§ 744 Abs 1, 2):** Billiges Ermessen gilt genau dann, wenn keine Vereinbarung besteht; unter § 749 entscheidet dessen Verteilung. -/
theorem ermessen_nur_ohne_vereinbarung (v p : Wertung) :
    (grundlageBetrag v = .billigesErmessen ↔ v = .nein) ∧
    (grundlageVerteilung p v = .billigesErmessen ↔ p = .nein ∧ v = .nein) ∧
    (grundlageVerteilung p v = .verteilungNach749 ↔ p = .ja) := by
  cases v <;> cases p <;> decide

/-- **Befund (§ 744 Abs 3):** Nach dem UGB ist Geld immer die Form, und ein Bruchteil des Wertes braucht den übereinstimmenden Antrag. -/
theorem bergelohn_festsetzung_beispiele (a : Wertung) :
    festsetzungZulaessig .unternehmensgesetzbuch .geld a = .ja ∧ festsetzungZulaessig .unternehmensgesetzbuch .sachleistung a = .nein ∧
    festsetzungZulaessig .unternehmensgesetzbuch .bruchteilDesWertes a = a := by
  cases a <;> decide

/-- **Befund (§ 745 Abs 2):** Der Wert des Geretteten steht hinter jedem Umstand des Abs 1; für ungenannte Umstände ist das offen. -/
theorem wert_steht_hinten (a : Umstand) (h : stufe a = some 1) : gehtVor a .wertDesGeretteten = .ja ∧ gehtVor .wertDesGeretteten a = .nein := by
  unfold gehtVor
  rw [h]
  decide

theorem umstaende_beispiele :
    gehtVor .anderer .wertDesGeretteten = .offen ∧ gehtVor .erfolg .verwendeteZeit = .offen ∧
    stufe .zweckbestimmungDesRettendenSchiffes = some 1 ∧ stufe .wertDesGeretteten = some 2 ∧
    imLohnEnthalten .unternehmensgesetzbuch .sonstiges = .offen := by decide

/-- **Befund (§ 746):** Die drei genannten Posten sind nicht im Lohn enthalten. -/
theorem nicht_enthalten_746 (p : Posten) : imLohnEnthalten .unternehmensgesetzbuch p = .nein ↔ p ≠ .sonstiges := by
  cases p <;> decide

/-- **Befund (§ 747):** Ohne Antrag keine Änderung. Satz 1 verlangt Zeit, Einfluss der Gefahr und Unbilligkeit zusammen; Satz 2 genügt für sich. -/
theorem vertragsaenderung_beispiele :
    vertragsaenderung747 .unternehmensgesetzbuch .nein .ja .ja .ja .ja .ja .ja = .nichtNach747 ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .ja .ja .ja .nein .nein .nein = .gerichtKann ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .nein .ja .ja .nein .nein .nein = .nichtNach747 ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .ja .nein .ja .nein .nein .nein = .nichtNach747 ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .ja .ja .nein .nein .nein .nein = .nichtNach747 ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .nein .nein .nein .ja .nein .nein = .gerichtKann ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .nein .nein .nein .nein .nein .ja = .gerichtKann ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .nein .offen .nein .nein .nein .nein = .nichtNach747 ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .ja .ja .offen .nein .nein .nein = .offen := by decide

/-- **Befund (Übereinkommen Art 6 bis 8):** Verheimlichung allein gibt nach Art 7 die Anfechtung, nach § 747 nicht; zur Form des Lohns und zu den Kosten des § 746 sagt das Übereinkommen nichts, und bei offenem Recht gibt es keine Antwort. -/
theorem uebereinkommen_abweichung_bemessung :
    vertragsaenderung747 .uebereinkommen .ja .nein .nein .nein .nein .ja .nein = .gerichtKann ∧
    vertragsaenderung747 .unternehmensgesetzbuch .ja .nein .nein .nein .nein .ja .nein = .nichtNach747 ∧
    vertragsaenderung747 .uebereinkommen .ja .ja .ja .ja .nein .nein .nein = .gerichtKann ∧
    vertragsaenderung747 .uebereinkommen .ja .nein .nein .nein .nein .nein .nein = .nichtNach747 ∧
    vertragsaenderung747 .uebereinkommen .nein .ja .ja .ja .ja .ja .ja = .nichtNach747 ∧
    vertragsaenderung747 .offen .ja .ja .ja .ja .ja .ja .ja = .offen ∧
    festsetzungZulaessig .uebereinkommen .geld .ja = .offen ∧ festsetzungZulaessig .offen .geld .ja = .offen ∧
    imLohnEnthalten .uebereinkommen .behoerdlicheKostenUndGebuehren = .offen ∧
    imLohnEnthalten .offen .behoerdlicheKostenUndGebuehren = .offen := by decide

/-- **Befund (§ 748):** Jeder der vier Gründe genügt; ohne alle vier besteht kein Grund nach § 748. -/
theorem bergelohn_herabsetzung_beispiele :
    herabsetzung748 .ja .nein .nein .nein = .kannHerabgesetztOderVersagtWerden ∧
    herabsetzung748 .nein .ja .nein .nein = .kannHerabgesetztOderVersagtWerden ∧
    herabsetzung748 .nein .nein .ja .nein = .kannHerabgesetztOderVersagtWerden ∧
    herabsetzung748 .nein .nein .nein .ja = .kannHerabgesetztOderVersagtWerden ∧
    herabsetzung748 .nein .nein .nein .nein = .keinGrundNach748 ∧
    herabsetzung748 .nein .offen .nein .nein = .offen := by decide

end AustrianLawLean.UGB.BergelohnBemessung
