import AustrianLawLean.Grundlagen.Bienenfrist
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# NÖ Bienenzuchtgesetz (NOeBZG): Wanderung mit Bienen, Meldung und Untersagung (§ 6, § 8)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20000612`). Dokumentnummern:
§ 1 `LNO40004722`, § 6 `LNO40082338` (in Kraft seit 1. Jänner 2026), § 8 `LNO40082340` (in Kraft seit 1. Jänner 2026; Fassung bis 31. Dezember 2025:
`LNO40004729`), § 14 `LNO40082346`.

Fassung: § 1 (`LNO40004722`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 6 (`LNO40082338`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 8 (`LNO40082340`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 6:** „Die Wanderung mit Bienenvölkern ist zulässig, wenn der Wanderimker oder die Wanderimkerin 1. dafür die Zustimmung des
  Grundeigentümers oder der Grundeigentümerin bzw. des oder der sonstigen Nutzungsberechtigten des Aufstellungsortes eingeholt hat
  und 2. zumindest für die Aufstellungsdauer eine ausreichende Haftpflichtversicherung … abgeschlossen hat.“
* **§ 1 Abs 8:** „Als Wanderung mit Bienen ist das Verbringen von Bienenvölkern zur Gewinnung von Honig oder anderen
  Bienenprodukten sowie zur Entwicklung von Völkern an Standorte außerhalb ihres Heimbienenstandes zu verstehen.“ Satz 2 nimmt das
  Verbringen „anlässlich eines Erwerbs oder einer Veräußerung“ oder „innerhalb eines Radius von 5 km um den betreffenden
  Heimbienenstand zur Entwicklung von Ablegervölkern“ aus.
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
`.ris-cache/LNO40082338.txt`, `.ris-cache/LNO40082340.txt`, `.ris-cache/LNO40004729.txt` (Fassung bis 2025).

**Fassung vor 2026 (LGBl. Nr. 104/2025):** Bis 31. Dezember 2025 verlangte § 8 eine Wanderkarte (Vorlage einer Ausfertigung bei
der Meldung; Untersagung auch, wenn keine gültige Wanderkarte vorgelegt wurde, Abs 2 Z 1). Diese Tatsache ist seit 1. Jänner 2026
gestrichen. Seuche und Gefahr waren schon damals Untersagungsgründe. Steht für eine Meldung vor dem 1. Jänner 2026 keiner von beiden
fest, antwortet `untersagungsgrund` mit `none`, weil die Wanderkarte-Tatsache hier nicht eingegeben wird. Die Meldefrist (Abs 1) und die Werktagsfrist (Abs 3) sind in beiden Fassungen gleich.

**Annahmen (Lesarten):**
(1) Meldefrist (§ 8 Abs 1): `Grundlagen.Bienenfrist.vorlaufW 5`. Der letzte Tag, an dem gemeldet werden kann, ist der fünfte Tag
vor der Zuwanderung; fällt er auf einen freien Tag, gilt die dortige Lesart (`offen`).
(2) ‚Drei Werktage nach der Meldung‘ (§ 8 Abs 3): Das Gesetz sagt nicht, was ein Werktag ist. Die Frist beginnt mit dem Tag nach
der Meldung. Das Modell rechnet zwei Enden: früh (Werktag ist jeder Tag außer Sonntag und Feiertag, also auch Samstag, Karfreitag
und 24. Dezember) und spät (auch diese drei sind keine Werktage, wie bei der Verschiebung nach § 33 Abs 2 AVG). Was dazwischen
liegt, ist `offen`.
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
* Eine Untersagung nach dem späten Fristende ändert im Beispiel nichts: die Zuwanderung gilt als bewilligt (`noe_beispiel_werktagsfrist`).
* Ob der Samstag ein Werktag ist, kann die Antwort ändern (`noe_beispiel_samstag`).

## Nicht modelliert

* § 1 Abs 1 bis 5 und Abs 9: Begriffe ohne eigene Rechtsfolge; ob ein Stand Wanderbienenstand ist (Abs 6 und 7), wird vorausgesetzt.
* § 10 Abs 4: Das Schutzgebiet einer Reinzuchtbelegstelle ist Eingabe `imSchutzgebiet` von `zuwanderungBewilligt`; welche Gebiete
  die NÖ Schutzgebietsverordnung (Gesetzesnummer `20000539`) festlegt, ist nicht modelliert.
* § 6 Z 2: was eine ausreichende Haftpflicht ist (Wertung, nur als Eingabe).
* § 8 Abs 1 Z 1 bis 5: Inhalt der schriftlichen Meldung (Pflichtangaben; nur Verweis).
* § 8 Abs 4: Die Entfernung wird nur als Pflicht (Tatsachen) gerechnet, nicht die Zuständigkeit des Bürgermeisters.

@nicht-modelliert 20000612/p1/abs1: Begriff der Imkerei, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p1/abs2: Freiheit der Imkerei unter Einhaltung des Gesetzes, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p1/abs3: Begriff des Imkers, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p1/abs4: Begriff des Bienenstocks, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p1/abs5: Begriff des Bienenstands, ohne eigene Rechtsfolge
@nicht-modelliert 20000612/p1/abs6: Begriff des Heimbienenstands; ob ein Stand darunter fällt, ist vorausgesetzt
@nicht-modelliert 20000612/p1/abs7: Begriff des Wanderbienenstands; ob ein Stand darunter fällt, ist vorausgesetzt
@nicht-modelliert 20000612/p1/abs9: Begriff der Reinzuchtbelegstelle; die Folgen stehen in `NOeBZG.Schutzgebiet`
@nicht-modelliert 20000612/p8/abs1/satz2: Schriftform der Meldung; die Frist rechnet nur den Tag der Meldung, nicht ihre Form
@nicht-modelliert 20000612/p8/abs1/satz3: Verweis auf die Pflichtangaben der Meldung; die Meldung selbst wird als gegeben vorausgesetzt
@nicht-modelliert 20000612/p8/abs1/z1-5: Pflichtangaben der Meldung; ob sie vollständig ist, prüft das Modell nicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 8, 6, 8 und 10 Abs 4 NÖ Bienenzuchtgesetz, Wanderung mit Bienen, Meldung und Untersagung | `noe_beispiel_keine_wanderung`, `noe_beispiel_wanderung`, `noe_beispiel_meldefrist`, `noe_beispiel_untersagung`, `noe_beispiel_werktagsfrist`, `noe_beispiel_samstag`, `noe_beispiel_entfernung`

namespace AustrianLawLean.NOeBZG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 8: Ist ein Verbringen von Bienenvölkern eine Wanderung mit Bienen? `zweckTrachtOderEntwicklung`: zur Gewinnung von Honig
    oder anderen Bienenprodukten oder zur Entwicklung der Völker; `ausserhalbHeimstand`: an einen Standort außerhalb des
    Heimbienenstandes. Nicht als Wanderung gilt das Verbringen beim Erwerb oder Verkauf und zur Entwicklung von Ablegervölkern
    innerhalb von 5 000 m um den Heimbienenstand (`entfernungM` ist diese Entfernung).

@key 20000612/p1/abs8 -/
def istWanderung (zweckTrachtOderEntwicklung ausserhalbHeimstand anlaesslichErwerbOderVeraeusserung ablegerEntwicklung : Bool)
    (entfernungM : Nat) : Bool :=
  zweckTrachtOderEntwicklung && ausserhalbHeimstand && !anlaesslichErwerbOderVeraeusserung &&
    !(ablegerEntwicklung && decide (entfernungM ≤ 5000))

/-- Nicht-Leerheit: Trachtwanderung ist eine Wanderung; Kauf oder Verkauf und Ableger bis 5 km sind keine, Ableger weiter weg schon. -/
theorem noe_beispiel_keine_wanderung :
    istWanderung true true false false 9000 = true ∧ istWanderung true true true false 9000 = false ∧
    istWanderung true true false true 5000 = false ∧ istWanderung true true false true 5001 = true ∧
    istWanderung false true false false 9000 = false ∧ istWanderung true false false false 9000 = false := by
  decide

/-- § 6: Die zwei Voraussetzungen der Wanderung, Zustimmung des Grundeigentümers und ausreichende Haftpflicht. `ja` heißt nur, dass
    § 6 nicht entgegensteht; Meldung und Untersagung (§ 8) und das Schutzgebiet (§ 10 Abs 4) sind nicht geprüft.

@key 20000612/p6 -/
def wanderungNachParagraf6 (zustimmung : Bool) (haftpflicht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zustimmung) haftpflicht

/-- Nicht-Leerheit: ohne Zustimmung oder ohne ausreichende Haftpflicht steht § 6 entgegen. -/
theorem noe_beispiel_wanderung :
    wanderungNachParagraf6 false .ja = .nein ∧ wanderungNachParagraf6 true .nein = .nein ∧
    wanderungNachParagraf6 true .ja = .ja ∧ wanderungNachParagraf6 true .offen = .offen := by
  decide

/-- Die Fassung des LGBl. Nr. 104/2025 gilt seit 1. Jänner 2026 (Stichtag für § 8 Abs 2). -/
def stichtag2026 : Datum := ⟨2026, 1, 1⟩

/-- Die Zeit der COVID-19-Hemmung (22. März bis 30. April 2020): Fristen vor Behörden ruhten dort (Kopf, Geltungsbeginn). -/
def fruehjahr2020 (d : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ d && Datum.le d ⟨2020, 4, 30⟩

/-- § 8 Abs 1: Die Meldung muss mindestens fünf Tage vor der Zuwanderung erfolgen (`vorlaufW 5`, Grundlagen Bienenfrist; die
    Rückrechnung auf einen Werktag ist dort gebaut). Liegt die Meldung, die Ankunft oder der rechnerische letzte Meldetag im
    Frühjahr 2020, `offen`; vor dem Jahr 2000 `none` (Grundlagen Bienenfrist).

@key 20000612/p8/abs1/satz1 -/
def meldefristW (meldung ankunft : Datum) : Option Wertung :=
  if ankunft.jahr < 2000 then none
  else if fruehjahr2020 meldung || fruehjahr2020 ankunft || fruehjahr2020 (Datum.ofTag (ankunft.toTag - 5)) then some .offen
  else AustrianLawLean.Grundlagen.Bienenfrist.vorlaufW 5 meldung ankunft

/-- Nicht-Leerheit: Gemeldet am 3. Mai 2027 für den 8. Mai 2027 genügt (genau fünf Tage); am 7. Mai nicht. -/
theorem noe_beispiel_meldefrist :
    meldefristW ⟨2027, 5, 3⟩ ⟨2027, 5, 8⟩ = some .ja ∧ meldefristW ⟨2027, 5, 7⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-- § 8 Abs 2: Die Aufstellung ist zu untersagen, wenn eine anzeigepflichtige Seuche im Umkreis von 3 km festgestellt ist oder die
    Sicherheit gefährdet würde (Prognose, darum eine Wertung). Für Meldungen vor dem 1. Jänner 2026 kam die Wanderkarte dazu: steht
    dort weder Seuche noch Gefahr fest, `none`.

@key 20000612/p8/abs2 -/
def untersagungsgrund (meldung : Datum) (seucheIn3km : Bool) (sicherheitGefaehrdet : Wertung) : Option Wertung :=
  if meldung.jahr < 2000 || !meldung.gueltig then none
  else
    let grund := Wertung.oder (Wertung.ofBool seucheIn3km) sicherheitGefaehrdet
    if meldung.toTag < stichtag2026.toTag then (if grund = .ja then some .ja else none)
    else some grund

/-- Nicht-Leerheit: beide Gründe, die offene Prognose und die alte Fassung. -/
theorem noe_beispiel_untersagung :
    untersagungsgrund ⟨2025, 12, 31⟩ false .nein = none ∧ untersagungsgrund ⟨2025, 6, 1⟩ true .nein = some .ja ∧
    untersagungsgrund ⟨2026, 1, 1⟩ false .nein = some .nein ∧ untersagungsgrund ⟨2026, 1, 1⟩ true .nein = some .ja ∧
    untersagungsgrund ⟨2026, 1, 1⟩ false .ja = some .ja ∧ untersagungsgrund ⟨2026, 1, 1⟩ false .offen = some .offen := by
  decide +kernel

/-- Der nächste Tag ab `t` (einschließlich), wenn Samstag, Karfreitag und 24. Dezember keine Werktage sind (späte Lesart). -/
def naechsterWerktag (t : Nat) : Nat :=
  AustrianLawLean.Grundlagen.Fristende.werktagAvg t

/-- Der nächste Tag ab `t`, der weder Sonntag noch gesetzlicher Feiertag ist (frühe Lesart: der Samstag zählt). -/
def naechsterWerktagMitSamstag (t : Nat) : Nat :=
  (((List.range 10).map (t + ·)).find? fun d =>
    decide (AustrianLawLean.AVG.Fristen.wtNr d ≠ 6) &&
      !AustrianLawLean.Grundlagen.Fristende.anerkannterFeiertag (AustrianLawLean.Grundlagen.Fristende.argKalender .nein) d).getD (t + 10)

/-- § 8 Abs 3: der dritte Werktag nach dem Tag der Meldung in der gewählten Zählweise (als Tageszahl). -/
def dritterWerktag (naechster : Nat → Nat) (meldung : Datum) : Nat :=
  naechster (naechster (naechster (meldung.toTag + 1) + 1) + 1)

/-- § 8 Abs 3 mit § 10 Abs 4: Ist die Zuwanderung am Tag `tag` bewilligt? `imSchutzgebiet`: Der Platz liegt im Schutzgebiet einer
    Reinzuchtbelegstelle; dort dürfen Wandervölker nicht eingebracht werden (`nein`, auch ohne Untersagung). `untersagtAm` ist der
    Tag der Untersagung. Eine Untersagung bis zum frühen Fristende ergibt `nein`, eine zwischen frühem und spätem Ende `offen`, eine
    spätere ändert nichts. `ja` erst, wenn auch das späte Ende vorbei ist. Eine Untersagung vor der Meldung ist eine unmögliche
    Eingabe (`offen`). Zustimmung des Grundeigentümers und Haftpflicht (§ 6) prüft die Funktion nicht; die Bewilligung nach
    Abs 3 ersetzt sie nicht (`wanderungNachParagraf6`).

@key 20000612/p8/abs3
@key 20000612/p10/abs4 -/
def zuwanderungBewilligt (imSchutzgebiet : Bool) (meldung tag : Datum) (untersagtAm : Option Datum) : Wertung :=
  if tag.jahr < 2000 || meldung.jahr < 2000 || !meldung.gueltig || !tag.gueltig then .offen
  else if imSchutzgebiet then .nein
  else if fruehjahr2020 meldung || fruehjahr2020 tag then .offen
  else
    let frueh := dritterWerktag naechsterWerktagMitSamstag meldung
    let spaet := dritterWerktag naechsterWerktag meldung
    if fruehjahr2020 (Datum.ofTag spaet) then .offen
    else
      let ohne : Wertung := if spaet < tag.toTag then .ja else .offen
      match untersagtAm with
      | none => ohne
      | some d =>
        if d.toTag < meldung.toTag || !d.gueltig then .offen
        else if tag.toTag < d.toTag then ohne
        else if d.toTag ≤ frueh then .nein
        else if d.toTag ≤ spaet then .offen
        else ohne

/-- Nicht-Leerheit mit Feiertag: Gemeldet am Montag, 3. Mai 2027, endet die Frist am Freitag, 7. Mai 2027: Dienstag, Mittwoch und
    (nach dem Feiertag am Donnerstag, 6. Mai, Christi Himmelfahrt) Freitag sind die drei Werktage. -/
theorem noe_beispiel_werktagsfrist :
    dritterWerktag naechsterWerktag ⟨2027, 5, 3⟩ = (Datum.mk 2027 5 7).toTag ∧
    dritterWerktag naechsterWerktagMitSamstag ⟨2027, 5, 3⟩ = (Datum.mk 2027 5 7).toTag ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .ja ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 10⟩) = .ja ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 7⟩) = .nein ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 1⟩) = .offen ∧
    zuwanderungBewilligt false ⟨2020, 4, 1⟩ ⟨2020, 5, 10⟩ none = .offen ∧
    zuwanderungBewilligt true ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ none = .nein ∧
    zuwanderungBewilligt true ⟨1999, 5, 3⟩ ⟨1999, 5, 10⟩ none = .offen := by
  decide +kernel

/-- Die Samstagsfrage: Gemeldet am Donnerstag, 20. Mai 2027, endet die Frist mit dem Samstag als Werktag am Montag, 24. Mai, sonst
    am Dienstag, 25. Mai. Eine Untersagung am 25. Mai lässt die Antwort offen. -/
theorem noe_beispiel_samstag :
    dritterWerktag naechsterWerktagMitSamstag ⟨2027, 5, 20⟩ = (Datum.mk 2027 5 24).toTag ∧
    dritterWerktag naechsterWerktag ⟨2027, 5, 20⟩ = (Datum.mk 2027 5 25).toTag ∧
    zuwanderungBewilligt false ⟨2027, 5, 20⟩ ⟨2027, 5, 26⟩ (some ⟨2027, 5, 25⟩) = .offen ∧
    zuwanderungBewilligt false ⟨2027, 5, 20⟩ ⟨2027, 5, 26⟩ (some ⟨2027, 5, 24⟩) = .nein ∧
    zuwanderungBewilligt false ⟨2027, 5, 20⟩ ⟨2027, 5, 26⟩ none = .ja := by
  decide +kernel

/- Grenzfälle der Bewilligung: Jahr 2000, ungültige Daten, Ruhen der Fristen 2020 und Untersagung am Meldetag oder am Tag der Frage. -/
example :
    zuwanderungBewilligt false ⟨2000, 3, 1⟩ ⟨2000, 3, 20⟩ none = .ja ∧
    zuwanderungBewilligt false ⟨1999, 12, 30⟩ ⟨2000, 1, 20⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2027, 2, 30⟩ ⟨2027, 5, 10⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 32⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2020, 4, 1⟩ ⟨2020, 8, 3⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2020, 3, 18⟩ ⟨2020, 5, 5⟩ none = .offen ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ (some ⟨2027, 5, 3⟩) = .nein ∧
    zuwanderungBewilligt false ⟨2027, 5, 3⟩ ⟨2027, 5, 7⟩ (some ⟨2027, 5, 7⟩) = .nein := by decide +kernel

example : meldefristW ⟨2020, 4, 1⟩ ⟨2020, 5, 20⟩ = some .offen ∧ meldefristW ⟨1999, 5, 3⟩ ⟨1999, 5, 8⟩ = none := by decide +kernel

/-- § 8 Abs 4: Besteht nach dieser Bestimmung die Pflicht, die Entfernung anzuordnen? Sie verlangt eine nicht fristgerechte Meldung
    und einen Untersagungsgrund. `nein` heißt nur, dass Abs 4 keine Pflicht begründet.

@key 20000612/p8/abs4 -/
def entfernungspflicht (fristgerecht untersagungsgrund : Wertung) : Wertung :=
  Wertung.und fristgerecht.nicht untersagungsgrund

/-- Nicht-Leerheit: Nur eine verspätete Meldung mit Untersagungsgrund löst die Pflicht aus; offene Vorfragen bleiben offen. -/
theorem noe_beispiel_entfernung :
    entfernungspflicht .nein .ja = .ja ∧ entfernungspflicht .ja .ja = .nein ∧ entfernungspflicht .nein .nein = .nein ∧
    entfernungspflicht .offen .ja = .offen ∧ entfernungspflicht .nein .offen = .offen := by
  decide

/- Grenzen: das Ruhen der Fristen vom 22. März bis 30. April 2020. -/
example :
    fruehjahr2020 ⟨2020, 3, 22⟩ = true ∧ fruehjahr2020 ⟨2020, 4, 30⟩ = true ∧ fruehjahr2020 ⟨2020, 3, 21⟩ = false ∧
    fruehjahr2020 ⟨2020, 5, 1⟩ = false ∧ fruehjahr2020 ⟨2019, 12, 1⟩ = false ∧ fruehjahr2020 ⟨2021, 4, 1⟩ = false ∧
    zuwanderungBewilligt false ⟨2020, 3, 2⟩ ⟨2020, 4, 1⟩ none = .offen ∧
    zuwanderungBewilligt true ⟨2000, 3, 1⟩ ⟨1999, 12, 1⟩ none = .offen := by decide +kernel

/- Grenzen der Meldefrist und der Untersagung: vier Tage genügen nicht, Jahr 2000, ungültiges Datum. -/
example :
    meldefristW ⟨2027, 5, 4⟩ ⟨2027, 5, 8⟩ = some .nein ∧ meldefristW ⟨2000, 3, 1⟩ ⟨2000, 3, 20⟩ = some .ja ∧
    meldefristW ⟨2020, 3, 1⟩ ⟨2020, 3, 22⟩ = some .offen ∧ meldefristW ⟨2020, 3, 1⟩ ⟨2020, 5, 5⟩ = some .offen ∧
    meldefristW ⟨2020, 3, 1⟩ ⟨2020, 5, 6⟩ = some .ja ∧
    untersagungsgrund ⟨2000, 1, 1⟩ false .ja = some .ja ∧ untersagungsgrund ⟨1999, 6, 1⟩ true .nein = none ∧
    untersagungsgrund ⟨2027, 2, 30⟩ true .nein = none := by decide +kernel

/- Die frühe Lesart zählt den Samstag und den Karfreitag (nicht notifiziert), aber nicht den Sonntag. -/
example :
    dritterWerktag naechsterWerktagMitSamstag ⟨2027, 6, 9⟩ = (Datum.mk 2027 6 12).toTag ∧
    dritterWerktag naechsterWerktagMitSamstag ⟨2027, 3, 23⟩ = (Datum.mk 2027 3 26).toTag := by decide +kernel

end AustrianLawLean.NOeBZG.Wanderung
