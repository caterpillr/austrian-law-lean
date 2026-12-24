import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz

/-!
# Seehandel: Aufenthalt, Ausbesserung, Abweichung und Kosten (§§ 635, 636a, 637, 638, 639, 641 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 635 (`NOR12022169`), § 636a (`NOR12022171`), § 637 (`NOR12022172`), § 638 (`NOR12022173`), § 639 (`NOR12022174`), § 641 (`NOR12022176`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an das Ende des Frachtvertrags durch Zufall. §§ 635, 637, 638, 639 und 641 stehen laut RIS seit 1. 3. 1939, § 636a seit 1. 1. 1940 in Kraft (zuletzt geändert durch dRGBl. I S 2501/1939); frühere Fassungen sind nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Wo der Text schweigt, ist das Ergebnis `offen`.

Zitate:
* **§ 635 UGB:**
  * § 635 Satz 1: „Muß das Schiff, nachdem es die Ladung eingenommen hat, vor dem Antritte der Reise im Abladungshafen oder nach dem Antritte der Reise in einem Zwischen- oder Nothafen infolge eines der im § 629 erwähnten Ereignisse liegen bleiben, so werden die Kosten des Aufenthalts, auch wenn die Erfordernisse der großen Haverei nicht vorliegen, über Schiff, Fracht und Ladung nach den Grundsätzen der großen Haverei verteilt, gleichviel ob demnächst der Vertrag aufgehoben oder vollständig erfüllt wird.“
  * § 635 Satz 2: „Zu den Kosten des Aufenthalts werden alle im § 706, Nr. 4, Abs. 2, aufgeführten Kosten gezählt, diejenigen des Ein- und Auslaufens jedoch nur, wenn wegen des Hindernisses ein Nothafen angelaufen ist.“
* **§ 636a UGB:**
  * § 636a: „Eine Abweichung von dem Reiseweg, die der Schiffer zum Zwecke der Rettung von Leben oder Eigentum zur See oder sonst gerechtfertigterweise vornimmt, hat auf die Rechte und Pflichten der Parteien keinen Einfluß, insbesondere haftet der Verfrachter nicht für den daraus entstehenden Schaden.“
* **§ 637 UGB:**
  * § 637 Abs 1 Satz 1: „Abgesehen von den Fällen der §§ 629 bis 636 hat ein Aufenthalt, den die Reise vor oder nach ihrem Antritte durch Naturereignisse oder andere Zufälle erleidet, auf die Rechte und Pflichten der Parteien keinen Einfluß, es sei denn, daß der erkennbare Zweck des Vertrags durch einen solchen Aufenthalt vereitelt wird.“
  * § 637 Abs 1 Satz 2: „Der Befrachter ist jedoch befugt, während jedes durch einen Zufall entstandenen voraussichtlich längeren Aufenthalts die bereits in das Schiff geladenen Güter auf seine Gefahr und Kosten gegen Sicherheitsleistung für die rechtzeitige Wiedereinladung auszuladen.“
  * § 637 Abs 1 Satz 3: „Unterläßt er die Wiedereinladung, so hat er die volle Fracht zu zahlen.“
  * § 637 Abs 1 Satz 4: „In jedem Falle hat er den Schaden zu ersetzen, der aus der von ihm veranlaßten Wiederausladung entsteht.“
  * § 637 Abs 2: „Ist der Aufenthalt durch eine Verfügung von hoher Hand herbeigeführt, so ist für die Dauer der Verfügung keine Fracht zu bezahlen, wenn diese nach Zeit bedungen war (§ 622).“
* **§ 638 UGB:**
  * § 638 Satz 1: „Muß das Schiff während der Reise ausgebessert werden, so hat der Befrachter die Wahl, ob er die ganze Ladung an dem Orte, wo sich das Schiff befindet, gegen Berichtigung der vollen Fracht und der übrigen Forderungen des Verfrachters (§ 614) und gegen Berichtigung oder Sicherstellung der im § 615 bezeichneten Forderungen zurücknehmen oder die Wiederherstellung abwarten will.“
  * § 638 Satz 2: „Im letzteren Falle ist für die Dauer der Ausbesserung keine Fracht zu bezahlen, wenn diese nach Zeit bedungen war.“
