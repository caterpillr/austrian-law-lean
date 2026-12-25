import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Briefverkehr
import AustrianLawLean.StVG.PaketeUndBesuche

/-!
# Überwachung der Besuche und Telefonie (§§ 95, 96 und 96a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 95 (`NOR12037125`, seit 1. Jänner 1994), § 96 (`NOR12038320`, seit 1. Jänner 1997), § 96a (`NOR40281215`, seit 1. November 2026).
Früherer gelesener Stand des § 96a: `NOR12037127` (1. Jänner 1994 bis 31. Oktober 2026).

Zitate:
* **§ 95 StVG:**
  * § 95 Satz 1: „Die Besuche sind schonend zu überwachen.“
  * § 95 Satz 2: „Soweit in diesem Bundesgesetz nichts anderes bestimmt wird, kann sich die Überwachung auch auf den Inhalt des zwischen dem Strafgefangenen und dem Besucher geführten Gespräches erstrecken, soll sich jedoch auf Stichproben beschränken.“
  * § 95 Satz 3: „Erforderlichenfalls ist ein fremdsprachenkundiger Strafvollzugsbediensteter oder ein Dolmetscher beizuziehen.“
  * § 95 Satz 4: „Von der Beiziehung eines Dolmetschers ist jedoch abzusehen, wenn die damit verbundenen Kosten im Hinblick darauf, daß von dem Gespräch eine Gefährdung der Sicherheit und Ordnung der Anstalt nicht zu befürchten ist, mit dem Grundsatz einer sparsamen Verwaltung nicht in Einklang stünden.“
  * § 95 Satz 5: „Verstoßen die Strafgefangenen oder die Besucher gegen die Bestimmungen des § 94 Abs. 3 und 4, so sind sie in leichten Fällen abzumahnen.“
  * § 95 Satz 6: „Im Wiederholungsfalle oder bei ernsten Verstößen ist der Besuch unbeschadet der Zulässigkeit einer strafrechtlichen oder verwaltungsstrafrechtlichen Verfolgung abzubrechen.“
* **§ 96 StVG:**
  * § 96 Abs 1: „Besuche von Vertretern öffentlicher Stellen und von Betreuungsstellen sowie Besuche von Rechtsbeiständen (§ 90b Abs. 4 bis 6) sind auch außerhalb der im § 93 Abs. 1 genannten Zeitabstände während der Amtsstunden zu gestatten.“
  * § 96 Abs 2 Satz 1: „Der Inhalt der zwischen den Strafgefangenen und den im Abs. 1 genannten Besuchern geführten Gespräche ist nicht zu überwachen.“
  * § 96 Abs 2 Satz 2: „Eine inhaltliche Überprüfung der von diesen Besuchern mitgeführten Schriftstücke und sonstigen Unterlagen ist nur in den Fällen des § 90b Abs. 3 Z 2 lit. b und c zulässig.“
* **§ 96a StVG:**
  * § 96a Satz 1: „Strafgefangenen sind Sprach- und Videotelefonie, insbesondere mit Angehörigen, gesetzlichen Vertretern und sozialen Einrichtungen sowie mit öffentlichen Stellen, Rechtsbeiständen und Betreuungsstellen (§ 90b Abs. 4 bis 6), zu ermöglichen.“
  * § 96a Satz 2: „Der Inhalt der zwischen den Strafgefangenen und den im § 90b Abs. 4 bis 6 genannten Personen und Stellen geführten Gespräche ist nicht zu überwachen; im übrigen kann auf eine Überwachung des Gesprächsinhalts verzichtet werden, soweit keine Bedenken bestehen.“
  * § 96a Satz 3: „Soweit der Gesprächsinhalt überwacht wird, gelten die §§ 94 Abs. 3 und 4 und 95 sinngemäß.“
  * § 96a Satz 4: „Für die Bestreitung der Kosten gilt § 92 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter der Norm § 95, § 96 und § 96a StVG, jeweils 0 Treffer; das heißt nur, dass unter diesen Normen nichts verzeichnet ist. Dazu eine Volltextabfrage ‚StVG Telefongespräch Verteidiger Überwachung‘ (Justiz), 0 Treffer. VwGH und VfGH zu diesen drei Paragraphen nicht abgefragt.

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Besuche der geschützten Stellen außerhalb der Besuchszeiten.** § 96 Abs 1 lässt diese Besuche ‚auch außerhalb der im § 93 Abs. 1 genannten Zeitabstände während der Amtsstunden‘ zu. § 94 Abs 1 Satz 1 erlaubt Besuche außerhalb der Besuchszeiten nur in den Fällen des § 93 Abs 2 (Modul zu den §§ 93 und 94). Lesart A: § 96 Abs 1 ist die besondere Regel, die ganze Amtszeit steht offen. Lesart B: § 96 Abs 1 befreit nur von den Zeitabständen, nicht von den Besuchszeiten. Liegen die Amtsstunden außerhalb der Besuchszeiten, gibt das Modell ‚offen‘ aus. Außerhalb der Amtsstunden sagt § 96 Abs 1 nichts, weil die Bestimmung nur erweitert (‚auch‘): Das Modell gibt ‚nicht geregelt‘ aus. Für diese Zeit gilt § 94 Abs 1 weiter (Besuche während der Besuchszeiten, etwa am Abend; außerhalb davon `PaketeUndBesuche.besuchAusserhalbDerZeiten`).

