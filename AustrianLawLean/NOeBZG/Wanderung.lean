import AustrianLawLean.Grundlagen.Bienenfrist
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# NÖ Bienenzuchtgesetz (NOeBZG): Wanderung mit Bienen, Meldung und Untersagung (§ 6, § 8)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20000612`). Dokumentnummern:
§ 6 `LNO40082338` (in Kraft seit 1. Jänner 2026), § 8 `LNO40082340` (in Kraft seit 1. Jänner 2026; Fassung bis 31. Dezember 2025
(Fassung bis 2025, im Zwischenspeicher)), § 14 `LNO40082346`.

Fassung: § 6 (`LNO40082338`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 8 (`LNO40082340`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 6:** „Die Wanderung mit Bienenvölkern ist zulässig, wenn der Wanderimker oder die Wanderimkerin 1. dafür die Zustimmung des
  Grundeigentümers oder der Grundeigentümerin bzw. des oder der sonstigen Nutzungsberechtigten des Aufstellungsortes eingeholt hat
  und 2. zumindest für die Aufstellungsdauer eine ausreichende Haftpflichtversicherung … abgeschlossen hat.“
* **§ 8 Abs 1:** „Die Aufstellung eines Wanderbienenstandes ist dem Bürgermeister oder der Bürgermeisterin mindestens fünf Tage
  vor der Zuwanderung zu melden. Die Meldung hat schriftlich zu erfolgen.“
* **§ 8 Abs 2:** „Die Aufstellung eines Wanderbienenstandes ist zu untersagen, wenn 1. im Umkreis von 3 km vom angestrebten
  Standplatz eine anzeigepflichtige Bienenseuche behördlich festgestellt und noch nicht für erloschen erklärt wurde oder 2. sonst
  durch die Aufstellung des Bienenstandes die Sicherheit von Personen oder Sachen gefährdet würde.“
* **§ 8 Abs 3:** „Wird die Aufstellung von Wanderbienenständen innerhalb von drei Werktagen nach der Meldung nicht untersagt, so
  gilt die Zuwanderung als bewilligt.“
* **§ 8 Abs 4:** „Der Bürgermeister oder die Bürgermeisterin hat die Entfernung eines Wanderbienenstandes anzuordnen, wenn die
  Aufstellung nicht fristgerecht gemeldet wurde und ein Untersagungsgrund vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wortlaut im Zwischenspeicher:
`.ris-cache/LNO40082338.txt`, `.ris-cache/LNO40082340.txt`, der Zwischenspeicher der Fassung bis 2025 (Fassung bis 2025).

**Fassung vor 2026 (LGBl. Nr. 104/2025):** Bis 31. Dezember 2025 verlangte § 8 eine Wanderkarte (Vorlage einer Ausfertigung bei
der Meldung; Untersagung auch, wenn keine gültige Wanderkarte vorgelegt wurde, Abs 2 Z 1). Diese Tatsache ist seit 1. Jänner 2026
gestrichen. Das Modell beantwortet die Untersagung für Meldungen vor dem 1. Jänner 2026 mit `none`, weil die Wanderkarte-Tatsache
hier nicht eingegeben wird. Die Meldefrist (Abs 1) und die Werktagsfrist (Abs 3) sind in beiden Fassungen gleich.

**Annahmen (Lesarten):**
(1) Meldefrist (§ 8 Abs 1): `Grundlagen.Bienenfrist.vorlaufW 5`. Der letzte Tag, an dem gemeldet werden kann, ist der fünfte Tag
vor der Zuwanderung; fällt er auf einen freien Tag, gilt die dortige Lesart (`offen`).
(2) ‚Drei Werktage nach der Meldung‘ (§ 8 Abs 3): Werktage sind alle Tage außer Samstag, Sonntag und gesetzlichen Feiertagen
(einschließlich Karfreitag und 24. Dezember nach § 33 Abs 2 AVG; **Lesart**, der Landesgesetz-Text nennt den Begriff nicht).
Die Frist beginnt mit dem Tag nach der Meldung; das Ende der dritten Werktag ist der letzte Tag der Untersagungsfrist.
(3) Die Untersagung ist eine Tatsache der Eingabe (ausgesprochen oder nicht), keine Wertung.
(4) Die Zustimmung und die Haftpflicht (§ 6 Z 1 und 2) sind Tatsachen bzw. Wertungen der Eingabe; „ausreichend“ ist eine Wertung.

## Geltungsbeginn

§§ 6 und 8 gelten in der Fassung des LGBl. Nr. 104/2025 seit 1. Jänner 2026 (§ 14 Abs 2). Vor dem 1. Jänner 2026 verlangte § 8 eine
Wanderkarte; die Untersagung nach Abs 2 antwortet dafür `none` (Kopf oben). Die Meldefrist (Abs 1) und die Werktagsfrist (Abs 3) gelten
in beiden Fassungen gleich. Fristen, die in die Zeit vom 22. März bis 30. April 2020 fallen, antworten `offen` (COVID-19-Hemmung,
Lesart: die Meldung an den Bürgermeister ist eine Frist vor einer Behörde).

## Rechtsprechung

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): kein Treffer mit §§ 6 oder 8 des
NÖ Gesetzes in den angezeigten Normen. Entscheidungstexte nicht vollständig gelesen.

## Befunde

* Seit 1. Jänner 2026 entfällt die Wanderkarte; die Untersagung wegen fehlender Wanderkarte gibt es nicht mehr. Vor diesem Tag antwortet das Modell `none` (`noe_beispiel_untersagung`).
* Die drei Werktage der Untersagungsfrist überspringen Feiertage: Im Mai 2027 verschiebt Christi Himmelfahrt das Ende vom Donnerstag auf den Freitag (`noe_beispiel_werktagsfrist`).
* Eine Untersagung nach Fristablauf ändert nichts mehr: die Zuwanderung gilt dann als bewilligt (`noe_beispiel_werktagsfrist`).

## Nicht modelliert

* § 6 Z 2: was eine ausreichende Haftpflicht ist (Wertung, nur als Eingabe).
* § 8 Abs 1 Z 1 bis 5: Inhalt der schriftlichen Meldung (Pflichtangaben; nur Verweis).
* § 8 Abs 4: Die Entfernung wird nur als Pflicht (Tatsachen) gerechnet, nicht die Zuständigkeit des Bürgermeisters.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 und 8 NÖ Bienenzuchtgesetz, Wanderung mit Bienen, Meldung und Untersagung | `noe_beispiel_wanderung`, `noe_beispiel_meldefrist`, `noe_beispiel_untersagung`, `noe_beispiel_werktagsfrist`, `noe_beispiel_entfernung`

namespace AustrianLawLean.NOeBZG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 6: Zulässig ist die Wanderung, wenn die Zustimmung des Grundeigentümers eingeholt und eine ausreichende Haftpflicht
    abgeschlossen ist. Die Zustimmung ist eine Tatsache; `Wertung.und` liefert `nein`, sobald eine Voraussetzung fehlt, und
    `offen` nur, wenn die Haftpflicht offen ist (`ausreichend` ist eine Wertung, § 6 Z 2). -/
def wanderungZulaessig (zustimmung : Bool) (haftpflicht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zustimmung) haftpflicht

/-- Nicht-Leerheit: ohne Zustimmung ist die Wanderung nie zulässig, auch bei ausreichender Haftpflicht. -/
theorem noe_beispiel_wanderung :
    wanderungZulaessig false .ja = .nein ∧ wanderungZulaessig true .ja = .ja ∧ wanderungZulaessig true .offen = .offen := by
  decide

/-- Die Fassung des LGBl. Nr. 104/2025 gilt seit 1. Jänner 2026 (Stichtag für § 8 Abs 2). -/
def stichtag2026 : Datum := ⟨2026, 1, 1⟩

/-- Die Zeit der COVID-19-Hemmung (22. März bis 30. April 2020): Fristen vor Behörden ruhten dort (Kopf, Geltungsbeginn). -/
def fruehjahr2020 (d : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ d && Datum.le d ⟨2020, 4, 30⟩

/-- § 8 Abs 1: Die Meldung muss mindestens fünf Tage vor der Zuwanderung erfolgen (`vorlaufW 5`, Grundlagen Bienenfrist; die
    Rückrechnung auf einen Werktag ist dort gebaut). Liegt die Meldung, die Ankunft oder der rechnerische letzte Meldetag im
    Frühjahr 2020, `offen`; vor dem Jahr 2000 `none` (Grundlagen Bienenfrist). -/
def meldefristW (meldung ankunft : Datum) : Option Wertung :=
  if ankunft.jahr < 2000 then none
  else if fruehjahr2020 meldung || fruehjahr2020 ankunft || fruehjahr2020 (Datum.ofTag (ankunft.toTag - 5)) then some .offen
  else AustrianLawLean.Grundlagen.Bienenfrist.vorlaufW 5 meldung ankunft

/-- Nicht-Leerheit: Gemeldet am 3. Mai 2027 für den 8. Mai 2027 genügt (genau fünf Tage); am 7. Mai nicht. -/
theorem noe_beispiel_meldefrist :
    meldefristW ⟨2027, 5, 3⟩ ⟨2027, 5, 8⟩ = some .ja ∧ meldefristW ⟨2027, 5, 7⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-- § 8 Abs 2: Die Aufstellung ist zu untersagen, wenn eine anzeigepflichtige Seuche im Umkreis von 3 km festgestellt ist oder die
    Sicherheit gefährdet wäre. Die Fassung ab 1. Jänner 2026 (Tatsachen `seucheIn3km`, `sicherheitGefaehrdet`); für Meldungen
    davor `none`, weil dort die Wanderkarte-Tatsache der alten Fassung fehlt (Kopf). -/
def untersagungsgrund (meldung : Datum) (seucheIn3km sicherheitGefaehrdet : Bool) : Option Bool :=
  if meldung.jahr < 2000 || meldung.toTag < stichtag2026.toTag then none
  else some (seucheIn3km || sicherheitGefaehrdet)

/-- Nicht-Leerheit: Vor dem 1. Jänner 2026 `none`; danach gilt der Grund oder nicht. -/
theorem noe_beispiel_untersagung :
    untersagungsgrund ⟨2025, 12, 31⟩ false false = none ∧ untersagungsgrund ⟨2026, 1, 1⟩ false false = some false ∧
    untersagungsgrund ⟨2026, 1, 1⟩ true false = some true := by
  decide +kernel

/-- Der nächste Werktag ab `t` (einschließlich), nach § 33 Abs 2 AVG gerechnet (Lesart, Kopf Nr. 2). -/
def naechsterWerktag (t : Nat) : Nat :=
  AustrianLawLean.Grundlagen.Fristende.werktagAvg t

/-- § 8 Abs 3: Das Ende der Untersagungsfrist ist der dritte Werktag nach dem Tag der Meldung (als Tageszahl). -/
def untersagungsfristEnde (meldung : Datum) : Option Nat :=
  if meldung.jahr < 2000 then none
  else some (naechsterWerktag (naechsterWerktag (naechsterWerktag (meldung.toTag + 1) + 1) + 1))

/-- § 8 Abs 3: Ist die Zuwanderung am Tag `tag` bewilligt? `untersagtAm` ist der Tag der Untersagung, falls sie ausgesprochen
    wurde. Eine Untersagung bis zum Ende der Frist (einschließlich) ergibt `nein`; eine spätere ändert nichts (dann gilt die
    Zuwanderung als bewilligt). `ja`, wenn die Frist am Tag `tag` abgelaufen ist und keine Untersagung kam; sonst `offen`. -/
def zuwanderungBewilligt (meldung tag : Datum) (untersagtAm : Option Datum) : Wertung :=
  if tag.jahr < 2000 || fruehjahr2020 meldung || fruehjahr2020 tag then .offen
  else match untersagungsfristEnde meldung with
    | none => .offen
    | some ende =>
      if fruehjahr2020 (Datum.ofTag ende) then .offen
      else match untersagtAm with
        | some d => if d.toTag ≤ ende && d.toTag ≤ tag.toTag then .nein
                    else if ende < tag.toTag then .ja else .offen
        | none => if ende < tag.toTag then .ja else .offen

/-- Nicht-Leerheit mit Feiertag: Gemeldet am Montag, 3. Mai 2027, endet die Frist am Freitag, 7. Mai 2027: Dienstag, Mittwoch und
    (nach dem Feiertag am Donnerstag, 6. Mai, Christi Himmelfahrt) Freitag sind die drei Werktage. -/
theorem noe_beispiel_werktagsfrist :
    untersagungsfristEnde ⟨2027, 5, 3⟩ = some (Datum.mk 2027 5 7).toTag ∧
    zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ none = .offen ∧
    zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .ja ∧
    zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 10⟩) = .ja ∧
    zuwanderungBewilligt ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 7⟩) = .nein := by
  decide +kernel

/-- § 8 Abs 4: Die Entfernung ist anzuordnen, wenn die Aufstellung nicht fristgerecht gemeldet wurde und ein Untersagungsgrund
    vorliegt (Tatsachen). -/
def entfernungAnzuordnen (fristgerecht untersagungsgrund : Bool) : Bool :=
  !fristgerecht && untersagungsgrund

/-- Nicht-Leerheit: Nur eine verspätete Meldung mit Untersagungsgrund verlangt die Entfernung. -/
theorem noe_beispiel_entfernung :
    entfernungAnzuordnen false true = true ∧ entfernungAnzuordnen true true = false ∧
    entfernungAnzuordnen false false = false := by
  decide

end AustrianLawLean.NOeBZG.Wanderung