* **§ 639 UGB:**
  * § 639 Satz 1: „Wird der Frachtvertrag nach den §§ 628 bis 634 aufgelöst, so werden die Kosten der Ausladung aus dem Schiffe von dem Verfrachter, die übrigen Löschungskosten von dem Befrachter getragen.“
  * § 639 Satz 2: „Hat der Zufall jedoch nur die Ladung betroffen, so fallen die sämtlichen Kosten der Löschung dem Befrachter zur Last.“
  * § 639 Satz 3: „Dasselbe gilt, wenn im Falle des § 636 ein Teil der Ladung gelöscht wird.“
  * § 639 Satz 4: „Muß in einem solchen Falle behufs der Löschung ein Hafen angelaufen werden, so hat der Befrachter auch die Hafenkosten zu tragen.“
* **§ 641 UGB:**
  * § 641 Abs 1 Satz 1: „Bezieht sich der Vertrag nicht auf das Schiff im ganzen, sondern nur auf einen verhältnismäßigen Teil oder einen bestimmt bezeichneten Raum des Schiffes oder auf Stückgüter, so gelten die Vorschriften der §§ 628 bis 640 mit folgenden Abweichungen:“
  * § 641 Abs 1 Z 1: „in den Fällen der §§ 629, 634 ist jeder Teil sogleich nach dem Eintritte des Hindernisses und ohne Rücksicht auf dessen Dauer befugt, von dem Vertrage zurückzutreten;“
  * § 641 Abs 1 Z 2: „im Falle des § 636 kann von dem Befrachter das Recht, von dem Vertrage zurückzutreten, nicht ausgeübt werden;“
  * § 641 Abs 1 Z 3: „im Falle des § 637 steht dem Befrachter das Recht der einstweiligen Löschung nur zu, wenn die übrigen Befrachter ihre Genehmigung erteilen;“
  * § 641 Abs 1 Z 4: „im Falle des § 638 kann der Befrachter die Güter gegen Entrichtung der vollen Fracht und der übrigen Forderungen nur zurücknehmen, wenn während der Ausbesserung die Löschung dieser Güter ohnehin erfolgt ist.“
  * § 641 Abs 2: „Die Vorschriften der §§ 587, 589 bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §N‘ und ‚HGB §N‘ für N = 635, 636a, 637, 638, 639 und 641 (je 0 Treffer). VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges. Zu diesen Paragraphen keine Rechtssätze gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 635 verweist für die Aufenthaltskosten auf die ‚im § 706, Nr. 4, Abs. 2, aufgeführten Kosten‘; die Kostenarten selbst und die Berechnung der großen Haverei (§§ 700 ff.) sind hier nicht modelliert.
* § 639 Satz 1 verteilt nur bei Auflösung nach den §§ 628 bis 634; die Ausladung bei § 636 ordnet Satz 3 dem Befrachter zu. Wer die Hafenkosten in anderen Fällen als denen der Sätze 2 und 3 trägt, sagt der Text nicht.
* § 637 Abs 1 Satz 1 lässt den Aufenthalt ohne Einfluss, ‚es sei denn‘, der erkennbare Zweck wird vereitelt; was dann gilt, sagt Satz 1 nicht.

## Befunde

