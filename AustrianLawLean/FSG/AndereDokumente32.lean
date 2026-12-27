import AustrianLawLean.FSG.Geltung1
import AustrianLawLean.Grundlagen.Fristende

/-!
# Feuerwehrführerschein, Rettungsfahrzeuge und internationaler Führerschein (§§ 32a, 32b, 33 FSG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 32a (`NOR40277352`), § 32b (`NOR40277353`), § 33 (`NOR40277415`) FSG, Gesetzesnummer `10012723`. Gerechnet wird §§ 32a und 32b ab dem 1. Oktober 2015 (§ 43 Abs 23 FSG), § 33 Abs 1 bis 31. August 2026 nach der alten Fassung
(gelesen für den 31. August 2026; der Satz zur Gültigkeit war am 1. Oktober 2015 wortgleich), ab dem 1. September 2026 nach der neuen (§ 43 Abs 36), § 33 Abs 2 und 3 ab dem 1. Oktober 2015. Wer mit dem Feuerwehrführerschein oder einer Bestätigung fahren darf, steht in `FSG/Geltung1`.

§ 32a Abs 2 FSG: „Mindestalter: 18 Jahre;“

§ 32a Abs 4 FSG: „Der Feuerwehrführerschein wird ungültig“ … „für die Dauer der Entziehung der Lenkberechtigung oder“ … „wenn die Lenkberechtigung erloschen ist.“

§ 32a Abs 6 FSG: „Nimmt der Inhaber eines Feuerwehrführerscheines ein Feuerwehrfahrzeug der Klassen C oder C1 oder der Klassen D oder D1 in Betrieb und lenkt es, gilt § 20 Abs. 4 nicht.“

§ 32b Abs 2 FSG: „Die Bestätigung gemäß § 1 Abs. 3 Z 3 ist nur in Verbindung mit einer aufrechten Lenkberechtigung für die Klasse B gültig.“

§ 33 Abs 1 FSG (Satz 3): „Der internationale Führerschein gemäß dem Pariser Übereinkommen und dem Genfer Abkommen ist ein Jahr, jener gemäß dem Wiener Übereinkommen drei Jahre ab dem Tag der Ausstellung gültig.“

§ 33 Abs 2 FSG (Auszug): „stellt jedoch der ermächtigte Verein die Dokumente nicht binnen einer Woche nach Einlangen des Antrages aus, so kann der Antrag auch bei der im Abs. 1 angeführten Behörde eingebracht werden.“

§ 33 Abs 3 FSG: „Dieser berechtigt zum Lenken eines Kraftfahrzeuges in Österreich in Verbindung mit der Bestätigung der Anzeige gemäß § 14 Abs. 3 auf die Dauer von sechs Wochen.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: OGH zu den Normen „FSG §32a“, „§32b“ und „§33“ (je 0 Treffer), VwGH Suchwort ‚Feuerwehrführerschein‘ (0 Treffer in den Rechtssätzen), LVwG ‚internationaler Führerschein‘ (26 Treffer, nur Titel; nicht ausgewertet).

## Befunde

