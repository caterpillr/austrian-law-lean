import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Schiffer

/-!
# Seehandel: Pfandrecht, Auslieferung und persönliche Haftung für Bergungskosten (§§ 751 bis 753 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 751 (`NOR12022288`), § 752 (`NOR12022289`), § 753 (`NOR12022290`). Zum Verweis in § 751 Abs 2: der frühere § 696 (`NOR12022233`, Fassung bis 31. Dezember 2006) und § 906 Abs 14.

Fünftes Buch ‚Seehandel‘, Achter Abschnitt ‚Bergung und Hilfsleistung in Seenot‘. Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. Gleiches gilt für §§ 752 und 753. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

Zitate:
* **§ 751 UGB:**
  * § 751 Abs 1: „Wegen der Bergungs- und Hilfskosten, insbesondere auch wegen des Berge- und Hilfslohns, steht dem Gläubiger ein Pfandrecht an den geborgenen oder geretteten Gegenständen, an den geborgenen Gegenständen bis zur Sicherheitsleistung zugleich das Zurückbehaltungsrecht zu.“
  * § 751 Abs 2: „Auf die Geltendmachung des Pfandrechts finden die Vorschriften des § 696 entsprechende Anwendung.“
* **§ 752 UGB:**
  * § 752 Abs 1: „Der Schiffer darf die Güter vor der Befriedigung oder Sicherstellung des Gläubigers weder ganz noch teilweise ausliefern, widrigenfalls er dem Gläubiger insoweit persönlich verpflichtet wird, als dieser aus den ausgelieferten Gütern zur Zeit der Auslieferung hätte befriedigt werden können.“
  * § 752 Abs 2: „Hat der Reeder die Handlungsweise des Schiffers angeordnet, so kommen die Vorschriften des § 512, Abs. 2, 3, zur Anwendung.“
* **§ 753 UGB:**
  * § 753 Abs 1: „Eine persönliche Verpflichtung zur Entrichtung der Bergungs- und Hilfskosten wird durch die Bergung oder Rettung an sich nicht begründet.“
  * § 753 Abs 2: „Der Empfänger von Gütern wird jedoch, wenn ihm bei der Annahme der Güter bekannt ist, daß davon Bergungs- oder Hilfskosten zu berichtigen sind, für diese Kosten insoweit persönlich verpflichtet, als sie, falls die Auslieferung nicht erfolgt wäre, aus den Gütern hätten berichtigt werden können.“
  * § 753 Abs 3: „Sind noch andere Gegenstände gemeinschaftlich mit den ausgelieferten Gütern geborgen oder gerettet, so geht die persönliche Haftung des Empfängers über den Betrag nicht hinaus, welcher bei einer Verteilung der Kosten über sämtliche Gegenstände auf die ausgelieferten Güter fällt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zum Verweis des § 751 Abs 2:
* **§ 696 UGB (alt, bis 31. Dezember 2006):**
  * § 696 Abs 1: „Wird zur Zahlungszeit die Bodmereischuld nicht bezahlt, so kann sich der Gläubiger aus den verbodmeten Gegenständen befriedigen. Die Befriedigung erfolgt nach den für die Zwangsvollstreckung geltenden Vorschriften.“
  * § 696 Abs 3: „Zum Nachteil eines dritten Erwerbers, der den Besitz der verbodmeten Ladung in gutem Glauben erlangt hat, kann der Gläubiger von seinen Rechten keinen Gebrauch machen.“

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. Zu §§ 751 bis 753 nichts.

## Spannungen

### § 751 Abs 2 verweist auf den aufgehobenen § 696
**Art:** Novelle

**Wortlaut:** § 751 Abs 2 UGB: „Auf die Geltendmachung des Pfandrechts finden die Vorschriften des § 696 entsprechende Anwendung.“ (`NOR12022288`)

**Änderungsgesetz:** Das Handelsrechts-Änderungsgesetz, BGBl. I Nr. 120/2005, hat die §§ 679 bis 699 mit Ablauf des 31. Dezember 2006 außer Kraft gesetzt (§ 906 Abs 14 UGB). Sein Art. XXX Abs 2 sagt (Wortlaut laut Bundesgesetzblatt, im RIS kein eigenes Dokument): ‚Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes einschließlich der Übergangsvorschriften.‘ Wie beim Pfandrecht des Verfrachters (`ZeitfrachtPfandrechtVerfrachter.gutglaubensGleichstellung`) zählt dazu auch das UGB selbst. Für § 696 enthält das Änderungsgesetz aber keine entsprechende Bestimmung; die Übergangsvorschrift (§ 906 Abs 14) erhält nur das alte Recht für frühere Sachverhalte.