## Befunde

* **Das Gespräch mit dem Rechtsbeistand wird nicht mitgehört (`stvgBesuchInhaltSchutz`, `stvgTelefonInhaltSchutz`):** Bei öffentlichen Stellen, Rechtsbeiständen und Betreuungsstellen verbietet das Gesetz die Überwachung des Gesprächsinhalts, beim Besuch wie am Telefon.
* **Telefonie ist seit 1. November 2026 nicht mehr an besondere Gründe gebunden (`stvgTelefonieGrenzen`):** Bis 31. Oktober 2026 waren Telefongespräche ‚aus berücksichtigungswürdigen Gründen‘ zu ermöglichen; seit 1. November 2026 sind Sprach- und Videotelefonie ohne diese Bedingung zu ermöglichen.
* **Leichte Verstöße und Wiederholung (`stvgBesuchAbmahnungAbbruch`):** Im leichten Fall wird abgemahnt; bei Wiederholung oder ernstem Verstoß ist der Besuch abzubrechen. Ein Verstoß, der weder leicht noch ernst noch wiederholt ist, hat im Wortlaut keine eigene Maßnahme.

**Annahmen:** Die Zuordnung des Gegenübers zu den Gruppen der §§ 90b Abs 4 bis 6 wird als gegeben genommen (Typ `Gruppe` aus dem Briefverkehr-Modul). Ob ein Verstoß, ein leichter Fall, eine Wiederholung oder ein ernster Verstoß vorliegt, ist eine Wertung der Anstalt.

## Nicht modelliert

* @nicht-modelliert p95/t1/satz1: ‚schonend zu überwachen‘ ist eine Art des Vorgehens ohne eigenes Merkmal; das Modell rechnet daraus kein Ergebnis.
* @nicht-modelliert p96a/t1/satz3: Verweisung auf die sinngemäße Anwendung der §§ 94 Abs 3 und 4 und 95; die Folgen für Besuche stehen in diesem Modul, ihre sinngemäße Anwendung auf Telefonate ist nicht eigens gerechnet.
* @nicht-modelliert p96a/t1/satz4: Die Kostentragung folgt § 92 sinngemäß (Modul zu § 92); nicht wiederholt.
* Die Sollvorschrift, die Überwachung des Gesprächsinhalts auf Stichproben zu beschränken (§ 95 Satz 2), ist nicht als Ergebnis gerechnet.
* Ob der Verkehr nach § 86 Abs 2 zu untersagen ist, rechnet das Briefverkehr-Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95 bis 96a StVG (Überwachung der Besuche, Telefonie: Inhalt, Abmahnung, Abbruch) | `stvgBesuchInhaltSchutz`, `stvgTelefonInhaltSchutz`, `stvgBesuchAbmahnungAbbruch`, `stvgBesuchAmtsstundenUndBesuchszeiten`, `stvgBesuchsueberwachungTelefonieStichtage`

namespace AustrianLawLean.StVG.BesuchsueberwachungTelefonie

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Briefverkehr (Gruppe)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)

/-- Ältester gelesener Stand des § 96a. -/
def standP96a : Datum := ⟨1994, 1, 1⟩

/-- Gehört das Gegenüber zu den Stellen der §§ 90b Abs 4 bis 6 (öffentliche Stelle, Rechtsbeistand, Betreuungsstelle)? -/
def istGeschuetzt : Gruppe → Bool
  | .sonstige => false
  | _ => true