* **Aufenthaltskosten (`aufenthaltskosten_635_beispiele`):** Bei Liegenbleiben wegen eines Ereignisses des § 629 nach dem Grundsatz der großen Haverei auf Schiff, Fracht und Ladung; die Kosten des Ein- und Auslaufens nur beim Nothafen.
* **Löschungskosten (`loeschkosten_639_gdw`, `loeschkosten_639_beispiele`):** Nach Auflösung Ausladung aus dem Schiff Verfrachter, übrige Löschung Befrachter; trifft der Zufall nur die Ladung oder wird bei § 636 ein Teil gelöscht, alles Befrachter.
* **Aufenthalt und Zwischenlöschung (`aufenthalt_637_beispiele`):** Ein Aufenthalt durch Naturereignisse oder andere Zufälle hat ohne Vereitelung des Zwecks keinen Einfluss (bei eigenem Verschulden sagt § 637 nichts); Zwischenlöschung auf eigene Gefahr und Kosten gegen Sicherheit, bei Teil-, Raum- und Stückgutvertrag nur mit Genehmigung der übrigen Befrachter.
* **Ausbesserung (`ausbesserung_638_beispiele`):** Rücknahme gegen volle Fracht und Forderungen oder Abwarten; ohne ganzes Schiff Rücknahme nur, wenn ohnehin gelöscht wurde.
* **Abweichung (`abweichung_636a_gdw`):** Weicht das Schiff zur Rettung oder sonst gerechtfertigt ab, hat das auf Rechte und Pflichten keinen Einfluss, und der Verfrachter haftet für den Schaden daraus nicht.

**Annahmen:**
* ‚Erkennbarer Zweck vereitelt‘, ‚voraussichtlich längerer Aufenthalt‘ und ‚gerechtfertigterweise‘ sind Wertungen des Aufrufers.

## Nicht modelliert

* Kostenarten und Berechnung der großen Haverei, Höhe der Fracht, der Forderungen und des Schadens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 635, 636a, 637, 638, 639, 641 UGB (Seehandel: Aufenthaltskosten, Löschungs- und Hafenkosten, Aufenthalt, Zwischenlöschung, Ausbesserung mit Rücknahme, gerechtfertigte Abweichung) | `aufenthaltskosten_635_beispiele`, `loeschkosten_639_gdw`, `loeschkosten_639_beispiele`, `aufenthalt_637_beispiele`, `ausbesserung_638_beispiele`, `abweichung_636a_gdw`

namespace AustrianLawLean.UGB.AufenthaltAusbesserungKosten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand)

/-! ## §§ 635 und 639: Wer die Kosten trägt -/

/-- Wer einen Kostenposten trägt. -/
inductive Traeger635 where
  | verfrachter
  | befrachter
  | verteiltUeberSchiffFrachtLadung
  | nichtInDieVerteilung
  | offen
  deriving DecidableEq, Repr

/-- Welche Aufenthaltskosten (§ 635 Satz 2). -/
inductive Aufenthaltskosten where
  | aufenthalt
  | einUndAuslaufen
  deriving DecidableEq, Repr

/-- § 635: Muss das Schiff nach Einnahme der Ladung (im Abladungshafen vor Antritt oder in einem Zwischen- oder Nothafen nach Antritt) wegen eines Ereignisses des § 629 liegen bleiben, werden die Kosten des Aufenthalts über Schiff, Fracht und Ladung verteilt, gleichviel ob der Vertrag aufgehoben oder erfüllt wird; die Kosten des Ein- und Auslaufens zählen nur, wenn wegen des Hindernisses ein Nothafen angelaufen ist.
    @key p635/t1/satz1, p635/t1/satz2 -/
def aufenthaltskosten635 (art : Aufenthaltskosten) (liegenbleibenNachEinnahmeWegen629 nothafenWegenHindernisAngelaufen : Wertung) : Traeger635 :=
  if liegenbleibenNachEinnahmeWegen629 = .ja then
    match art with
    | .aufenthalt => .verteiltUeberSchiffFrachtLadung
    | .einUndAuslaufen =>
      match nothafenWegenHindernisAngelaufen with
      | .ja => .verteiltUeberSchiffFrachtLadung
      | .nein => .nichtInDieVerteilung
      | .offen => .offen
  else .offen

/-- Kostenposten der Löschung (§ 639). -/
inductive Loeschposten where
  | ausladungAusDemSchiff
  | uebrigeLoeschung
  | hafenkosten
  deriving DecidableEq, Repr

