import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ausländische und verlorene Zeugnisse, Gebühren (§§ 75, 76, 80 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 75 (`NOR40196984`), § 76 (`NOR40196968`), § 80 (`NOR12121800`). Die vier Monate (§ 75 Abs 4a) gelten seit 16. September 2017.

Nostrifikation heißt: Das Ministerium erkennt ein ausländisches Schulzeugnis als gleichwertig mit einem österreichischen an.

* **Nötig** ist sie nur, wenn man ohne sie eine Berechtigung nicht bekommt. Wer mit einer Einstufungsprüfung in eine Schule aufgenommen werden kann, braucht sie nicht.
* **Ergebnis:** volle Anerkennung, Anerkennung nach ergänzenden Prüfungen oder Schulbesuch, eingeschränkte Anerkennung oder Ablehnung.
* **Dauer:** Das Ministerium hat vier Monate, sobald alle Unterlagen da sind.
* **Zeugnis verloren:** Zuerst bemüht man sich um eine Zweitschrift. Geht das ohne eigene Schuld nicht, gibt es eine Ersatzbestätigung. Sie zählt wie das Zeugnis. Der Erwerb muss zweifelsfrei feststehen.
* **Gebühren:** Anträge und Zeugnisse nach dem SchUG sind frei von Bundesgebühren, bei Nostrifikation, Ersatzbestätigung und Externistenprüfung aber nicht nach diesem Gesetz.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §75`, `§76` und dieselben mit `SchUG 1986` beim VwGH, `SchulunterrichtsG` beim VfGH, `SchUG` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): § 75 beim VwGH 20 und 18 Treffer, beim BVwG 1; § 76 beim VwGH 1, beim BVwG 3; sonst keine. Zu § 80 nicht gesucht. Gelesen sind die hier genannten.

* **VwGH 2001/10/0132, 16. 12. 2002** (`ECLI:AT:VWGH:2002:2001100132.X04`): Zu prüfen ist nur das Zeugnis, das man beantragt hat. Es zählen Schulbesuch und Prüfungen. Kenntnisse, die man »auf andere Weise« erworben hat, etwa im Beruf, ersetzen sie nicht.
* **VwGH 92/10/0403, 22. 3. 1993** (`ECLI:AT:VWGH:1993:1992100403.X02`): Es reicht nicht, Noten zu vergleichen. Auch ob die Anforderungen gleich hoch waren, ist zu prüfen.
* **VwGH 88/10/0018, 8. 2. 1988** (`ECLI:AT:VWGH:1988:1988100018.X01`): Eine eingeschränkte Anerkennung nur als Zugang zu einem Kolleg, ohne Gleichwertigkeit mit der Matura, gibt es nicht.
* **VwGH 99/10/0142, 5. 9. 2001** (`ECLI:AT:VWGH:2001:1999100142.X03`): Gleichgestellt wird mit der Matura nach §§ 34 ff, nicht mit der Berufsreifeprüfung oder der Matura als Externist.
* **VwGH 98/10/0001, 2. 4. 1998** (`ECLI:AT:VWGH:1998:1998100001.X01`): Das ausländische Schulrecht muss die Behörde selbst ermitteln und dem Antragsteller vorhalten.
* **VwGH 83/10/0251, 10. 9. 1984** (`ECLI:AT:VWGH:1984:1983100251.X01`): Den Wohnsitz im Inland muss der Antragsteller nachweisen, wenn er eine Ersatzbestätigung für ein ausländisches Zeugnis will.
* **BVwG W129 2280413-1, 13. 11. 2023** (`ECLI:AT:BVWG:2023:W129.2280413.1.00`): Bevor die Behörde eine Ersatzbestätigung ablehnt, muss sie nachforschen, ob das Zeugnis erworben wurde.

## Zweifel

* **Eingeschränkte Anerkennung (Abs 5 Satz 2):** Das Gesetz sagt „kann“. Das Ergebnis heißt darum `eingeschraenktMoeglich`.
* **Abkommen (Abs 7):** Mit anderen Staaten gibt es Verträge über die Anerkennung von Zeugnissen. Sie gehen vor und können die Nostrifikation unnötig machen. Geprüft sind sie hier nicht.
* **Letzter Tag der vier Monate:** Fällt er auf ein Wochenende, ist offen, ob das Ministerium bis zum nächsten Werktag Zeit hat.
* **Wohnsitz im Ausland (Abs 2 lit b):** Für Fremde ohne Wohnsitz in Österreich nennt das Gesetz keinen Nachweis. Das Modell verlangt keinen.

## Nicht modelliert

* @nicht-modelliert 10009600/p75/abs1/satz3: Vergleich mit Schularten, die es nicht mehr gibt; Ausnahme für die alte Lehrerbildungsanstalt.
* @nicht-modelliert 10009600/p75/abs4/satz2: Für die ergänzenden Prüfungen gelten die Regeln der Externistenprüfung (`SchUG.Externistenpruefung`).
* @nicht-modelliert 10009600/p75/abs6/satz1: Vermerk auf dem Zeugnis.
* @nicht-modelliert 10009600/p75/abs7: Abkommen mit anderen Staaten.
* @nicht-modelliert 10009600/p75/abs8: Privatschulen mit ausländischem Lehrplan und zwischenstaatliche Schulen in Österreich.
* @nicht-modelliert 10009600/p76/abs2: Unterlagen für die Ersatzbestätigung.
* @nicht-modelliert 10009600/p76/abs5: Nostrifikation der Ersatzbestätigung im selben Verfahren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 75, 76, 80 SchUG: Nostrifikation ausländischer Zeugnisse, Ersatz für verlorene Zeugnisse, Gebührenfreiheit | `nostrifikation_ergebnisse`, `nicht_noetig_mit_einstufung`, `vier_monate_ministerium`, `ersatzbestaetigung_beispiele`, `gebuehrenfrei_ausnahmen`

namespace AustrianLawLean.SchUG.Nostrifikation

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ### Nostrifikation (§ 75) -/

/-- Abs 1 Satz 1 und 2: Ist die Nostrifikation nötig? `fuerBerechtigung`: Ohne sie bekommt man eine angestrebte Berechtigung oder einen Anspruch nicht. `aufnahmeMitEinstufung`: Man will nur in eine Schule aufgenommen werden und darf dafür Einstufungsprüfungen ablegen.
    * @key 10009600/p75/abs1/satz2 -/
def noetig (fuerBerechtigung : Wertung) (aufnahmeMitEinstufung : Bool) : Wertung := if aufnahmeMitEinstufung then .nein else fuerBerechtigung

/-- Abs 3: Wie weit Schulbesuch und Prüfungen den Anforderungen für das österreichische Zeugnis entsprechen. -/
inductive Vergleich where
  | ganz
  /-- Es fehlen Fächer oder Schulstufen, die man nachholen kann. -/
  | teilweise
  /-- Die Bildungshöhe stimmt, aber die Fachrichtung gibt es in Österreich nicht, oder für einzelne Berechtigungen fehlt eine Voraussetzung. -/
  | nurBildungshoehe
  | garNicht
  deriving DecidableEq, Repr

/-- Das Ergebnis des Antrags. -/
inductive Ergebnis where
  /-- Das Zeugnis gilt wie das österreichische. -/
  | anerkannt
  /-- Anerkannt, sobald bestimmte Prüfungen oder Schulbesuche nachgeholt sind. -/
  | nachErgaenzung
  /-- Das Ministerium kann eine Anerkennung mit eingeschränkten Berechtigungen aussprechen. -/
  | eingeschraenktMoeglich
  | abgewiesen
  | offen
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1, Abs 3 bis 6: Wie der Antrag ausgeht. Dass die Nostrifikation nötig ist, muss man glaubhaft machen.
    * @key 10009600/p75/abs1/satz1
    * @key 10009600/p75/abs3
    * @key 10009600/p75/abs4/satz1
    * @key 10009600/p75/abs5/satz1
    * @key 10009600/p75/abs5/satz2
    * @key 10009600/p75/abs6/satz2 -/
def ergebnis (istNoetig : Wertung) (v : Vergleich) : Ergebnis :=
  match istNoetig, v with
  | .nein, _ | _, .garNicht => .abgewiesen
  | .offen, _ => .offen
  | .ja, .ganz => .anerkannt
  | .ja, .teilweise => .nachErgaenzung
  | .ja, .nurBildungshoehe => .eingeschraenktMoeglich

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Hauptwohnsitz in Österreich, gleich welcher Staatsangehörigkeit. -/
  | wohnsitzInland
  /-- Österreicher mit Hauptwohnsitz im Ausland. -/
  | oesterreicherImAusland
  | fremderImAusland
  deriving DecidableEq, Repr

/-- Unterlagen für den Antrag. -/
inductive Unterlage where
  | geburtsurkunde
  | nachweisWohnsitz
  | nachweisStaatsbuergerschaft
  /-- Nachweise über Schulbesuch und Prüfungen. -/
  | schulnachweise
  deriving DecidableEq, Repr

/-- Abs 2: Welche Unterlagen nötig sind.
    * @key 10009600/p75/abs2/satz1
    * @key 10009600/p75/abs2/lita
    * @key 10009600/p75/abs2/litb
    * @key 10009600/p75/abs2/litc -/
def unterlagen : Antragsteller → List Unterlage
  | .wohnsitzInland => [.geburtsurkunde, .nachweisWohnsitz, .schulnachweise]
  | .oesterreicherImAusland => [.geburtsurkunde, .nachweisStaatsbuergerschaft, .schulnachweise]
  | .fremderImAusland => [.geburtsurkunde, .schulnachweise]

/-- Abs 4a: Der letzte Tag des Ministeriums: vier Monate ab dem Tag, an dem alle Unterlagen da waren. `none`: vor dem 16. September 2017, als es Abs 4a noch nicht gab.
    * @key 10009600/p75/abs4a -/
def ministeriumBis (vollstaendig : Datum) : Option Datum := if Datum.lt vollstaendig ⟨2017, 9, 16⟩ then none else some (vollstaendig.plusMonate 4)

/-- Hat das Ministerium die vier Monate am Tag `heute` überschritten? Vor dem 16. September 2017 `offen`. -/
def ministeriumSaeumig (vollstaendig heute : Datum) : Wertung :=
  match ministeriumBis vollstaendig with
  | none => .offen
  | some letzter => nicht (rechtzeitigMitOderOhneVerschiebung letzter heute)

/-! ### Ersatzbestätigung (§ 76) -/

/-- Wo man die Ersatzbestätigung beantragt. -/
inductive Stelle where
  | bildungsdirektion
  | ministerium
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 1 und 2: Wer für das verlorene Zeugnis zuständig ist. `none`: Für ein ausländisches Zeugnis gibt es ohne Hauptwohnsitz in Österreich keine Ersatzbestätigung.
    * @key 10009600/p76/abs1/satz1
    * @key 10009600/p76/abs1/satz2 -/
def ersatzStelle (inlaendischesZeugnis hauptwohnsitzInland : Bool) : Option Stelle :=
  if inlaendischesZeugnis then some .bildungsdirektion else if hauptwohnsitzInland then some .ministerium else none

/-- § 76 Abs 1 Satz 3 und Abs 3: Ist die Ersatzbestätigung auszustellen? `ohneSchuldErgebnislos`: Man hat sich vergeblich um das Zeugnis oder eine Zweitschrift bemüht und ist daran nicht schuld. `erwerbZweifelsfrei`: Es steht zweifelsfrei fest, dass man das Zeugnis erworben hat.
    * @key 10009600/p76/abs1/satz3
    * @key 10009600/p76/abs3/satz1
    * @key 10009600/p76/abs3/satz2 -/
def ersatzAuszustellen (stelle : Option Stelle) (ohneSchuldErgebnislos : Wertung) (erwerbZweifelsfrei : Bool) : Wertung :=
  if stelle.isNone || !erwerbZweifelsfrei then .nein else ohneSchuldErgebnislos

/-- § 75 Abs 5 Satz 1 und § 76 Abs 4: Womit man eine Berechtigung nachweist, etwa für einen Beruf. Den Zugang zum Studium regelt das Universitätsgesetz; er ist hier nicht geprüft. -/
inductive Nachweis where
  | zeugnis
  | nostrifiziertes
  | ersatzbestaetigung
  /-- Ein ausländisches Zeugnis ohne Nostrifikation. -/
  | auslaendisches
  deriving DecidableEq, Repr

/-- § 76 Abs 4, § 75 Abs 5: Gibt dieser Nachweis nach dem SchUG dieselben Berechtigungen wie das österreichische Zeugnis? Beim ausländischen Zeugnis allein ist es `offen`, weil Abkommen gelten können. Die Ersatzbestätigung steht hier für ein österreichisches Zeugnis.
    * @key 10009600/p76/abs4 -/
def gleicheBerechtigung : Nachweis → Wertung
  | .zeugnis | .nostrifiziertes | .ersatzbestaetigung => .ja
  | .auslaendisches => .offen

/-! ### Gebühren (§ 80) -/

/-- Worum es bei der Gebühr geht. -/
inductive Verfahren where
  /-- Eignung von Unterrichtsmitteln (§ 14 Abs 5, § 15). -/
  | unterrichtsmittel
  | externistenpruefung
  | nostrifikation
  | ersatzbestaetigung
  /-- Alle anderen Ansuchen, Bestätigungen, Bescheide und Zeugnisse nach dem SchUG. -/
  | andere
  deriving DecidableEq, Repr

/-- § 80: Befreit dieses Gesetz von Stempelgebühren und Verwaltungsabgaben des Bundes? Ein `false` heißt nicht, dass eine Gebühr anfällt; das steht in anderen Gesetzen.
    * @key 10009600/p80 -/
def gebuehrenfrei (v : Verfahren) : Bool := v == .andere

/-! ### Sätze -/

/-- **Ergebnisse:** Entspricht alles, wird das Zeugnis anerkannt. Fehlt etwas, sind Prüfungen oder Schulbesuche nachzuholen. Ohne Bedarf wird der Antrag abgewiesen. -/
theorem nostrifikation_ergebnisse :
    ergebnis .ja .ganz = .anerkannt ∧ ergebnis .ja .teilweise = .nachErgaenzung ∧ ergebnis .ja .nurBildungshoehe = .eingeschraenktMoeglich ∧
    ergebnis .ja .garNicht = .abgewiesen ∧ ergebnis .offen .ganz = .offen ∧ ergebnis .offen .garNicht = .abgewiesen := by decide

/-- **Mit Einstufungsprüfung nicht nötig:** Wer so in eine Schule aufgenommen werden kann, bekommt keine Nostrifikation, wie gut das Zeugnis auch ist. -/
theorem nicht_noetig_mit_einstufung (w : Wertung) (v : Vergleich) : ergebnis (noetig w true) v = .abgewiesen ∧ noetig w false = w := by
  cases v <;> simp [noetig, ergebnis]

/-- **Unterlagen:** Geburtsurkunde und Schulnachweise immer, dazu der Nachweis des Wohnsitzes oder, bei Österreichern im Ausland, der Staatsbürgerschaft. -/
theorem nostrifikation_unterlagen :
    unterlagen .wohnsitzInland = [.geburtsurkunde, .nachweisWohnsitz, .schulnachweise] ∧
    unterlagen .oesterreicherImAusland = [.geburtsurkunde, .nachweisStaatsbuergerschaft, .schulnachweise] ∧ unterlagen .fremderImAusland = [.geburtsurkunde, .schulnachweise] := by decide

/-- **Vier Monate:** Sind die Unterlagen am 11. Jänner 2027 vollständig, muss das Ministerium bis 11. Mai entscheiden. Vom 31. Oktober 2026 sind es vier Monate bis Sonntag, 28. Februar 2027; ob der Montag noch reicht, ist offen. -/
theorem vier_monate_ministerium :
    ministeriumBis ⟨2027, 1, 11⟩ = some ⟨2027, 5, 11⟩ ∧ ministeriumSaeumig ⟨2027, 1, 11⟩ ⟨2027, 5, 11⟩ = .nein ∧ ministeriumSaeumig ⟨2027, 1, 11⟩ ⟨2027, 5, 12⟩ = .ja ∧
    ministeriumBis ⟨2026, 10, 31⟩ = some ⟨2027, 2, 28⟩ ∧ ministeriumSaeumig ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = .offen ∧
    ministeriumSaeumig ⟨2017, 9, 15⟩ ⟨2018, 6, 1⟩ = .offen ∧ ministeriumBis ⟨2017, 9, 16⟩ = some ⟨2018, 1, 16⟩ := by decide +kernel

/-- **Verlorenes Zeugnis:** Für ein österreichisches ist die Bildungsdirektion zuständig, egal wo man wohnt, für ein ausländisches das Ministerium. Steht der Erwerb nicht zweifelsfrei fest, gibt es keine Bestätigung. -/
theorem ersatzbestaetigung_beispiele :
    ersatzStelle true false = some .bildungsdirektion ∧ ersatzStelle false true = some .ministerium ∧ ersatzStelle false false = none ∧
    ersatzAuszustellen (ersatzStelle true true) .ja true = .ja ∧ ersatzAuszustellen (ersatzStelle true true) .ja false = .nein ∧
    ersatzAuszustellen (ersatzStelle true true) .nein true = .nein ∧ ersatzAuszustellen (ersatzStelle false false) .ja true = .nein ∧ ersatzAuszustellen (ersatzStelle false true) .offen true = .offen := by decide

/-- Nostrifiziertes Zeugnis und Ersatzbestätigung zählen wie das österreichische Zeugnis. -/
theorem nachweise_gleichwertig : gleicheBerechtigung .nostrifiziertes = .ja ∧ gleicheBerechtigung .ersatzbestaetigung = .ja ∧ gleicheBerechtigung .zeugnis = .ja ∧ gleicheBerechtigung .auslaendisches = .offen := by decide

/-- **Gebühren:** Schulzeugnisse und Ansuchen an die Schule sind frei. Für Nostrifikation, Ersatzbestätigung und Externistenprüfung gilt die Befreiung nicht. -/
theorem gebuehrenfrei_ausnahmen :
    gebuehrenfrei .andere = true ∧ gebuehrenfrei .nostrifikation = false ∧ gebuehrenfrei .ersatzbestaetigung = false ∧ gebuehrenfrei .externistenpruefung = false ∧
    gebuehrenfrei .unterrichtsmittel = false := by decide

end AustrianLawLean.SchUG.Nostrifikation
