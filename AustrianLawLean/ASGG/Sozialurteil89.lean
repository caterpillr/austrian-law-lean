import AustrianLawLean.ASGG.Sozialverfahren75

/-!
# Sozialrechtssachen: Urteil, vorläufige Zahlung, Rückersatz, Rechtsmittel (§§ 89, 90 ASGG)

Muss man zu viel Erhaltenes zurückzahlen, kann das Gericht Raten erlauben oder den Rückersatz erlassen. Die Revision des
Versicherungsträgers hält die Zahlung nicht auf.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 89 (`NOR40243581`), § 90
(`NOR40124907`).

Übergang: § 89 Abs 4 und 5 und § 90 nach § 98 Abs 31 und 25 (RIS `NOR40279873`).

Zitate:
* **§ 89 Abs 4 ASGG** (`NOR40243581`): „so ist ihm unter einem der Rückersatz an den Beklagten aufzuerlegen.“
* **§ 89 Abs 4 ASGG** (`NOR40243581`): „bei Vorliegen berücksichtigungswürdiger Umstände“.
* **§ 90 Abs 1 Z 2 ASGG** (`NOR40124907`): „hemmt die Revision des Versicherungsträgers die Vollstreckbarkeit nicht“.
* **§ 98 Abs 31 ASGG** (`NOR40279873`): „§ 89 Abs. 4 und 5 sind auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 2022 eingebracht wird.“
* **§ 98 Abs 25 ASGG** (`NOR40279873`): § 90 in dieser Fassung gilt, wenn die Entscheidung erster Instanz nach dem 30. Juni 2011 datiert.
* **§ 31 Abs 4 KBGG** (`NOR40255891`): „auch nicht das Recht, die Rückersatzpflicht zum Teil oder zur Gänze entfallen zu lassen“, sondern
  „ausschließlich dem Krankenversicherungsträger“ vorbehalten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur`, „ASGG §89“, „ASGG §90“).

* **RS0134885** (`ECLI:AT:OGH0002:2024:RS0134885`; 10ObS82/23s; 2024-07-09): »Die Sozialgerichte haben § 89 Abs 4 ASGG idF der ZVN 2022 auch in Verfahren, in denen die Klage vor dem 1. Mai 2022 eingebracht wurde und das Urteil nach diesem Zeitpunkt liegt, anzuwenden.«
* **RS0107801** (`ECLI:AT:OGH0002:1997:RS0107801`; 2026-09-15): »Da der zahlenmäßige Anspruch für eine bestimmte Pflegegeldstufe durch das Gesetz als Fixbetrag bestimmt ist, liegen die Voraussetzungen für eine Entscheidung dem Grunde nach im Sinne des § 89 Abs 2 ASGG nicht vor, es ist der klagenden Partei vielmehr im Urteil der Betrag zuzusprechen, der der Pflegegeldstufe entspricht, in der die Einstufung erfolgt.«

## Spannungen

### Übergangsregel zum Rückersatz und Höchstgericht

**Art:** Höchstgericht

**Wortlaut:** § 98 Abs 31 ASGG: „§ 89 Abs. 4 und 5 sind auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 2022 eingebracht wird.“ (NOR40279873)

**Rechtsprechung:** OGH, RS0134885, 9. Juli 2024: »Die Sozialgerichte haben § 89 Abs 4 ASGG idF der ZVN 2022 auch in Verfahren, in denen die Klage vor dem 1. Mai 2022 eingebracht wurde und das Urteil nach diesem Zeitpunkt liegt, anzuwenden.«

**Modell:** `nachsichtMoeglich` folgt dem Höchstgericht für § 65 Abs 1 Z 2: Maßgeblich ist, dass das Urteil nach dem 30. April 2022 liegt.

## Befunde

* **Befund:** Das Gericht kann den Rückersatz bei berücksichtigungswürdigen Umständen erlassen oder in Raten aufteilen
  (`asgg_nachsicht`); dafür muss gegen den Bescheid geklagt werden. Beim Kinderbetreuungsgeld und beim Familienzeitbonus entscheidet
  darüber nur die Krankenversicherung.

## Annahmen

* Für Urteile vor dem 1. Mai 2022 galt eine andere Fassung (vor der ZVN 2022); sie ist `offen`.

## Nicht modelliert

* Die Wertung, ob berücksichtigungswürdige Umstände vorliegen, und die Höhe der Raten.
* @nicht-modelliert 10000813/p89/abs5/satz2: Leistungsfrist und Raten beim Kostenersatz nach Billigkeit: Ermessen ohne Bedingung.
* @nicht-modelliert 10000813/p90/abs1/satz1: Einleitungssatz.
* @nicht-modelliert 10000813/p90/abs2/satz1: Auslegung des § 496 Abs 3 ZPO.
* @nicht-modelliert 10000813/p90/abs2/satz3: Zurückverweisung an die erste Instanz: Ermessen des Berufungsgerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89, 90 ASGG, OGH RS0134885, RS0107801 | `asgg_nachsicht`, `asgg_revision_hemmt_nicht`

namespace AustrianLawLean.ASGG.Sozialurteil89

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ASGG.Sozialklage67 (Gegenstand)
open AustrianLawLean.ASGG.Sozialverfahren75 (inZiffern)

/-- § 89 Abs 1: Darf das Urteil auch später fällige Leistungen auferlegen? In Z 1 und 6 bis 8.
    * @key 10000813/p89/abs1 -/
def kuenftigeLeistungZulaessig (g : Gegenstand) : Ausgang :=
  if inZiffern g [1, 6, 7, 8] then .besteht else .nichtGeregelt

/-- § 89 Abs 2 Satz 1: Kann das Gericht durch Grundurteil mit vorläufiger Zahlung entscheiden? In Z 1, 6 und 8 bei einer Geldleistung,
    die dem Grunde und der Höhe nach bestritten und in der Höhe noch nicht bestimmbar ist; beim Pflegegeld nicht (RS0107801). `kann`:
    das Gericht entscheidet darüber.
    * @key 10000813/p89/abs2/satz1 -/
def grundurteilMoeglich (g : Gegenstand) (geldleistungDemGrundUndDerHoeheNachBestritten hoeheUnbestimmt pflegegeldstufe : Bool) : Ausgang :=
  if pflegegeldstufe then .ausgeschlossen
  else if inZiffern g [1, 6, 8] && geldleistungDemGrundUndDerHoeheNachBestritten && hoeheUnbestimmt then .besteht
  else .nichtGeregelt

/-- § 89 Abs 2 Satz 2: Ist bei niedrigerer endgültiger Festsetzung der Mehrbetrag zurückzuzahlen (nach § 91 Abs 2 bis 5)?
    * @key 10000813/p89/abs2/satz2 -/
def mehrbetragNachP91 (endgueltigCent vorlaeufigCent : Nat) : Bool := decide (endgueltigCent < vorlaeufigCent)

/-- § 89 Abs 3: Bestimmt das Gericht bei Leistungen der Krankenversicherung eine kürzere Leistungsfrist als § 409 ZPO? Wenn der Klage
    in Z 1 stattgegeben wird (Dauer nach Billigkeit).
    * @key 10000813/p89/abs3 -/
def kuerzereLeistungsfrist (g : Gegenstand) (krankenversicherung stattgegeben : Bool) : Ausgang :=
  if inZiffern g [1] && krankenversicherung && stattgegeben then .besteht else .nichtGeregelt

/-- § 89 Abs 4 Satz 1: Wird bei Abweisung wegen Rückersatzpflicht (Z 2) der Rückersatz gleich auferlegt? Ja, bei Urteilen seit
    dem 1. Mai 2022 (RS0134885); davor `offen`.
    * @key 10000813/p89/abs4/satz1 -/
def rueckersatzAufzuerlegen (urteilTag : Datum) (klageWegenRueckersatzpflichtAbgewiesen : Bool) : Wertung :=
  if Datum.lt urteilTag ⟨2022, 5, 1⟩ then .offen else Wertung.ofBool klageWegenRueckersatzpflichtAbgewiesen

/-- § 89 Abs 4 Satz 2: Kann das Gericht Raten erlauben oder den Rückersatz ganz oder teilweise erlassen? Bei Abweisung wegen
    Rückersatzpflicht und berücksichtigungswürdigen Umständen (Familie, Einkommen, Vermögen); `ja` heißt: es darf, muss aber nicht.
    Urteile seit 1. Mai 2022, auch bei älterer Klage (RS0134885). Beim Kinderbetreuungsgeld und beim Familienzeitbonus nein: Das ist
    dem Krankenversicherungsträger vorbehalten (§ 31 Abs 4 KBGG, § 7 Abs 3 FamZeitbG). Eine Stundung bleibt dort möglich (RS0132474).
    * @key 10000813/p89/abs4/satz2 -/
def nachsichtMoeglich (urteilTag : Datum) (kinderbetreuungsgeldOderFamilienzeitbonus klageWegenRueckersatzpflichtAbgewiesen : Bool)
    (umstaende : Wertung) : Wertung :=
  if Datum.lt urteilTag ⟨2022, 5, 1⟩ then .offen
  else if kinderbetreuungsgeldOderFamilienzeitbonus then .nein
  else (rueckersatzAufzuerlegen urteilTag klageWegenRueckersatzpflichtAbgewiesen).und umstaende

/-- § 89 Abs 5 Satz 1: Wird der Kostenersatz des Versicherten (Z 5) gleich mit auferlegt, wenn die Klage wegen seiner Pflicht
    abgewiesen wird? Klagen nach dem 30. April 2022.
    * @key 10000813/p89/abs5/satz1 -/
def kostenersatzAufzuerlegen (klageTag : Datum) (abgewiesenWegenPflicht : Bool) : Wertung :=
  if Datum.lt klageTag ⟨2022, 5, 1⟩ then .offen else Wertung.ofBool abgewiesenWegenPflicht

/-! ## § 90: Rechtsmittel -/

/-- § 90 Abs 1 Z 1: Ist eine Anfechtung zulässig, die sich ausschließlich gegen die Leistungsfrist oder die Ratenanordnung richtet? Nein;
    für andere Anfechtungen sagt Z 1 nichts.
    * @key 10000813/p90/abs1/z1 -/
def nurLeistungsfristAnfechtbar (ausschliesslichFristOderRaten : Bool) : Ausgang :=
  if ausschliesslichFristOderRaten then .ausgeschlossen else .nichtGeregelt

/-- § 90 Abs 1 Z 2: Hemmt die Revision des Versicherungsträgers die Vollstreckbarkeit? Nicht in Z 1, 4, 6 und 8; sonst regelt § 90
    nichts. Gilt für Entscheidungen erster Instanz nach dem 30. Juni 2011.
    * @key 10000813/p90/abs1/z2 -/
def revisionHemmtVollstreckbarkeit (ersteInstanzTag : Datum) (g : Gegenstand) : Ausgang :=
  if Datum.le ⟨2011, 7, 1⟩ ersteInstanzTag && inZiffern g [1, 4, 6, 8] then .ausgeschlossen else .nichtGeregelt

/-- § 90 Abs 1 Z 3: Nimmt das Rechtsmittelgericht den fehlenden Auftrag zur vorläufigen Zahlung selbst auf? In Z 1, 6 und 8.
    * @key 10000813/p90/abs1/z3 -/
def auftragVonAmtsWegenErgaenzen (g : Gegenstand) (auftragFehlt : Bool) : Bool := inZiffern g [1, 6, 8] && auftragFehlt

/-- § 90 Abs 2 Satz 2: Ist Vorbringen zur Änderung des Gesundheitszustandes im Beweisergänzungsverfahren zulässig? Nein; für anderes
    Vorbringen und andere Verfahrensabschnitte sagt der Satz nichts.
    * @key 10000813/p90/abs2/satz2 -/
def gesundheitsaenderungImErgaenzungsverfahrenZulaessig (imBeweisergaenzungsverfahren zurGesundheitsaenderung : Bool) : Ausgang :=
  if imBeweisergaenzungsverfahren && zurGesundheitsaenderung then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- **Satz (Rückersatz):** Auch bei Klage vor dem 1. Mai 2022 darf das Gericht nach dem Urteil danach Raten oder Nachsicht gewähren,
    beim Kinderbetreuungsgeld und beim Familienzeitbonus aber nicht. -/
theorem asgg_nachsicht :
    nachsichtMoeglich ⟨2027, 1, 1⟩ false true .ja = .ja ∧ nachsichtMoeglich ⟨2027, 1, 1⟩ false true .nein = .nein ∧
    nachsichtMoeglich ⟨2027, 1, 1⟩ false false .ja = .nein ∧ nachsichtMoeglich ⟨2021, 1, 1⟩ false true .ja = .offen ∧
    nachsichtMoeglich ⟨2022, 5, 1⟩ true true .ja = .nein ∧ nachsichtMoeglich ⟨2022, 4, 30⟩ true true .ja = .offen ∧
    nachsichtMoeglich ⟨2022, 5, 1⟩ false true .ja = .ja := by
  decide +kernel

/-- **Satz (Revision):** Beim Pflegegeld hält die Revision des Versicherungsträgers die Zahlung nicht auf. -/
theorem asgg_revision_hemmt_nicht :
    revisionHemmtVollstreckbarkeit ⟨2027, 1, 1⟩ .leistungsanspruch = .ausgeschlossen ∧
    revisionHemmtVollstreckbarkeit ⟨2027, 1, 1⟩ .insolvenzEntgelt = .nichtGeregelt ∧
    grundurteilMoeglich .leistungsanspruch true true true = .ausgeschlossen := by
  decide +kernel

/-- **Satz (Ziffern):** je Gegenstand: künftige Leistungen, Grundurteil, Revision, Ergänzung des Auftrags, kürzere Leistungsfrist. -/
theorem asgg_tabellen89 :
    Sozialklage67.musterAlleGegenstaende.map kuenftigeLeistungZulaessig =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .besteht,
        .besteht, .besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    Sozialklage67.musterAlleGegenstaende.map (grundurteilMoeglich · true true false) =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .besteht,
        .nichtGeregelt, .besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    grundurteilMoeglich .leistungsanspruch false true false = .nichtGeregelt ∧
    grundurteilMoeglich .leistungsanspruch true false false = .nichtGeregelt ∧
    Sozialklage67.musterAlleGegenstaende.map (revisionHemmtVollstreckbarkeit ⟨2027, 1, 1⟩) =
      [.ausgeschlossen, .ausgeschlossen, .nichtGeregelt, .nichtGeregelt, .ausgeschlossen, .ausgeschlossen, .nichtGeregelt,
        .nichtGeregelt, .ausgeschlossen, .nichtGeregelt, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen,
        .nichtGeregelt, .nichtGeregelt] ∧
    Sozialklage67.musterAlleGegenstaende.map (auftragVonAmtsWegenErgaenzen · true) =
      [true, true, false, false, false, false, false, false, true, false, true, true, true, true, false, false] ∧
    auftragVonAmtsWegenErgaenzen .leistungsanspruch false = false ∧
    Sozialklage67.musterAlleGegenstaende.map (kuerzereLeistungsfrist · true true) =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt,
        .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt,
        .nichtGeregelt] ∧
    kuerzereLeistungsfrist .leistungsanspruch false true = .nichtGeregelt ∧
    kuerzereLeistungsfrist .leistungsanspruch true false = .nichtGeregelt := by
  decide +kernel

/-- **Satz (Stichtage und feste Antworten):** die Grenzen der Fassungen und die Verbote des § 90. -/
theorem asgg_stichtage89 :
    mehrbetragNachP91 100 100 = false ∧ mehrbetragNachP91 99 100 = true ∧
    rueckersatzAufzuerlegen ⟨2022, 4, 30⟩ true = .offen ∧ rueckersatzAufzuerlegen ⟨2022, 5, 1⟩ true = .ja ∧
    rueckersatzAufzuerlegen ⟨2027, 1, 1⟩ false = .nein ∧
    kostenersatzAufzuerlegen ⟨2022, 4, 30⟩ true = .offen ∧ kostenersatzAufzuerlegen ⟨2022, 5, 1⟩ true = .ja ∧
    kostenersatzAufzuerlegen ⟨2022, 5, 1⟩ false = .nein ∧
    revisionHemmtVollstreckbarkeit ⟨2011, 6, 30⟩ .leistungsanspruch = .nichtGeregelt ∧
    revisionHemmtVollstreckbarkeit ⟨2011, 7, 1⟩ .leistungsanspruch = .ausgeschlossen ∧
    nurLeistungsfristAnfechtbar true = .ausgeschlossen ∧ nurLeistungsfristAnfechtbar false = .nichtGeregelt ∧
    gesundheitsaenderungImErgaenzungsverfahrenZulaessig true true = .ausgeschlossen ∧
    gesundheitsaenderungImErgaenzungsverfahrenZulaessig true false = .nichtGeregelt ∧
    gesundheitsaenderungImErgaenzungsverfahrenZulaessig false true = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.ASGG.Sozialurteil89