/-- § 639: Bei Auflösung nach den §§ 628 bis 634 trägt der Verfrachter die Kosten der Ausladung aus dem Schiff, der Befrachter die übrigen Löschungskosten; betraf der Zufall nur die Ladung oder wird bei § 636 ein Teil gelöscht, trägt der Befrachter alle Löschungskosten und, wenn dafür ein Hafen anzulaufen ist, auch die Hafenkosten.
    @key p639/t1/satz1, p639/t1/satz2, p639/t1/satz3, p639/t1/satz4 -/
def loeschkostenTraeger639 (posten : Loeschposten) (vertragAufgeloestNach628bis634 nurLadungBetroffen teilloeschungNach636 hafenZurLoeschungAngelaufen : Wertung) : Traeger635 :=
  let allesBefrachter := Wertung.oder teilloeschungNach636 (Wertung.und vertragAufgeloestNach628bis634 nurLadungBetroffen)
  match posten with
  | .uebrigeLoeschung =>
    if Wertung.oder vertragAufgeloestNach628bis634 teilloeschungNach636 = .ja then .befrachter else .offen
  | .ausladungAusDemSchiff =>
    if allesBefrachter = .ja then .befrachter
    else if vertragAufgeloestNach628bis634 = .ja ∧ nurLadungBetroffen = .nein ∧ teilloeschungNach636 = .nein then .verfrachter
    else .offen
  | .hafenkosten =>
    if Wertung.und allesBefrachter hafenZurLoeschungAngelaufen = .ja then .befrachter else .offen

/-! ## § 636a: Abweichung vom Reiseweg -/

/-- § 636a: Weicht der Schiffer zur Rettung von Leben oder Eigentum zur See oder sonst gerechtfertigterweise vom Reiseweg ab, hat das auf die Rechte und Pflichten der Parteien keinen Einfluss (`ja`); sonst sagt § 636a nichts (`offen`).
    @key p636a/t1 -/
def abweichungOhneEinfluss636a (zurRettung sonstGerechtfertigt : Wertung) : Wertung :=
  nurJa (Wertung.oder zurRettung sonstGerechtfertigt)

/-- § 636a („insbesondere“): Bei einer solchen Abweichung haftet der Verfrachter nicht für den daraus entstehenden Schaden (`nein`); sonst `offen`.
    @key p636a/t1 -/
def verfrachterHaftetFuerAbweichung (zurRettung sonstGerechtfertigt : Wertung) : Wertung :=
  if abweichungOhneEinfluss636a zurRettung sonstGerechtfertigt = .ja then .nein else .offen

/-! ## § 637: Aufenthalt durch Zufall -/

/-- § 637 Abs 1 Satz 1: Außerhalb der Fälle der §§ 629 bis 636 hat ein Aufenthalt durch Naturereignisse oder andere Zufälle keinen Einfluss auf die Rechte und Pflichten (`ja`), es sei denn, er vereitelt den erkennbaren Zweck des Vertrags. Ist der Aufenthalt nicht durch solche Ereignisse verursacht (etwa durch Verschulden), sagt Satz 1 nichts (`offen`).
    @key p637/abs1/satz1 -/
def aufenthaltOhneEinfluss637 (durchNaturereignisOderZufall fallDer629bis636 zweckVereitelt : Wertung) : Wertung :=
  nurJa (Wertung.und durchNaturereignisOderZufall (Wertung.und (Wertung.nicht fallDer629bis636) (Wertung.nicht zweckVereitelt)))

/-- § 637 Abs 1 Satz 2 und § 641 Abs 1 Z 3: Während eines durch Zufall entstandenen voraussichtlich längeren Aufenthalts darf der Befrachter die geladenen Güter auf seine Gefahr und Kosten gegen Sicherheit für die rechtzeitige Wiedereinladung ausladen; bei einem Vertrag nicht über das ganze Schiff nur, wenn die übrigen Befrachter zustimmen (sonst `nein`).
    @key p637/abs1/satz2, p641/abs1/z3 -/