/-! ## § 95: Besuche -/

/-- § 95 Satz 2 und § 96 Abs 2 Satz 1: Darf beim Besuch der Gesprächsinhalt mitverfolgt werden? Bei den geschützten Stellen nein; sonst ja, soweit dieses Gesetz nichts anderes bestimmt. ‚Besteht‘ heißt nur, dass sich die Überwachung auf den Inhalt erstrecken darf; sie ‚soll sich jedoch auf Stichproben beschränken‘. Diese Schranke rechnet die Funktion nicht.
@key p95/t1/satz2
@key p96/abs2/satz1 -/
def gespraechsinhaltUeberwachbar (gegenueber : Gruppe) (andereBestimmung : Wertung) : Folge :=
  if istGeschuetzt gegenueber then .ausgeschlossen else Folge.wenn (Wertung.nicht andereBestimmung)

/-- § 95 Satz 3: Ein fremdsprachenkundiger Bediensteter oder ein Dolmetscher ist beizuziehen, soweit erforderlich.
@key p95/t1/satz3 -/
def beiziehungErforderlich (erforderlich : Wertung) : Folge := Folge.wenn erforderlich

/-- § 95 Satz 4: Von der Beiziehung eines Dolmetschers ist abzusehen, wenn keine Gefährdung zu befürchten ist und deshalb die Kosten mit der sparsamen Verwaltung nicht in Einklang stünden.
Die Bedingung betrifft nur den Dolmetscher, nicht den sprachkundigen Bediensteten.
@key p95/t1/satz4 -/
def vonDolmetscherAbzusehen (gefaehrdungZuBefuerchten kostenUnwirtschaftlich : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.nicht gefaehrdungZuBefuerchten) kostenUnwirtschaftlich)

/-- § 95 Satz 5: Ist ein Verstoß gegen § 94 Abs 3 oder 4 leicht, ist abzumahnen. (Der Verstoß selbst: `verhaltenZulaessig` im Modul zu den §§ 93 und 94.)
@key p95/t1/satz5 -/
def abzumahnen (verstoss leichterFall : Wertung) : Folge := Folge.wenn (Wertung.und verstoss leichterFall)

/-- § 95 Satz 6: Bei Wiederholung oder ernstem Verstoß ist der Besuch abzubrechen, unabhängig von einer strafrechtlichen oder verwaltungsstrafrechtlichen Verfolgung.
@key p95/t1/satz6 -/
def besuchAbzubrechen (verstoss wiederholung ernst : Wertung) : Folge :=
  Folge.wenn (Wertung.und verstoss (Wertung.oder wiederholung ernst))

/-! ## § 96: Vertreter öffentlicher Stellen, Betreuungsstellen, Rechtsbeistände -/

/-- § 96 Abs 1: Besuche dieser Stellen sind auch außerhalb der Zeitabstände des § 93 Abs 1 während der Amtsstunden zu gestatten. Außerhalb der Amtsstunden und für andere Besucher sagt die Bestimmung nichts.
@key p96/abs1 -/
def besuchAusserhalbAbstaende (gegenueber : Gruppe) (waehrendAmtsstunden : Bool) : Folge :=
  if istGeschuetzt gegenueber && waehrendAmtsstunden then .besteht else .nichtGeregelt

/-- § 96 Abs 2 Satz 2: Mitgebrachte Schriftstücke dieser Besucher dürfen inhaltlich nur in den Fällen des § 90b Abs 3 Z 2 lit b und c überprüft werden (Gefahr für die Sicherheit der Anstalt oder Straftat bzw. deren Vorbereitung).
@key p96/abs2/satz2 -/
def schriftstueckePruefbar (gegenueber : Gruppe) (gefahrFuerSicherheit straftatOderVorbereitung : Wertung) : Folge :=
  if istGeschuetzt gegenueber then Folge.nurWenn (Wertung.oder gefahrFuerSicherheit straftatOderVorbereitung) else .nichtGeregelt

/-- § 96 Abs 1 und § 94 Abs 1 Satz 1: Findet der Besuch einer geschützten Stelle in den Amtsstunden statt, aber außerhalb der Besuchszeiten, hängt es an der Lesart (siehe Spannungen). Außerhalb der Amtsstunden ist aus § 96 Abs 1 nichts geregelt; § 94 Abs 1 gilt weiter.
@key p96/abs1 -/
def besuchGeschuetzterStelleZurZeit (gegenueber : Gruppe) (waehrendAmtsstunden waehrendBesuchszeit : Bool) : Folge :=
  if !istGeschuetzt gegenueber || !waehrendAmtsstunden then .nichtGeregelt
  else if waehrendBesuchszeit then .besteht else .offen