**Befund:** Ein internationaler Führerschein nach dem Wiener Übereinkommen gilt seit 1. September 2026 drei Jahre statt eines Jahres; wer seinen davor bekommen hat, hatte nur ein Jahr, und ob er seither wieder gilt, ist offen (`fsg_int_gueltigkeit`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 33 Abs 3 Satz 2 sagt nicht, ab wann die sechs Wochen laufen. Das Modell sagt `ja` nur, solange beide Zählungen (ab Anzeige, ab Ausstellung) noch laufen, `nein`, wenn beide abgelaufen sind oder die Anzeige noch nicht erstattet ist, sonst `offen`.
* Für Tage vor dem 1. September 2026 gilt die alte Fassung: Jeder internationale Führerschein erlosch ein Jahr nach der Ausstellung. Ab dem 1. September 2026 gibt das Gesetz für vorher ausgestellte Wiener Führerscheine keine Übergangsregel; nach dem ersten Jahr bleibt es `offen`.
* Am letzten Tag (Jahrestag) ist die Gültigkeit nach ‚ein Jahr ab dem Tag der Ausstellung‘ `offen`.

## Annahmen

* Funktionen ohne Datum gelten für den heutigen Text (27. Dezember 2026); frühere Fassungen prüfen sie nicht.
* Die Woche des Abs 2 läuft nach Kalendertagen ab dem Einlangen; fällt ihr Ende auf einen freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen`.

## Nicht modelliert

* @nicht-modelliert 10012723/p32a/abs1/satz1: Zuständigkeit des Landesfeuerwehrkommandanten.
* @nicht-modelliert 10012723/p32a/abs3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p32b/abs1: Ausbildungsschwerpunkt ohne Rechtsfolge.
* @nicht-modelliert 10012723/p32b/abs3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p33/abs1/satz2: Aufzeichnungspflicht der Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32a, 32b, 33 FSG (Feuerwehrführerschein, Rettungsbestätigung, internationaler Führerschein) | `fsg_feuerwehr_voraussetzungen`, `fsg_int_gueltigkeit`, `fsg_tourist_sechs_wochen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.AndereDokumente32

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 43 Abs 23 FSG: 1. Oktober 2015. -/
def stand2015 : Datum := ⟨2015, 10, 1⟩
/-- § 43 Abs 36 FSG: § 33 Abs 1. -/
def stand2026 : Datum := ⟨2026, 9, 1⟩

/-! ## § 32a: Feuerwehrführerschein -/

structure Bewerber where
  dienstpass : Bool
  mitgliedFreiwilligeFeuerwehr : Bool
  alterJahre : Nat
  /-- Ausbildung und Nachweis der praktischen Kenntnisse. -/
  ausbildung : Bool
  gesund : Wertung

/-- § 32a Abs 2: Voraussetzungen für die Ausstellung.
    * @key 10012723/p32a/abs2 -/
def feuerwehrAusstellbar (tag : Datum) (b : Bewerber) : Wertung :=
  if tag.lt stand2015 then .offen
  else if b.dienstpass && b.mitgliedFreiwilligeFeuerwehr && decide (18 ≤ b.alterJahre) && b.ausbildung then b.gesund else .nein

private def bewerber : Bewerber := ⟨true, true, 18, true, .ja⟩

theorem fsg_feuerwehr_voraussetzungen :
    feuerwehrAusstellbar ⟨2026, 1, 1⟩ bewerber = .ja ∧ feuerwehrAusstellbar ⟨2026, 1, 1⟩ { bewerber with alterJahre := 17 } = .nein ∧
    feuerwehrAusstellbar ⟨2026, 1, 1⟩ { bewerber with dienstpass := false } = .nein ∧ feuerwehrAusstellbar ⟨2026, 1, 1⟩ { bewerber with mitgliedFreiwilligeFeuerwehr := false } = .nein ∧
    feuerwehrAusstellbar ⟨2026, 1, 1⟩ { bewerber with ausbildung := false } = .nein ∧ feuerwehrAusstellbar ⟨2026, 1, 1⟩ { bewerber with gesund := .offen } = .offen ∧
    feuerwehrAusstellbar ⟨2015, 9, 30⟩ bewerber = .offen := by
  decide

/-- § 32a Abs 4: Ungültig für die Dauer der Entziehung und wenn die Lenkberechtigung erloschen ist; sonst sagt Abs 4 nichts.
    * @key 10012723/p32a/abs4 -/
def feuerwehrUngueltig (entzogen erloschen : Bool) : Bool := entzogen || erloschen

/-- § 32a Abs 1 Satz 2: Er gilt nur in Verbindung mit der Lenkberechtigung nach § 1 Abs 3 (die Fälle rechnet `FSG/Geltung1`).
    * @key 10012723/p32a/abs1/satz2 -/
def feuerwehrFahren (tag : Datum) (klasseB feuerwehrfuehrerschein feuerwehrfahrzeug entzogen erloschen : Bool) : Wertung :=
  AustrianLawLean.FSG.Geltung1.mitFeuerwehrfuehrerschein tag klasseB (feuerwehrfuehrerschein && !feuerwehrUngueltig entzogen erloschen) feuerwehrfahrzeug

theorem fsg_feuerwehr_ungueltig :
    feuerwehrUngueltig true false = true ∧ feuerwehrUngueltig false true = true ∧ feuerwehrUngueltig false false = false ∧
    feuerwehrFahren ⟨2026, 9, 1⟩ true true true false false = .ja ∧ feuerwehrFahren ⟨2026, 9, 1⟩ true true true true false = .nein ∧
    feuerwehrFahren ⟨2026, 9, 1⟩ false true true false false = .nein := by
  decide

/-- § 32a Abs 5: Duplikat auf Antrag nach Abhandenkommen.
    * @key 10012723/p32a/abs5 -/
def duplikat (abhandengekommen antrag : Bool) : Bool := abhandengekommen && antrag

/-- § 32a Abs 6: § 20 Abs 4 (0,1 Promille für C und D) gilt nicht, wenn der Inhaber ein Feuerwehrfahrzeug dieser Klassen lenkt. `true` = die Regel des § 20 Abs 4 ist ausgeschlossen; welche Grenze dann gilt, sagt der Absatz nicht.
    * @key 10012723/p32a/abs6 -/
def probeGrenzeEntfaellt (inhaberFeuerwehrfuehrerschein feuerwehrfahrzeug klasseCoderD : Bool) : Bool :=
  inhaberFeuerwehrfuehrerschein && feuerwehrfahrzeug && klasseCoderD

theorem fsg_probe_grenze :
    duplikat true true = true ∧ duplikat true false = false ∧ duplikat false true = false ∧ probeGrenzeEntfaellt true true true = true ∧
    probeGrenzeEntfaellt false true true = false ∧ probeGrenzeEntfaellt true false true = false ∧ probeGrenzeEntfaellt true true false = false := by
  decide

/-! ## § 32b: Bestätigung für Rettungs- und Feuerwehrfahrzeuge -/

inductive Einrichtung where
  | feuerwehr
  | rettung
  deriving DecidableEq, Repr

/-- § 32b Abs 2: Die Bestätigung nach § 1 Abs 3 Z 3 gilt nur mit aufrechter Klasse B und nicht für Fahrzeuge der jeweils anderen Einrichtung. `false` heißt: nach diesem Absatz nicht gültig.
    * @key 10012723/p32b/abs2/satz1
    * @key 10012723/p32b/abs2/satz2 -/
def bestaetigungGilt (aufrechteKlasseB : Bool) (ausgestelltVon fahrzeugVon : Einrichtung) : Bool :=
  aufrechteKlasseB && decide (ausgestelltVon = fahrzeugVon)

theorem fsg_bestaetigung_rettung :
    bestaetigungGilt true .rettung .rettung = true ∧ bestaetigungGilt true .rettung .feuerwehr = false ∧ bestaetigungGilt true .feuerwehr .rettung = false ∧
    bestaetigungGilt false .rettung .rettung = false := by
  decide

/-! ## § 33: Internationaler Führerschein -/

/-- § 33 Abs 1 Satz 1: Auf Antrag, für den Besitzer eines nationalen Führerscheins.
    * @key 10012723/p33/abs1/satz1 -/
def internationalAusstellbar (antrag nationalerFuehrerschein : Bool) : Bool := antrag && nationalerFuehrerschein

inductive Uebereinkommen where
  | paris
  | genf
  | wien
  deriving DecidableEq, Repr

def gueltigJahre : Uebereinkommen → Nat
  | .paris | .genf => 1
  | .wien => 3

/-- § 33 Abs 1 Satz 3: Gültig am Tag `tag`? Vor dem 1. September 2026 nach der alten Fassung (ein Jahr); ab dann nach der neuen, für vorher ausgestellte Wiener Führerscheine nach dem ersten Jahr `offen`. Der Jahrestag ist `offen`, vor dem 1. Oktober 2015 ist nicht gerechnet.
    * @key 10012723/p33/abs1/satz3 -/
def internationalGueltig (u : Uebereinkommen) (ausgestellt tag : Datum) : Wertung :=
  if tag.lt stand2015 then .offen
  else if tag.lt ausgestellt then .nein
  else if tag.lt (ausgestellt.plusJahre 1) then .ja
  else
    let jahre := if tag.lt stand2026 then 1 else gueltigJahre u
    if (ausgestellt.plusJahre jahre).lt tag then .nein
    else if tag = ausgestellt.plusJahre jahre then .offen
    else if ausgestellt.lt stand2026 then .offen
    else .ja

theorem fsg_int_gueltigkeit :
    internationalGueltig .genf ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ = .ja ∧ internationalGueltig .genf ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = .offen ∧ internationalGueltig .genf ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    internationalGueltig .paris ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧ internationalGueltig .wien ⟨2026, 9, 1⟩ ⟨2027, 9, 2⟩ = .ja ∧ internationalGueltig .wien ⟨2026, 9, 1⟩ ⟨2029, 9, 1⟩ = .offen ∧
    internationalGueltig .wien ⟨2026, 9, 1⟩ ⟨2029, 9, 2⟩ = .nein ∧ internationalGueltig .wien ⟨2026, 8, 31⟩ ⟨2027, 9, 1⟩ = .offen ∧ internationalGueltig .wien ⟨2026, 8, 31⟩ ⟨2027, 8, 30⟩ = .ja ∧
    internationalGueltig .wien ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ = .nein ∧ internationalGueltig .wien ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ = .nein ∧
    internationalGueltig .wien ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ internationalGueltig .wien ⟨2025, 8, 30⟩ ⟨2026, 8, 31⟩ = .nein ∧
    internationalGueltig .wien ⟨2025, 8, 30⟩ ⟨2026, 9, 1⟩ = .offen ∧ internationalGueltig .genf ⟨2024, 1, 1⟩ ⟨2026, 10, 1⟩ = .nein ∧
    internationalGueltig .wien ⟨2015, 1, 1⟩ ⟨2015, 9, 30⟩ = .offen ∧ internationalGueltig .wien ⟨2015, 1, 1⟩ ⟨2015, 10, 1⟩ = .ja ∧ internationalAusstellbar true false = false ∧ internationalAusstellbar false true = false ∧ internationalAusstellbar true true = true := by
  decide +kernel

/-- § 33 Abs 2: Dürfen Anträge (auch) bei der Behörde eingebracht werden? Sind Vereine ermächtigt, nur bei ihnen, außer der Verein stellt nicht binnen einer Woche nach dem Einlangen aus. `k` ist der Fristkalender.
    * @key 10012723/p33/abs2 -/
def antragBeiBehoerde (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (vereinErmaechtigt ausgestellt : Bool) (einlangen heute : Datum) : Wertung :=
  if heute.lt stand2015 then .offen
  else if !vereinErmaechtigt then .ja
  else if ausgestellt then .nein
  else
    let ende := AustrianLawLean.Grundlagen.Fristende.Regel.ende .art5 k (einlangen.plusTage 7).toTag
    if heute.toTag ≤ ende.frueh then .nein else if ende.spaet < heute.toTag then .ja else .offen

theorem fsg_verein_woche :
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 false false ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ = .ja ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 10, 1⟩ ⟨2026, 10, 8⟩ = .nein ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 10, 1⟩ ⟨2026, 10, 9⟩ = .ja ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true true ⟨2026, 10, 1⟩ ⟨2026, 10, 30⟩ = .nein ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 10, 3⟩ ⟨2026, 10, 12⟩ = .nein := by
  decide +kernel

/-- § 33 Abs 3 Satz 1: internationaler Führerschein für Personen ohne Wohnsitz, die keinen nationalen vorweisen können und den Grund glaubhaft machen, auf Antrag, wenn keine Bedenken bestehen.
    * @key 10012723/p33/abs3/satz1 -/
def touristAusstellbar (wohnsitzInOesterreich nationalerVorweisbar grundGlaubhaft antrag : Bool) (keineBedenken : Wertung) : Wertung :=
  if !wohnsitzInOesterreich && !nationalerVorweisbar && grundGlaubhaft && antrag then keineBedenken else .nein

/-- § 33 Abs 3 Satz 2: Berechtigt in Österreich zum Lenken nur mit der Anzeigebestätigung, sechs Wochen. Ab wann, sagt der Text nicht: `ja`, solange sowohl die Zählung ab Anzeige als auch die ab Ausstellung läuft, `nein`, wenn beide abgelaufen sind oder die Anzeige noch nicht erstattet ist, sonst `offen`.
    * @key 10012723/p33/abs3/satz2 -/
def touristDarfFahren (mitBestaetigung : Bool) (anzeige ausgestellt tag : Datum) : Wertung :=
  if !mitBestaetigung || tag.lt ausgestellt || tag.lt anzeige then .nein
  else
    let fruehe := if anzeige.lt ausgestellt then anzeige else ausgestellt
    let spaete := if anzeige.lt ausgestellt then ausgestellt else anzeige
    if tag.le (fruehe.plusTage 42) then .ja
    else if (spaete.plusTage 42).lt tag then .nein
    else .offen

theorem fsg_tourist_sechs_wochen :
    touristDarfFahren true ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 12⟩ = .ja ∧ touristDarfFahren true ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 13⟩ = .offen ∧
    touristDarfFahren true ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 16⟩ = .offen ∧ touristDarfFahren true ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 17⟩ = .nein ∧
    touristDarfFahren true ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 12⟩ = .ja ∧ touristDarfFahren true ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 11, 13⟩ = .offen ∧
    touristDarfFahren true ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 12, 13⟩ = .offen ∧ touristDarfFahren true ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 12, 14⟩ = .nein ∧
    touristDarfFahren true ⟨2026, 11, 1⟩ ⟨2026, 10, 1⟩ ⟨2026, 10, 31⟩ = .nein ∧
    touristDarfFahren false ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ = .nein ∧ touristDarfFahren true ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ ⟨2026, 10, 4⟩ = .nein ∧
    touristAusstellbar false false true true .ja = .ja ∧ touristAusstellbar true false true true .ja = .nein ∧ touristAusstellbar false true true true .ja = .nein ∧
    touristAusstellbar false false false true .ja = .nein ∧ touristAusstellbar false false true false .ja = .nein ∧ touristAusstellbar false false true true .offen = .offen := by
  decide +kernel

theorem fsg_dokumente_stichtag :
    feuerwehrAusstellbar ⟨2015, 10, 1⟩ ⟨true, true, 18, true, .ja⟩ = .ja ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 false false ⟨2015, 9, 1⟩ ⟨2015, 9, 30⟩ = .offen ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 false false ⟨2015, 9, 1⟩ ⟨2015, 10, 1⟩ = .ja := by
  decide +kernel

/-- Endet die Woche des Vereins am Karfreitag, ist bis zum nächsten Werktag nach Ostern offen, ob man schon zur Behörde darf. -/
theorem fsg_verein_woche_karfreitag :
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 3, 27⟩ ⟨2026, 4, 3⟩ = .nein ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 3, 27⟩ ⟨2026, 4, 4⟩ = .offen ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ = .offen ∧
    antragBeiBehoerde AustrianLawLean.Grundlagen.Fristende.kalender2026 true false ⟨2026, 3, 27⟩ ⟨2026, 4, 8⟩ = .ja := by
  decide +kernel

end AustrianLawLean.FSG.AndereDokumente32
