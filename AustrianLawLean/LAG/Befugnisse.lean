import AustrianLawLean.ArbVG.AllgemeineBefugnisse89
import AustrianLawLean.ArbVG.Informationsrechte91
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Allgemeine Befugnisse des Betriebsrates (§§ 334 bis 340 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 334 (`NOR40232953`), § 335 (`NOR40232954`), § 336 (`NOR40232955`), § 337 (`NOR40232956`), § 338 (`NOR40245767`), § 339 (`NOR40232958`), § 340 (`NOR40232959`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1); § 338 Abs 3 in der heutigen Fassung seit 1. Juli 2022 (§ 430 Abs 5, BGBl. I Nr. 115/2022). Für frühere Tage ist die Unwirksamkeit der Bestellung `offen`: Die Vorfassung ist nicht gelesen.

Zitate:
* **§ 338 Abs 3 Satz 3:** „Eine ohne Beratung mit dem Betriebsrat vorgenommene Bestellung von Sicherheitsfachkräften und Arbeitsmedizinerinnen bzw. Arbeitsmedizinern ist rechtsunwirksam.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 334 bis 340. VwGH und VfGH nicht abgefragt.

## Annahmen

* Vertauschte Argumente in Oder-Verknüpfungen der übernommenen ArbVG-Funktionen ändern kein Ergebnis (Mutationsprüfung).

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 334 Z 1, 2 und 4 mit § 89, § 335 mit § 90, § 336 Abs 1 und 2 mit § 91 Abs 1 und 2, § 337 mit § 92, § 338 Abs 1, 2 und 4 mit § 92a Abs 1, 2 und 4, § 339 mit § 92b, § 340 mit § 93.
Abweichend: § 334 Z 3 nennt die betriebliche Altersversorgung nicht (§ 89 Z 3 ArbVG nennt sie); § 336 hat keine Pflicht zum Pensionskassenbericht (§ 91 Abs 3 ArbVG);
§ 338 Abs 3 kennt die Ausnahme für den Arbeitsschutzausschuss nicht (§ 92a Abs 3 ArbVG) und lässt die Land- und Forstwirtschaftsinspektion statt des Arbeitsinspektorats beiziehen; § 92a Abs 5 ArbVG hat im LAG keine Entsprechung.

## Nicht modelliert

* `@nicht-modelliert 20011524/p334/t1/satz1: allgemeines Überwachungsrecht, gerechnet über die Gegenstände der Z 2`
* `@nicht-modelliert 20011524/p334/t1/satz2: Einleitung des Katalogs`
* `@nicht-modelliert 20011524/p334/z2/satz2: Auflage und Aushang, Verweis auf §§ 123 und 130 Abs 1, gerechnet in `LAG.Betriebsvereinbarung``
* `@nicht-modelliert 20011524/p334/z2/satz3: Auflage nach anderen Gesetzen`
* `@nicht-modelliert 20011524/p334/z3/satz2: Besichtigungsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p335/abs1/satz2: Einleitung des Katalogs`
* `@nicht-modelliert 20011524/p335/abs1/z1: Antragsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p335/abs1/z2: Vorschlagsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p335/abs1/z3: Antragsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs1/z1: Gegenstand der Anhörung bei neuen Technologien, im Satz 1 enthalten`
* `@nicht-modelliert 20011524/p338/abs1/z2: Beteiligung bei der Schutzausrüstung, ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs1/z3: Beteiligung bei der Gefahrenbeurteilung, ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs2/satz1: Einleitung des Katalogs`
* `@nicht-modelliert 20011524/p338/abs2/z1: Zugangspflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs2/z2: Unterlagenpflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs2/z3: Unterlagenpflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs2/z4: Unterlagenpflicht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs2/z5: Informationspflicht bei Grenzwertüberschreitung`
* `@nicht-modelliert 20011524/p338/abs2/z6: Informations- und Anhörungspflicht`
* `@nicht-modelliert 20011524/p338/abs2/z7: Anhörungspflicht`
* `@nicht-modelliert 20011524/p338/abs2/z8: Anhörungspflicht zu Betriebsfremden`
* `@nicht-modelliert 20011524/p338/abs3/satz2: Beiziehungsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p338/abs4/satz2: Verweis auf § 313, gerechnet in `LAG.Betriebsratsfuehrung``
* `@nicht-modelliert 20011524/p339/abs1/satz2: Beispiele der Maßnahmen`
* `@nicht-modelliert 20011524/p339/abs3: Ermächtigung zur Betriebsvereinbarung, als Gegenstand in `LAG.SozialeMitwirkung``

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 334 bis 340 LAG (Überwachung, Intervention, Information, Beratung, Arbeitsschutz) | `lag_befugnisse_ueberwachung`, `lag_befugnisse_beratung`

namespace AustrianLawLean.LAG.Befugnisse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.AllgemeineBefugnisse89 (Unterlage Ereignis Verstaendigung Funktion)

/-- § 334 Z 1 und 4: Darf der Betriebsrat einsehen? Bezüge und gesetzlich vorgesehene Aufzeichnungen immer, Personalakten nur mit Einverständnis.
    @key 20011524/p334/z1/satz1
    @key 20011524/p334/z1/satz2
    @key 20011524/p334/z4 -/
def lag_einsichtRecht (u : Unterlage) : Bool := ArbVG.AllgemeineBefugnisse89.einsichtRecht u

/-- § 334 Z 2 Satz 1: Ist die Einhaltung zu überwachen? Kollektivverträge, Betriebsvereinbarungen und sonstige arbeitsrechtliche Vereinbarungen.
    @key 20011524/p334/z2/satz1 -/
def lag_ueberwachungsGegenstandVertrag (kv betriebsvereinbarung sonstigeVereinbarung : Bool) : Bool := kv || betriebsvereinbarung || sonstigeVereinbarung

/-- § 334 Z 3 Satz 1: Arbeitnehmerschutz, Sozialversicherung und Berufsausbildung. Die betriebliche Altersversorgung nennt die Ziffer nicht: `offen`.
    @key 20011524/p334/z3/satz1 -/
def lag_ueberwachtNachZ3 (arbeitnehmerschutz sozialversicherung berufsausbildung betrieblicheAltersversorgung : Bool) : Wertung :=
  if arbeitnehmerschutz || sozialversicherung || berufsausbildung then .ja
  else if betrieblicheAltersversorgung then .offen else .nein

/-- § 334 Z 3 Satz 3 bis 5: Unverzügliche Verständigung und Beiziehung bei Arbeitsunfall und behördlicher Besichtigung.
    @key 20011524/p334/z3/satz3
    @key 20011524/p334/z3/satz4
    @key 20011524/p334/z3/satz5 -/
def lag_pflichtenBei (e : Ereignis) : Verstaendigung := ArbVG.AllgemeineBefugnisse89.pflichtenBei e

/-- § 335 Abs 1 Satz 1 und Abs 2: Muss die Betriebsinhaberin den Betriebsrat anhören? Auf Verlangen, wenn Arbeitnehmerinteressen berührt sind.
    @key 20011524/p335/abs1/satz1
    @key 20011524/p335/abs2 -/
def lag_anhoerungPflicht (beruehrtArbeitnehmerinteressen : Wertung) (verlangt : Bool) : Wertung :=
  ArbVG.AllgemeineBefugnisse89.anhoerungPflicht beruehrtArbeitnehmerinteressen verlangt

/-- § 336 Abs 1: Ist Auskunft zu geben? Wirtschaftliche, soziale, gesundheitliche oder kulturelle Interessen.
    @key 20011524/p336/abs1 -/
def lag_auskunftGeschuldet (wirtschaftlich sozial gesundheitlich kulturell : Wertung) : Wertung :=
  ArbVG.Informationsrechte91.auskunftGeschuldet wirtschaftlich sozial gesundheitlich kulturell

/-- § 336 Abs 2 Satz 1 und 2: Welche Datenpflichten sind noch offen?
    @key 20011524/p336/abs2/satz1
    @key 20011524/p336/abs2/satz2 -/
def lag_offeneDatenPflichten (mitgeteilt verlangtUeberpruefung ermoeglicht : Bool) : List ArbVG.Informationsrechte91.DatenPflicht :=
  ArbVG.Informationsrechte91.offeneDatenPflichten mitgeteilt verlangtUeberpruefung ermoeglicht

/-- § 336 Abs 2 Satz 3: Einsicht in die Daten einer einzelnen Person nur mit Zustimmung, außer es gibt ein unbeschränktes Einsichtsrecht.
    @key 20011524/p336/abs2/satz3 -/
def lag_einsichtEinzeldaten (unbeschraenktesEinsichtsrecht : Wertung) (zugestimmt : Bool) : Wertung :=
  ArbVG.Informationsrechte91.einsichtEinzeldaten unbeschraenktesEinsichtsrecht zugestimmt

/-- § 337 Abs 1 Satz 1: Bis wann ist die nächste Beratung abzuhalten? Vierteljährlich, auf Verlangen monatlich, gerechnet ab der letzten Beratung (Lesart); ein
    Wochenende oder Feiertag als letzter Tag verschiebt auf den nächsten Werktag, am Karfreitag ist das offen.
    @key 20011524/p337/abs1/satz1 -/
def lag_beratungRechtzeitig (monatlichVerlangt : Bool) (letzte naechste : Datum) : Wertung :=
  Betriebsuebergang.abBis letzte (letzte.plusMonate (if monatlichVerlangt then 1 else 3)) naechste

/-- § 337 Abs 1 Satz 2: Unterlagen auf Verlangen, soweit zur Beratung erforderlich.
    @key 20011524/p337/abs1/satz2 -/
def lag_beratungsunterlagen (verlangt : Bool) (zurBeratungErforderlich : Wertung) : Wertung :=
  ArbVG.Informationsrechte91.beratungsunterlagen verlangt zurBeratungErforderlich

/-- § 337 Abs 2: Darf ein Vertreter der Körperschaft ersucht werden? Bei Betriebsänderungen oder ähnlich wichtigen Angelegenheiten mit erheblicher Auswirkung.
    @key 20011524/p337/abs2/satz1
    @key 20011524/p337/abs2/satz2 -/
def lag_vertreterErsuchen (betriebsaenderung aehnlichWichtig erheblicheAuswirkung : Wertung) : Wertung :=
  ArbVG.Informationsrechte91.vertreterErsuchen betriebsaenderung aehnlichWichtig erheblicheAuswirkung

/-- § 338 Abs 1 Satz 1 und 2: Ist die Pflicht in Angelegenheiten der Sicherheit und Gesundheit erfüllt? Der Betriebsrat ist rechtzeitig anzuhören, und mit ihm ist zu beraten.
    @key 20011524/p338/abs1/satz1
    @key 20011524/p338/abs1/satz2 -/
def lag_arbeitsschutzAnhoeren (angehoert beraten : Bool) (rechtzeitig : Wertung) : Wertung := (Wertung.ofBool (angehoert && beraten)).und rechtzeitig

/-- § 338 Abs 3 Satz 1 und 3: Ist die Bestellung rechtsunwirksam? Nur Sicherheitsfachkraft und Arbeitsmedizin ohne Beratung mit dem Betriebsrat; vor dem 1. Juli 2022 `offen`.
    @key 20011524/p338/abs3/satz1
    @key 20011524/p338/abs3/satz3 -/
def lag_bestellungUnwirksam (f : Funktion) (bestellung beraten : Bool) (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2022, 7, 1⟩ then .offen
  else .ofBool (ArbVG.AllgemeineBefugnisse89.bestellungUnwirksam f bestellung beraten false)

/-- § 338 Abs 4 Satz 1 und 3: Wirkt die Übertragung an die Sicherheitsvertrauenspersonen? Nur Befugnisse nach Abs 1 Z 1 bis 3, mit der Verständigung.
    @key 20011524/p338/abs4/satz1
    @key 20011524/p338/abs4/satz3 -/
def lag_delegierungWirksam (ziffer absatz : Nat) (verstaendigtSvpUndInhaber : Bool) : Bool :=
  ArbVG.AllgemeineBefugnisse89.delegierungWirksam ziffer absatz verstaendigtSvpUndInhaber

/-- § 339 Abs 1 Satz 1 und Abs 2: Ist über die Maßnahme zu beraten? Im Rahmen der Beratung nach § 337 oder auf Vorschlag oder Antrag des Betriebsrates.
    @key 20011524/p339/abs1/satz1
    @key 20011524/p339/abs2/satz1
    @key 20011524/p339/abs2/satz2 -/
def lag_frauenfoerderungBeratung (imRahmenDerBeratung337 vorschlagOderAntrag : Bool) : Bool :=
  ArbVG.AllgemeineBefugnisse89.frauenfoerderungBeratungspflicht imRahmenDerBeratung337 vorschlagOderAntrag

/-- § 340: Wohlfahrtseinrichtungen zugunsten der Arbeitnehmerschaft und ihrer Familienangehörigen; zu früheren Beschäftigten sagt der Wortlaut nichts.
    @key 20011524/p340/t1 -/
def lag_wohlfahrtseinrichtungZulaessig (arbeitnehmerOderAngehoerige ehemaligeOderAngehoerige : Bool) : Wertung :=
  ArbVG.AllgemeineBefugnisse89.wohlfahrtseinrichtungZulaessig arbeitnehmerOderAngehoerige ehemaligeOderAngehoerige

/-! ## Sätze -/

/-- Einsicht in Personalakten nur mit Einverständnis; die Altersversorgung ist in der Land- und Forstwirtschaft nicht genannt. -/
theorem lag_befugnisse_ueberwachung :
    lag_einsichtRecht .bezuege = true ∧ lag_einsichtRecht (.personalakt false) = false ∧ lag_einsichtRecht (.personalakt true) = true ∧
    lag_ueberwachungsGegenstandVertrag false false false = false ∧ lag_ueberwachungsGegenstandVertrag false true false = true ∧
    lag_ueberwachtNachZ3 false false false true = .offen ∧ lag_ueberwachtNachZ3 false true false false = .ja ∧
    lag_ueberwachtNachZ3 true false false false = .ja ∧ lag_ueberwachtNachZ3 false false true false = .ja ∧
    lag_ueberwachtNachZ3 false false false false = .nein ∧
    (lag_pflichtenBei .arbeitsunfall).unverzueglich = .ja ∧ (lag_pflichtenBei .arbeitsunfall).beiziehen = .nein ∧
    lag_anhoerungPflicht .ja true = .ja ∧ lag_anhoerungPflicht .ja false = .nein ∧ lag_auskunftGeschuldet .nein .nein .ja .nein = .ja ∧
    lag_offeneDatenPflichten true true false = [.ueberpruefung] ∧ lag_einsichtEinzeldaten .nein false = .nein ∧
    lag_einsichtEinzeldaten .nein true = .ja := by decide

/-- Vierteljährlich, auf Verlangen monatlich; ohne Beratung ist die Bestellung unwirksam, nicht aber bei Erster Hilfe. -/
theorem lag_befugnisse_beratung :
    lag_beratungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ lag_beratungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    lag_beratungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ lag_beratungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    lag_beratungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ lag_beratungsunterlagen false .ja = .nein ∧
    lag_vertreterErsuchen .ja .nein .ja = .ja ∧ lag_arbeitsschutzAnhoeren true true .nein = .nein ∧
    lag_arbeitsschutzAnhoeren true true .ja = .ja ∧ lag_arbeitsschutzAnhoeren true false .ja = .nein ∧ lag_arbeitsschutzAnhoeren false true .ja = .nein ∧
    lag_bestellungUnwirksam .sicherheitsfachkraft true false ⟨2022, 7, 1⟩ = .ja ∧
    lag_bestellungUnwirksam .sicherheitsfachkraft true false ⟨2022, 6, 30⟩ = .offen ∧
    lag_bestellungUnwirksam .ersteHilfeBrandschutz true false ⟨2027, 1, 1⟩ = .nein ∧
    lag_bestellungUnwirksam .arbeitsmediziner true true ⟨2027, 1, 1⟩ = .nein ∧
    lag_delegierungWirksam 2 1 true = true ∧ lag_delegierungWirksam 2 1 false = false ∧ lag_delegierungWirksam 1 3 true = false ∧
    lag_frauenfoerderungBeratung false false = false ∧ lag_frauenfoerderungBeratung false true = true ∧
    lag_wohlfahrtseinrichtungZulaessig true false = .ja ∧ lag_wohlfahrtseinrichtungZulaessig false true = .offen ∧
    lag_wohlfahrtseinrichtungZulaessig false false = .nein := by decide +kernel

end AustrianLawLean.LAG.Befugnisse