/-! ## § 96a: Sprach- und Videotelefonie -/

/-- § 96a Satz 1: Sind Telefonie zu ermöglichen? Seit 1. November 2026 Sprach- und Videotelefonie ohne weitere Bedingung; davor nur Telefongespräche aus berücksichtigungswürdigen Gründen (Videotelefonie: nichts geregelt).
Vor dem 1. Jänner 1994 keine Antwort. Ein Verbot nach § 86 Abs 2 bleibt unberührt.
@key p96a/t1/satz1 -/
def telefonieZuErmoeglichen (tag : Datum) (video : Bool) (beruecksichtigungswuerdigerGrund : Wertung) : Option Folge :=
  (fassungAb standP96a novelle2026 tag).map fun
    | .neu => .besteht
    | .alt => if video then .nichtGeregelt else Folge.wenn beruecksichtigungswuerdigerGrund

/-- § 96a Satz 2 erster Halbsatz: Der Inhalt der Gespräche mit den Stellen der §§ 90b Abs 4 bis 6 ist nicht zu überwachen. Für andere Gegenüber regelt der Halbsatz nichts.
@key p96a/t1/satz2 -/
def telefonInhaltUeberwachungVerboten (tag : Datum) (gegenueber : Gruppe) : Option Folge :=
  (fassungAb standP96a novelle2026 tag).map fun _ => if istGeschuetzt gegenueber then .besteht else .nichtGeregelt

/-- § 96a Satz 2 zweiter Halbsatz: Bei anderen Gegenübern kann auf die Überwachung verzichtet werden, soweit keine Bedenken bestehen.
@key p96a/t1/satz2 -/
def telefonVerzichtAufUeberwachung (tag : Datum) (gegenueber : Gruppe) (bedenken : Wertung) : Option Folge :=
  (fassungAb standP96a novelle2026 tag).map fun _ => if istGeschuetzt gegenueber then .nichtGeregelt else Folge.wenn (Wertung.nicht bedenken)

/-! ## Sätze -/

/-- § 95 Satz 2, § 96 Abs 2: Beim Besuch des Rechtsbeistands, der öffentlichen Stelle und der Betreuungsstelle ist der Gesprächsinhalt nicht zu überwachen; bei anderen Besuchern darf er es sein. -/
theorem stvgBesuchInhaltSchutz :
    gespraechsinhaltUeberwachbar .rechtsbeistand .nein = .ausgeschlossen ∧ gespraechsinhaltUeberwachbar .oeffentlicheStelle .nein = .ausgeschlossen
      ∧ gespraechsinhaltUeberwachbar .betreuungsstelle .nein = .ausgeschlossen ∧ gespraechsinhaltUeberwachbar .sonstige .nein = .besteht
      ∧ gespraechsinhaltUeberwachbar .sonstige .ja = .ausgeschlossen
      ∧ schriftstueckePruefbar .rechtsbeistand .nein .nein = .ausgeschlossen ∧ schriftstueckePruefbar .rechtsbeistand .ja .nein = .nichtAusgeschlossen
      ∧ schriftstueckePruefbar .sonstige .nein .nein = .nichtGeregelt := by
  decide

/-- § 96a Satz 2: Auch am Telefon ist der Gesprächsinhalt mit diesen Stellen geschützt; der Verzicht auf die Überwachung steht bei anderen nur ohne Bedenken offen. -/
theorem stvgTelefonInhaltSchutz :
    telefonInhaltUeberwachungVerboten ⟨2026, 12, 23⟩ .rechtsbeistand = some .besteht
      ∧ telefonInhaltUeberwachungVerboten ⟨1994, 1, 1⟩ .betreuungsstelle = some .besteht
      ∧ telefonInhaltUeberwachungVerboten ⟨1993, 12, 31⟩ .rechtsbeistand = none
      ∧ telefonInhaltUeberwachungVerboten ⟨2026, 12, 23⟩ .sonstige = some .nichtGeregelt
      ∧ telefonVerzichtAufUeberwachung ⟨2026, 12, 23⟩ .sonstige .nein = some .besteht
      ∧ telefonVerzichtAufUeberwachung ⟨2026, 12, 23⟩ .sonstige .ja = some .ausgeschlossen := by
  decide