**Modell:** `verweisziel751`: Für Sachverhalte vor 2007 führt der Verweis auf das alte Recht, seit 2007 auf keine Nachfolgebestimmung. Für Schiff und Fracht gilt trotzdem § 761, denn die Bergungs- und Hilfskosten sind Schiffsgläubigerforderungen (§ 754 Z 4); für die geretteten Güter ist die Klage und der Schutz eines gutgläubigen Erwerbers nicht geregelt. Siehe die Seite zu den Gesetzesfehlern.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 751 Abs 1 sagt ‚an den geborgenen Gegenständen bis zur Sicherheitsleistung zugleich das Zurückbehaltungsrecht‘; an nur geretteten Gegenständen gewährt § 751 keines.
* § 752 Abs 1 nennt den Schiffer; wer sonst ausliefert, ist nicht geregelt.
* § 752 Abs 2 verweist auf § 512 Abs 2 und 3, die nur ‚vorgenannte Personen‘ aus § 512 Abs 1 nennen; der Berge- und Hilfslohnberechtigte steht dort nicht. Das Modell wendet die Regel auf ihn an (Lesart, dem Verweis entnommen).
* § 753 Abs 3 nennt keinen Verteilungsschlüssel; der Anteil ist Eingabe.

## Befunde

* **Pfandrecht an allem Geretteten, Zurückbehalten nur beim Geborgenen (`bergelohn_sicherung_beispiele`).**
* **Der Verweis auf die aufgehobene Bodmerei (`bergelohn_verweis_beispiele`):** Seit 2007 fehlt für die geretteten Güter die Klage-Regel.
* **Wer zu früh ausliefert, haftet höchstens mit dem, was zu holen war (`schiffer_gedeckelt`, `schiffer_beispiele`).**
* **Ohne Kenntnis haftet der Empfänger nicht (`bergelohn_empfaenger_beispiele`).**

**Annahmen:** Forderung, Sicherheit, Kenntnis und Anordnung sind Eingaben. § 752 Abs 2 verwendet `Schiffer.befreitDurchAnweisung` und `Schiffer.reederPersoenlichVerpflichtet`.

## Nicht modelliert

* Die Geltendmachung des Pfandrechts selbst (§ 751 Abs 2 verweist seit 2007 auf keine Nachfolgebestimmung; für Schiff und Fracht siehe § 761), die Höhe der Sicherheit und die Verwertung.

* @nicht-modelliert 10001702/p696: aufgehoben mit Ablauf des 31. Dezember 2006; hier nur zur Erklärung des Verweises in § 751 Abs 2 zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 751 bis 753 UGB (Pfandrecht und Zurückbehaltungsrecht, Verweis auf den aufgehobenen § 696, Auslieferung durch den Schiffer, persönliche Haftung des Empfängers) | `bergelohn_sicherung_beispiele`, `bergelohn_verweis_beispiele`, `schiffer_gedeckelt`, `bergelohn_empfaenger_beispiele`

namespace AustrianLawLean.UGB.BergelohnPfandrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 751: Pfandrecht und Zurückbehaltungsrecht -/

/-- Wie der Gegenstand in Sicherheit kam: Bergung (§ 740) oder bloße Rettung durch Hilfsleistung. -/
inductive Rettungsweg where
  | geborgen
  | gerettet
  deriving DecidableEq, Repr

/-- Ergebnis der Sicherungsrechte. -/
inductive Sicherungsrecht where
  | besteht
  /-- § 751 gewährt es nicht. -/
  | nichtNach751
  | offen
  deriving DecidableEq, Repr

/-- § 751 Abs 1: Wegen der Bergungs- und Hilfskosten, insbesondere des Lohnes, hat der Gläubiger ein Pfandrecht an den geborgenen oder geretteten Gegenständen (erster Wert); das Zurückbehaltungsrecht besteht nur an geborgenen Gegenständen und nur bis zur Sicherheitsleistung (zweiter Wert).
    @key 10001702/p751/abs1 -/
def sicherungsrechte751 (weg : Rettungsweg) (forderungAufBergungsOderHilfskosten sicherheitGeleistet : Wertung) :
    Sicherungsrecht × Sicherungsrecht :=
  let alsRecht : Wertung → Sicherungsrecht
    | .ja => .besteht
    | .nein => .nichtNach751
    | .offen => .offen
  (alsRecht forderungAufBergungsOderHilfskosten,
    match weg with
    | .gerettet => .nichtNach751
    | .geborgen => alsRecht (Wertung.und forderungAufBergungsOderHilfskosten (Wertung.nicht sicherheitGeleistet)))