def zwischenloeschungBefugt637 (g : Vertragsgegenstand) (laengererAufenthaltDurchZufall sicherheitGeleistet uebrigeBefrachterGenehmigen : Wertung) : Wertung :=
  let grund := Wertung.und laengererAufenthaltDurchZufall sicherheitGeleistet
  if g = .schiffImGanzen then nurJa grund
  else if uebrigeBefrachterGenehmigen = .nein then .nein
  else nurJa (Wertung.und grund uebrigeBefrachterGenehmigen)

/-- § 637 Abs 1 Satz 3 und 4: Unterlässt der Befrachter die Wiedereinladung, hat er die volle Fracht zu zahlen (erster Wert); den Schaden aus der von ihm veranlassten Wiederausladung hat er in jedem Fall zu ersetzen (zweiter Wert).
    @key p637/abs1/satz3, p637/abs1/satz4 -/
def folgenDerZwischenloeschung637 (wiedereinladungUnterlassen schadenAusVeranlassterAusladung : Wertung) : Wertung × Wertung :=
  (nurJa wiedereinladungUnterlassen, nurJa schadenAusVeranlassterAusladung)

/-! ## § 638: Ausbesserung während der Reise -/

/-- § 638 Satz 1 und § 641 Abs 1 Z 4: Muss das Schiff während der Reise ausgebessert werden, darf der Befrachter die Ladung gegen Berichtigung der vollen Fracht und der übrigen Forderungen (§ 614) und gegen Berichtigung oder Sicherstellung der Forderungen des § 615 zurücknehmen; bei einem Vertrag nicht über das ganze Schiff nur, wenn die Güter während der Ausbesserung ohnehin gelöscht wurden. Sonst bleibt das Abwarten (`offen`).
    @key p638/t1/satz1, p641/abs1/z4 -/
def ruecknahmeBeiAusbesserung638 (g : Vertragsgegenstand) (ausbesserungWaehrendDerReise volleFrachtUndForderungenBerichtigt forderungen615BerichtigtOderSichergestellt gueterOhnehinGeloescht : Wertung) : Wertung :=
  let grund := Wertung.und ausbesserungWaehrendDerReise (Wertung.und volleFrachtUndForderungenBerichtigt forderungen615BerichtigtOderSichergestellt)
  if g = .schiffImGanzen then nurJa grund
  else if gueterOhnehinGeloescht = .nein then .nein
  else nurJa (Wertung.und grund gueterOhnehinGeloescht)

/-! ## Sätze -/

theorem aufenthaltskosten_635_beispiele :
    aufenthaltskosten635 .aufenthalt .ja .nein = .verteiltUeberSchiffFrachtLadung ∧ aufenthaltskosten635 .einUndAuslaufen .ja .ja = .verteiltUeberSchiffFrachtLadung ∧
    aufenthaltskosten635 .einUndAuslaufen .ja .nein = .nichtInDieVerteilung ∧ aufenthaltskosten635 .einUndAuslaufen .ja .offen = .offen ∧
    aufenthaltskosten635 .aufenthalt .nein .ja = .offen ∧ aufenthaltskosten635 .einUndAuslaufen .offen .ja = .offen := by decide

theorem loeschkosten_639_beispiele :
    loeschkostenTraeger639 .ausladungAusDemSchiff .ja .nein .nein .nein = .verfrachter ∧
    loeschkostenTraeger639 .uebrigeLoeschung .ja .nein .nein .nein = .befrachter ∧
    loeschkostenTraeger639 .ausladungAusDemSchiff .ja .ja .nein .nein = .befrachter ∧
    loeschkostenTraeger639 .ausladungAusDemSchiff .nein .nein .ja .nein = .befrachter ∧
    loeschkostenTraeger639 .uebrigeLoeschung .nein .nein .ja .nein = .befrachter ∧
    loeschkostenTraeger639 .hafenkosten .ja .ja .nein .ja = .befrachter ∧ loeschkostenTraeger639 .hafenkosten .nein .nein .ja .ja = .befrachter ∧
    loeschkostenTraeger639 .hafenkosten .ja .ja .nein .nein = .offen ∧ loeschkostenTraeger639 .hafenkosten .ja .nein .nein .ja = .offen ∧
    loeschkostenTraeger639 .ausladungAusDemSchiff .ja .offen .nein .nein = .offen ∧ loeschkostenTraeger639 .ausladungAusDemSchiff .offen .nein .nein .nein = .offen ∧
    loeschkostenTraeger639 .uebrigeLoeschung .offen .nein .nein .nein = .offen ∧ loeschkostenTraeger639 .uebrigeLoeschung .nein .nein .nein .nein = .offen := by decide

