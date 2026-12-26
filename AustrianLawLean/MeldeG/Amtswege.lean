import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Meldegesetz 1991: Mitteilung des Unterkunftgebers und Änderungen im Ausland (§§ 8 Abs 2, 11 Abs 1a und 2)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. MeldeG § 8 (`NOR12063634`), § 11 (`NOR40257120`). Gesetzesnummer `10005799`.

Zitate:
* **§ 8 Abs 2 MeldeG** (`NOR12063634`): „Hat der Unterkunftgeber Grund zur Annahme, daß für jemanden, dem er Unterkunft
  gewährt oder gewährt hat, die Meldepflicht bei der Meldebehörde nicht erfüllt wurde, so ist er verpflichtet, dies der
  Meldebehörde binnen 14 Tagen mitzuteilen, es sei denn, die Meldepflicht hätte ihn selbst getroffen. Von dieser
  Mitteilung hat der Unterkunftgeber nach Möglichkeit auch den Meldepflichtigen in Kenntnis zu setzen.“
* **§ 11 Abs 1a MeldeG** (`NOR40257120`): „Personenstandsbehörden im Sinne des PStG 2013 haben Änderungen hinsichtlich des
  Namens, des Personenstandes oder des Geschlechts von Menschen, die im Bundesgebiet angemeldet sind, dem Bundesminister
  für Inneres im Wege eines Änderungszugriffes auf das ZMR zu übermitteln, sofern der Datensatz im ZMR nicht bereits gemäß
  § 48 Abs. 11 PStG 2013 automatisch aktualisiert wurde.“
* **§ 11 Abs 2 MeldeG** (`NOR40257120`): „Eine Änderung der Meldedaten hat innerhalb eines Monates zu erfolgen, wenn die
  in den Abs. 1 und 1a genannten Änderungen im Ausland erfolgten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "MeldeG §8" --gericht Vwgh` (2 Rechtssätze) und `"MeldeG §11"`
(9 Rechtssätze). Keine Entscheidung wurde für die hier gerechneten Fristen ausgewertet; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Die Frist für die Änderung nach § 11 Abs 2 gibt es nur bei Änderungen im Ausland; im Inland übermitteln nach Abs 1a die
  Personenstandsbehörden (Name, Personenstand, Geschlecht) die Änderung (`auslandsaenderung_beispiele`).
* Wer selbst meldepflichtig ist, unterliegt nicht zusätzlich der Mitteilungspflicht des Unterkunftgebers
  (`unterkunftgeber_beispiele`).

## Nicht modelliert

* Beginn der 14 Tage (der Text nennt keinen), die Staatsbürgerschaftsevidenzstellen (§ 11 Abs 1) und die Berichtigung
  von Amts wegen (§ 15).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p8/abs1: keine Frist (Unterschrift des Unterkunftgebers auf dem Meldezettel)
@nicht-modelliert p8/abs2/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p11/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p11/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p11/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p11/abs4: in `MeldeG/Meldepflicht` modelliert (`ummeldungQualitaetRechtzeitig`)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 11 Abs 1a und 2 MeldeG | `unterkunftgeber_beispiele`, `auslandsaenderung_beispiele`

namespace AustrianLawLean.MeldeG.Amtswege

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 8 Abs 2: Frist, in der der Unterkunftgeber der Meldebehörde mitteilen muss, dass jemand seine Meldepflicht nicht
    erfüllt hat; `none`, wenn er keinen Grund zur Annahme hat oder die Meldepflicht ihn selbst träfe.
    @key p8/abs2/satz1 -/
def unterkunftgeberFrist (grundZurAnnahme selbstMeldepflichtig : Bool) : Option Meldefrist :=
  if grundZurAnnahme && !selbstMeldepflichtig then some (.tage 14) else none

/-- § 11 Abs 2: Frist des Betroffenen für die Änderung der Meldedaten (Name, Personenstand, Geschlecht,
    Staatsbürgerschaft). Nur für Änderungen im Ausland; sonst übermitteln die Behörden (Abs 1, 1a).
    @key p11/abs2 -/
def aenderungsFrist (imAusland : Bool) : Option Meldefrist :=
  if imAusland then some (.monate 1) else none

theorem unterkunftgeber_beispiele :
    unterkunftgeberFrist true false = some (.tage 14) ∧ unterkunftgeberFrist true true = none ∧
    unterkunftgeberFrist false false = none := by decide

theorem auslandsaenderung_beispiele :
    aenderungsFrist true = some (.monate 1) ∧ aenderungsFrist false = none := by decide

end AustrianLawLean.MeldeG.Amtswege