/-- Das Ziel des Verweises in § 751 Abs 2. -/
inductive Verweisziel where
  /-- § 696 in der bis 31. Dezember 2006 geltenden Fassung (Sachverhalte vor 2007, § 906 Abs 14). -/
  | paragraph696AltesRecht
  /-- § 696 ist aufgehoben und das Änderungsgesetz enthält keine entsprechende Bestimmung (Art. XXX Abs 2). -/
  | aufgehobenOhneNachfolge
  deriving DecidableEq, Repr

/-- Der erste Tag, an dem § 696 aufgehoben ist (§ 906 Abs 14: mit Ablauf des 31. Dezember 2006). -/
def paragraph696Ausserkraft : Datum := ⟨2007, 1, 1⟩

/-- § 751 Abs 2: Auf die Geltendmachung des Pfandrechts finden die Vorschriften des § 696 entsprechende Anwendung. § 696 trat mit Ablauf des 31. Dezember 2006 außer Kraft (§ 906 Abs 14 UGB), für frühere Sachverhalte gilt das alte Recht weiter; der Tag ist der des Sachverhalts.
    @key 10001702/p751/abs2 -/
def verweisziel751 (sachverhalt : Datum) : Verweisziel :=
  if Datum.lt sachverhalt paragraph696Ausserkraft then .paragraph696AltesRecht else .aufgehobenOhneNachfolge

/-! ## § 752: Auslieferung durch den Schiffer -/

/-- § 752 Abs 1: Der Schiffer darf die Güter vor der Befriedigung oder Sicherstellung des Gläubigers weder ganz noch teilweise ausliefern.
    @key 10001702/p752/abs1 -/
def auslieferungVerboten (befriedigt sichergestellt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht befriedigt) (Wertung.nicht sichergestellt)

/-- § 752 Abs 1: Liefert er trotzdem aus, haftet er persönlich, soweit der Gläubiger zur Zeit der Auslieferung aus den ausgelieferten Gütern hätte befriedigt werden können. Ohne Auslieferung oder ohne Verbot haftet er nach Abs 1 nicht (`some 0`); ist das Verbot ungewiss, kein Betrag.
    @key 10001702/p752/abs1 -/
def schifferHaftungCent (verboten : Wertung) (ausgeliefert : Bool) (forderungCent ausDenGuternZurZeitDerAuslieferungCent : Nat) :
    Option Nat :=
  if ¬ ausgeliefert then some 0
  else
    match verboten with
    | .ja => some (min forderungCent ausDenGuternZurZeitDerAuslieferungCent)
    | .nein => some 0
    | .offen => none

/-- § 752 Abs 2 mit § 512 Abs 2, 3: Hat der Reeder die Auslieferung angeordnet, befreit die Anweisung den Schiffer nicht, und der unterrichtete Reeder wird persönlich verpflichtet. Lesart: Der Berge- und Hilfslohnberechtigte steht den in § 512 Abs 1 genannten Personen gleich (hier: als Kreditschiffsgläubiger geführt).
    @key 10001702/p752/abs2 -/
def anordnungDesReeders (angeordnet : Bool) (reederUnterrichtet : Wertung) : Wertung × Wertung :=
  (AustrianLawLean.UGB.Schiffer.befreitDurchAnweisung .kreditSchiffsglaeubiger angeordnet,
    AustrianLawLean.UGB.Schiffer.reederPersoenlichVerpflichtet angeordnet reederUnterrichtet)

/-! ## § 753: Persönliche Verpflichtung -/

/-- § 753 Abs 1 und 2: Was für den Empfänger persönlich zu zahlen ist. Die Bergung an sich begründet keine persönliche Verpflichtung; erst wenn der Empfänger bei der Annahme weiß, dass Bergungs- oder Hilfskosten zu berichtigen sind, haftet er, soweit sie ohne Auslieferung aus den Gütern hätten berichtigt werden können.
    @key 10001702/p753/abs1, 10001702/p753/abs2 -/
def empfaengerHaftungCent (kenntnisBeiAnnahme : Wertung) (kostenCent ausDenGuternBerichtigbarCent : Nat) : Option Nat :=
  match kenntnisBeiAnnahme with
  | .ja => some (min kostenCent ausDenGuternBerichtigbarCent)
  | .nein => some 0
  | .offen => none

/-- § 753 Abs 3: Sind andere Gegenstände gemeinschaftlich mit den ausgelieferten Gütern geborgen, geht die Haftung nicht über den Betrag hinaus, der bei einer Verteilung der Kosten über sämtliche Gegenstände auf die ausgelieferten Güter fällt (Eingabe: Der Schlüssel der Verteilung ist nicht genannt). Ist kein anderer Gegenstand geborgen, gilt nur Abs 2.
    @key 10001702/p753/abs3 -/