/-- **Befund (§ 639):** Die Kosten der Ausladung aus dem Schiff fallen dem Verfrachter nur zu, wenn der Vertrag nach den §§ 628 bis 634 aufgelöst ist, nicht nur die Ladung betroffen war und kein Teil nach § 636 gelöscht wird. -/
theorem loeschkosten_639_gdw (a n t h : Wertung) :
    loeschkostenTraeger639 .ausladungAusDemSchiff a n t h = .verfrachter ↔ a = .ja ∧ n = .nein ∧ t = .nein := by
  cases a <;> cases n <;> cases t <;> cases h <;> decide

/-- **Befund (§ 636a):** Eine Abweichung zur Rettung oder sonst gerechtfertigt ändert Rechte und Pflichten nicht und begründet keine Haftung des Verfrachters; sonst sagt § 636a nichts. -/
theorem abweichung_636a_gdw (a b : Wertung) :
    (verfrachterHaftetFuerAbweichung a b = .nein ↔ a = .ja ∨ b = .ja) ∧ verfrachterHaftetFuerAbweichung a b ≠ .ja ∧
    (abweichungOhneEinfluss636a a b = .ja ↔ a = .ja ∨ b = .ja) ∧ abweichungOhneEinfluss636a a b ≠ .nein := by
  cases a <;> cases b <;> decide

theorem aufenthalt_637_beispiele :
    aufenthaltOhneEinfluss637 .ja .nein .nein = .ja ∧ aufenthaltOhneEinfluss637 .ja .nein .ja = .offen ∧ aufenthaltOhneEinfluss637 .ja .ja .nein = .offen ∧
    aufenthaltOhneEinfluss637 .nein .nein .nein = .offen ∧ aufenthaltOhneEinfluss637 .offen .nein .nein = .offen ∧
    zwischenloeschungBefugt637 .schiffImGanzen .ja .ja .nein = .ja ∧ zwischenloeschungBefugt637 .schiffImGanzen .ja .nein .ja = .offen ∧
    zwischenloeschungBefugt637 .stueckgueter .ja .ja .nein = .nein ∧ zwischenloeschungBefugt637 .verhaeltnismaessigerTeil .ja .ja .ja = .ja ∧
    zwischenloeschungBefugt637 .bestimmtBezeichneterRaum .ja .ja .offen = .offen ∧ zwischenloeschungBefugt637 .stueckgueter .nein .ja .ja = .offen ∧
    folgenDerZwischenloeschung637 .ja .nein = (.ja, .offen) ∧ folgenDerZwischenloeschung637 .nein .ja = (.offen, .ja) := by decide

theorem ausbesserung_638_beispiele :
    ruecknahmeBeiAusbesserung638 .schiffImGanzen .ja .ja .ja .nein = .ja ∧ ruecknahmeBeiAusbesserung638 .schiffImGanzen .ja .nein .ja .ja = .offen ∧
    ruecknahmeBeiAusbesserung638 .schiffImGanzen .ja .ja .nein .ja = .offen ∧ ruecknahmeBeiAusbesserung638 .schiffImGanzen .nein .ja .ja .ja = .offen ∧
    ruecknahmeBeiAusbesserung638 .stueckgueter .ja .ja .ja .nein = .nein ∧ ruecknahmeBeiAusbesserung638 .stueckgueter .ja .ja .ja .ja = .ja ∧
    ruecknahmeBeiAusbesserung638 .stueckgueter .ja .ja .ja .offen = .offen := by decide

end AustrianLawLean.UGB.AufenthaltAusbesserungKosten