/-- § 96a Satz 1: Am 31. Oktober 2026 braucht es berücksichtigungswürdige Gründe, ab 1. November 2026 nicht; die Videotelefonie ist vorher nicht geregelt. -/
theorem stvgTelefonieGrenzen :
    telefonieZuErmoeglichen ⟨2026, 10, 31⟩ false .nein = some .ausgeschlossen ∧ telefonieZuErmoeglichen ⟨2026, 11, 1⟩ false .nein = some .besteht
      ∧ telefonieZuErmoeglichen ⟨2026, 10, 31⟩ false .ja = some .besteht ∧ telefonieZuErmoeglichen ⟨2026, 10, 31⟩ true .ja = some .nichtGeregelt
      ∧ telefonieZuErmoeglichen ⟨2026, 11, 1⟩ true .nein = some .besteht ∧ telefonieZuErmoeglichen ⟨1993, 12, 31⟩ false .ja = none := by
  decide

/-- § 96 Abs 1, § 94 Abs 1: In den Amtsstunden und in der Besuchszeit: ja; in den Amtsstunden außerhalb der Besuchszeit offen. Außerhalb der Amtsstunden regelt § 96 Abs 1 nichts: Der Besuch am Abend während der Besuchszeit richtet sich nach § 94 Abs 1, außerhalb beider greift dessen Schranke. -/
theorem stvgBesuchAmtsstundenUndBesuchszeiten :
    besuchGeschuetzterStelleZurZeit .rechtsbeistand true true = .besteht ∧ besuchGeschuetzterStelleZurZeit .rechtsbeistand true false = .offen
      ∧ besuchGeschuetzterStelleZurZeit .rechtsbeistand false true = .nichtGeregelt
      ∧ besuchGeschuetzterStelleZurZeit .betreuungsstelle false false = .nichtGeregelt
      ∧ PaketeUndBesuche.besuchAusserhalbDerZeiten false false = .ausgeschlossen
      ∧ besuchGeschuetzterStelleZurZeit .sonstige true true = .nichtGeregelt := by
  decide

/-- § 95 Sätze 3 bis 6: Beiziehung, Absehen vom Dolmetscher, Abmahnung und Abbruch. -/
theorem stvgBesuchAbmahnungAbbruch :
    beiziehungErforderlich .ja = .besteht ∧ beiziehungErforderlich .nein = .ausgeschlossen
      ∧ vonDolmetscherAbzusehen .nein .ja = .besteht ∧ vonDolmetscherAbzusehen .ja .ja = .ausgeschlossen
      ∧ vonDolmetscherAbzusehen .nein .nein = .ausgeschlossen
      ∧ abzumahnen .ja .ja = .besteht ∧ abzumahnen .nein .ja = .ausgeschlossen
      ∧ besuchAbzubrechen .ja .ja .nein = .besteht ∧ besuchAbzubrechen .ja .nein .ja = .besteht
      ∧ besuchAbzubrechen .ja .nein .nein = .ausgeschlossen
      ∧ besuchAusserhalbAbstaende .rechtsbeistand true = .besteht ∧ besuchAusserhalbAbstaende .rechtsbeistand false = .nichtGeregelt
      ∧ besuchAusserhalbAbstaende .sonstige true = .nichtGeregelt := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgBesuchsueberwachungTelefonieStichtage :
    (telefonieZuErmoeglichen ⟨1993, 12, 31⟩ true .ja).isNone = true ∧ (telefonieZuErmoeglichen ⟨1994, 1, 1⟩ true .ja).isSome = true
      ∧ (telefonInhaltUeberwachungVerboten ⟨1993, 12, 31⟩ .oeffentlicheStelle).isNone = true ∧ (telefonInhaltUeberwachungVerboten ⟨1994, 1, 1⟩ .oeffentlicheStelle).isSome = true
      ∧ (telefonVerzichtAufUeberwachung ⟨1993, 12, 31⟩ .oeffentlicheStelle .ja).isNone = true ∧ (telefonVerzichtAufUeberwachung ⟨1994, 1, 1⟩ .oeffentlicheStelle .ja).isSome = true := by
  decide +kernel

end AustrianLawLean.StVG.BesuchsueberwachungTelefonie