def empfaengerHaftungGemeinschaftlichCent (abs2 : Option Nat) (andereGemeinschaftlichGeborgen : Bool)
    (anteilDerAusgeliefertenGueterCent : Option Nat) : Option Nat :=
  if andereGemeinschaftlichGeborgen then
    match abs2, anteilDerAusgeliefertenGueterCent with
    | some 0, _ => some 0
    | some h, some a => some (min h a)
    | _, _ => none
  else abs2

/-! ## Sätze -/

/-- **Befund (§ 751 Abs 1):** Das Pfandrecht besteht an geborgenen und geretteten Gegenständen, das Zurückbehaltungsrecht nur an geborgenen und nur bis zur Sicherheit. -/
theorem bergelohn_sicherung_beispiele :
    sicherungsrechte751 .geborgen .ja .nein = (.besteht, .besteht) ∧
    sicherungsrechte751 .gerettet .ja .nein = (.besteht, .nichtNach751) ∧
    sicherungsrechte751 .geborgen .ja .ja = (.besteht, .nichtNach751) ∧
    sicherungsrechte751 .geborgen .nein .nein = (.nichtNach751, .nichtNach751) ∧
    sicherungsrechte751 .geborgen .offen .nein = (.offen, .offen) ∧
    sicherungsrechte751 .geborgen .ja .offen = (.besteht, .offen) := by decide

/-- **Befund (§ 751 Abs 2):** Bis Ende 2006 führt der Verweis auf § 696, seit 2007 auf keine Nachfolgebestimmung. -/
theorem bergelohn_verweis_beispiele :
    verweisziel751 ⟨2006, 12, 31⟩ = .paragraph696AltesRecht ∧ verweisziel751 ⟨2007, 1, 1⟩ = .aufgehobenOhneNachfolge ∧
    verweisziel751 ⟨2026, 12, 24⟩ = .aufgehobenOhneNachfolge := by decide

/-- **Befund (§ 752 Abs 1):** Die Haftung des Schiffers übersteigt weder die Forderung noch das, was aus den Gütern zu holen war. -/
theorem schiffer_gedeckelt (v : Wertung) (a : Bool) (f g n : Nat) (h : schifferHaftungCent v a f g = some n) : n ≤ f ∧ n ≤ g := by
  unfold schifferHaftungCent at h
  split at h
  · injection h with h; omega
  · cases v <;> simp at h <;> omega

theorem schiffer_beispiele :
    auslieferungVerboten .nein .nein = .ja ∧ auslieferungVerboten .ja .nein = .nein ∧ auslieferungVerboten .nein .ja = .nein ∧
    auslieferungVerboten .nein .offen = .offen ∧ schifferHaftungCent .ja true 1000 400 = some 400 ∧
    schifferHaftungCent .ja true 300 400 = some 300 ∧ schifferHaftungCent .ja false 1000 400 = some 0 ∧
    schifferHaftungCent .nein true 1000 400 = some 0 ∧ schifferHaftungCent .offen true 1000 400 = none ∧
    anordnungDesReeders true .ja = (.nein, .ja) ∧ anordnungDesReeders true .nein = (.nein, .offen) ∧
    anordnungDesReeders false .ja = (.offen, .offen) := by decide

/-- **Befund (§ 753):** Ohne Kenntnis bei der Annahme haftet der Empfänger nicht; mit Kenntnis bis zu dem, was aus den Gütern zu holen war, und bei mehreren Gegenständen höchstens mit dem Anteil der seinen. -/
theorem bergelohn_empfaenger_beispiele :
    empfaengerHaftungCent .nein 1000 800 = some 0 ∧ empfaengerHaftungCent .ja 1000 800 = some 800 ∧
    empfaengerHaftungCent .ja 500 800 = some 500 ∧ empfaengerHaftungCent .offen 1000 800 = none ∧
    empfaengerHaftungGemeinschaftlichCent (some 800) true (some 300) = some 300 ∧
    empfaengerHaftungGemeinschaftlichCent (some 800) true (some 900) = some 800 ∧
    empfaengerHaftungGemeinschaftlichCent (some 800) true none = none ∧
    empfaengerHaftungGemeinschaftlichCent (some 0) true none = some 0 ∧
    empfaengerHaftungGemeinschaftlichCent (some 800) false (some 300) = some 800 ∧
    empfaengerHaftungGemeinschaftlichCent none false (some 300) = none := by decide

end AustrianLawLean.UGB.BergelohnPfandrecht
