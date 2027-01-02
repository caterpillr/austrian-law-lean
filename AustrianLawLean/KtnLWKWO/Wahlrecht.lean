import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# K-LWKWO 1991 (Kärnten): Wahlrecht, Wählbarkeit, Wahlvorschläge und Zurücknahme (§§ 2, 17, 31, 33, 34, 37, 38, 41)

Fassung: RIS, Landesrecht in der geltenden Fassung am 2. Jänner 2027, CC BY 4.0. Kärntner Landwirtschaftskammerwahlordnung 1991
(K-LWKWO 1991, Gesetzesnummer `10000145`). Dokumentnummern: § 2 `LKT40002022`, § 17 `LKT40012694`, § 31 `LKT40002051`,
§ 3 `LKT40002023`, § 33 `LKT40010766`, § 34 `LKT40012696`, § 37 `LKT40002057`, § 38 `LKT40010768`, § 41 `LKT40010770`.

## Geltungsbeginn

Die Regeln haben verschiedene Fassungen (RIS-Fassungsgeschichte, Abruf 2. Jänner 2027):
* § 17 (Wahlrecht) und § 34 (Wahlvorschlag) gelten seit 1. Dezember 2018 (`fassung2018`); die frühere Fassung (2012 bis 2018)
  ist nicht gelesen. Die Funktionen antworten für Stichtage und Wahltage davor mit `none`.
* § 33, § 38 und § 41 gelten seit 24. Juni 2016 (`fassung2016`); davor `none`.
* § 2 Abs 1 und § 31 Abs 1 sind seit 5. Dezember 1991 unverändert.

Zitate (wörtlich aus dem RIS):
* **§ 17 Abs 1 Z 1 Eingang** (`LKT40012694`): „folgende physische Personen ohne Unterschied der Staatsbürgerschaft, die am Tag der Wahl das 16. Lebensjahr
  vollendet haben und vom Wahlrecht zum Kärntner Landtag nicht ausgeschlossen wären:“
* **§ 17 Abs 1 Z 1 lit a** (`LKT40012694`): „… sofern das Ausmaß des einzelnen land- und forstwirtschaftlichen Betriebes mindestens ein Hektar beträgt;“
* **§ 17 Abs 1 Z 1 lit c** (`LKT40012694`): „… wenn sie die Land- und Forstwirtschaft auf eigene Rechnung betreiben und das Ausmaß des Betriebes bzw.
  der Grundstücke zwei Hektar übersteigt;“
* **§ 17 Abs 2** (`LKT40012694`): „Ob die Voraussetzungen für das Wahlrecht vorliegen, ist, abgesehen vom Wahlalter, nach dem Stichtag (§ 2 Abs l) zu beurteilen.“
* **§ 2 Abs 1 Satz 3** (`LKT40002022`): „Der Wahltag ist auf einen Sonntag oder einen anderen öffentlichen Ruhetag festzusetzen.“
* **§ 33** (`LKT40010766`): „Wählbar … sind alle nach § 17 Abs. 1 Z l Wahlberechtigten, die am Tag der Wahl das 18. Lebensjahr vollendet haben und ihren Hauptwohnsitz in Kärnten haben.“
* **§ 34 Abs 1** (`LKT40012696`): „Wahlwerbende Parteien haben ihre Wahlvorschläge spätestens am 37. Tag vor dem Wahltag bis 13 Uhr bei der Landeswahlbehörde vorzulegen.“
* **§ 34 Abs 2** (`LKT40012696`): „Der Wahlvorschlag … muss von mindestens 50 Wahlberechtigten unterschrieben sein.“
* **§ 34 Abs 4 Z 2** (`LKT40012696`): „… ein Verzeichnis von höchstens doppelt so vielen Bewerbern, als Mitglieder zu wählen sind, …“
* **§ 34 Abs 6** (`LKT40012696`): „… einen Beitrag … in der Höhe von 240 Euro zu leisten. … Wird der Kostenbeitrag nicht erlegt, so gilt der Wahlvorschlag als nicht eingebracht.“
* **§ 37 Abs 2** (`LKT40002057`): „Weist ein Wahlvorschlag nicht die erforderliche Zahl von Unterschriften nebst den in § 34 Abs. 2 geforderten Daten auf, so gilt er als nicht eingebracht.“
* **§ 38** (`LKT40010768`): „… müssen spätestens am 24. Tag vor dem Wahltag bei der Wahlbehörde (§ 34 Abs l) einlangen.“
* **§ 41 Abs 1 und 2** (`LKT40010770`): „… muß jedoch spätestens am 24. Tag vor dem Wahltag bei der Wahlbehörde (§ 34 Abs l) einlangen …“
* **§ 31 Abs 1** (`LKT40002051`): „… spätestens am dritten Tag vor dem Wahltag mündlich oder schriftlich zu beantragen.“

**Zählweise (Annahmen).** Eine Frist „am N. Tag vor dem Wahltag“ ist das Datum `Wahltag − N Tage`; „bis 13 Uhr“ ist eine Eingabe
(`vor13Uhr`). Das Modell rechnet Tage ohne Werktag-Verschiebung: § 69 Abs 1 bestimmt, dass Sonn- und Ruhetage den Lauf einer Frist
nicht behindern und dass die Behörden für ein Ende auf einem solchen Tag vorsorgen. Die Tage des Postlaufes zählen mit (§ 69 Abs 2).
Das Alter „am Tag der Wahl vollendet“ rechnet das Modell als Geburtstag bis zum Wahltag (Beginn des Geburtstags, § 903 Satz 1 ABGB):
fällt der Geburtstag auf den Tag nach der Wahl, ist das Ergebnis `offen`, ab zwei Tagen danach `nein`.

**Annahmen der Wahlberechtigung.** Die Voraussetzungen nach § 17 Abs 1 Z 1 (außer dem Wahlalter) sind Eingaben, am Stichtag
zu beurteilen (§ 17 Abs 2). Fläche in Quadratmetern (1 Hektar = 10 000 m²). `eigentumM2` ist der eigene Betrieb (lit a), `pachtM2` der gepachtete Betrieb auf eigene Rechnung (lit c). Die übrigen Gründe
(lit b, d bis g) sind zusammen die Eingabe `sonstigeGrundlage`. Juristische Personen (§ 17 Abs 1 Z 2, Abs 3) sind nicht modelliert. Eine Pacht allein ist nur über zwei Hektar hinaus eine Grundlage (lit c); wer anders wirtschaftet, braucht lit a, b oder d bis g.

**Nicht modelliert:** § 2 Abs 3 (Neuwahl ausschreiben), § 10 Abs 5 (die Landeswahlbehörde kann Überschreitungen der Termine der §§ 11, 12, 38, 42, 47 und 71 Abs 2 bei Verkehrsstörungen oder unabweislichen Gründen für zulässig erklären), Ausschluss vom Landtagswahlrecht (Eingabe `nichtAusgeschlossen`), Ausschluss nach § 34 Abs 2 Satz 3, Abs 4 Z 1 und 3, Abs 5, §§ 35 (Abs 3: gilt als nicht eingebracht), 36, 39, 41 Abs 3 (Kostenerstattung), Angehörige in Hofgemeinschaft und
Betriebsübergabe (§ 17 Abs 1 Z 1 lit e und g: in `sonstigeGrundlage`), juristische Personen und ihre Vertretung (§ 17 Abs 1 Z 2, Abs 3, Abs 4 Satz 2),
Wählerverzeichnisse und ihre Berichtigung (§§ 18 bis 29, außer den Fristen in `Fristen.lean`), Wahlkarte-Ausstellung (§§ 30 bis 32, außer der Frist),
Wahlbehörden (§§ 4 bis 10, 13, 15, 16), Wahlzeugen (§ 47), Stimmabgabe und Ermittlung (§§ 42 bis 66, außer den Fristen in `Fristen.lean`), Befragung (§§ 68a bis 68b)
und die Kosten (§ 71, Indexierung durch Verordnung nach § 71 Abs 3: nicht gelesen).

## Rechtsprechung

Eine Titelsuche im RIS (Justiz, Vwgh, Vfgh, Lvwg) ergab keinen Treffer zu dieser Wahlordnung. Nach der Norm „K-LWKWO 1991“ abgefragt (2. Jänner 2027): Vwgh 0, Vfgh 0, Lvwg 8 (Entscheidungen vom Oktober 2016 über die Nichtaufnahme in das Wählerverzeichnis, § 17 und §§ 18 bis 28 genannt). Sie ergingen zur damaligen Fassung. Zu § 17 Abs 1 lit e: Die Hofgemeinschaft ist eng zu verstehen (gemeinsamer Haushalt,
gemeinsamer Wohnsitz oder Auszugshaus im Hofverbund, nach den im Erkenntnis angeführten Erläuterungen; KLVwG-2089/9/2016,
KLVwG-2095/8/2016). Wer bei der Eigenversorgung eines nicht auf Gewinn ausgerichteten Betriebs hilft, arbeitet nicht berufsmäßig mit,
und Grundbesitz der kammerzugehörigen Person allein gibt Angehörigen kein Wahlrecht (KLVwG-2090/7/2016, KLVwG-2100/8/2016). Ob jemand
unter lit b oder d bis g fällt, ist im Modell eine Eingabe; diese Merkmale sind dort nicht zerlegt.

## Frühjahr 2020

Die Hemmung durch COVID-19-VwBG (§§ 1, 2, 6) und 1. COVID-19-JuBG (§§ 1, 2) betrifft Fristen, die in der Zeit vom 22. März bis
30. April 2020 laufen oder enden. Das Modell rechnet die Hemmung nicht. Stattdessen antwortet jede Funktion mit `none`, wenn ihr Anker
(Stichtag, Wahltag, Zustellung) zwischen dem 1. Februar und dem 30. Juni 2020 liegt (`gilt`): So fällt keine Frist, die in den Zeitraum
reichen kann, in eine Rechnung ohne Hemmung. Wahlen mit einem Anker in diesem Zeitraum sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 17, 31, 33, 34, 37, 38, 41 K-LWKWO 1991 (Wahlrecht, Wählbarkeit, Wahlvorschläge) | `ktn_flaeche_grenze_paechter`, `ktn_wahlvorschlag_frist_grenze`, `ktn_wahlberechtigt_ausgeschlossen`

namespace AustrianLawLean.KtnLWKWO.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Anzahl der zu wählenden Mitglieder der Vollversammlung (§ 3: „In die Vollversammlung der Landwirtschaftskammer werden 36 Mitglieder gewählt.“). -/
def mitglieder : Nat := 36

/-- Erster Tag der geltenden Fassung von § 17 und § 34 (1. Dezember 2018, `LKT40012694`, `LKT40012696`). -/
def fassung2018 : Datum := ⟨2018, 12, 1⟩

/-- Erster Tag der geltenden Fassung von § 33, § 38 und § 41 (24. Juni 2016, `LKT40010768`, `LKT40010770`). -/
def fassung2016 : Datum := ⟨2016, 6, 24⟩

/-- Gilt eine Fassung, die am Tag `beginn` in Kraft trat, am Tag `t`? Anker vor 2000 und vom 1. Februar bis 30. Juni 2020 sind
`none` (Frühjahr 2020, siehe Dateikopf). -/
def gilt (beginn t : Datum) : Bool :=
  decide (2000 ≤ t.jahr) && !(Datum.le ⟨2020, 2, 1⟩ t && Datum.le t ⟨2020, 6, 30⟩) && Datum.le beginn t

/-- Das `n`-te Lebensjahr ist am Tag `wahltag` vollendet: `ja`, wenn der Geburtstag bis zum Wahltag liegt; `offen`, wenn er auf den
Tag nach der Wahl fällt (Lesart ‚vollendet mit Ablauf des Vortags des Geburtstags‘); sonst `nein`. -/
def alterErreicht (geburt wahltag : Datum) (n : Nat) : Wertung :=
  if Datum.vollendetAmAnfang geburt wahltag n then .ja
  else if Datum.vollendetBisAblauf geburt wahltag n then .offen
  else .nein

/-- Grundlage nach § 17 Abs 1 Z 1 lit a und c, am Stichtag beurteilt. `eigentumM2`: Betrieb, dessen Eigentümer die Person ist (Grundstücke nach lit b nur über `sonstigeGrundlage`)
(lit a: ‚mindestens ein Hektar‘, `10000 ≤ m²`). `pachtM2`: Betrieb, den die Person als Pächter oder Fruchtnießer auf eigene Rechnung
führt (lit c: ‚übersteigt zwei Hektar‘, `20000 < m²`; 0, wenn nicht auf eigene Rechnung). Die Flächen sind getrennte Betriebe, die Grundlagen
werden oder-verknüpft. `sonstigeGrundlage` fasst die übrigen Gründe (lit b, d bis g) als Tatsache zusammen. -/
def grundlageAmStichtag (eigentumM2 pachtM2 : Nat) (sonstigeGrundlage : Bool) : Bool :=
  sonstigeGrundlage || decide (10000 ≤ eigentumM2) || decide (20000 < pachtM2)

/-- Wahlberechtigt nach § 17 Abs 1 Z 1 für eine natürliche Person: die Voraussetzungen am Stichtag (§ 17 Abs 2) und das 16. Lebensjahr am
Wahltag (`alterErreicht`). `nichtAusgeschlossen` (Tatsache, Pflichtfeld): die Person ist nicht vom Wahlrecht zum Kärntner Landtag
ausgeschlossen (§ 17 Abs 1 Z 1 Eingang: „… vom Wahlrecht zum Kärntner Landtag nicht ausgeschlossen wären“); Staatsangehörigkeit ist
nach dem Text kein Hindernis. `none` vor der Fassung von 2018 (Stichtag). -/
def wahlberechtigtNatuerlich (geburt stichtag wahltag : Datum) (nichtAusgeschlossen : Bool) (eigentumM2 pachtM2 : Nat)
    (sonstigeGrundlage : Bool) : Option Wertung :=
  if !gilt fassung2018 stichtag then none
  else some (if !nichtAusgeschlossen || !grundlageAmStichtag eigentumM2 pachtM2 sonstigeGrundlage then .nein
    else alterErreicht geburt wahltag 16)

/-- Wählbar nach § 33 für eine natürliche Person, die nach § 17 Abs 1 Z 1 wahlberechtigt ist (`wahlberechtigtAmStichtag`, Eingabe:
nicht vom Landtagswahlrecht ausgeschlossen und Grundlage am Stichtag erfüllt): das 18. Lebensjahr am Wahltag (`alterErreicht`) und ein Hauptwohnsitz in Kärnten. -/
def waehlbar (geburt wahltag : Datum) (wahlberechtigtAmStichtag hauptwohnsitzKaernten : Bool) : Option Wertung :=
  if !gilt fassung2016 wahltag then none
  else some (if !wahlberechtigtAmStichtag || !hauptwohnsitzKaernten then .nein else alterErreicht geburt wahltag 18)

/-- § 2 Abs 1 Satz 3: Der Wahltag ist ein Sonntag oder ein anderer öffentlicher Ruhetag (`feiertag`, Tatsache: Pflichtfeld). -/
def wahltagZulaessig (wahltag : Datum) (feiertag : Bool) : Bool := decide (Datum.wochentag wahltag = 6) || feiertag

/-- § 34 Abs 1: der Wahlvorschlag muss spätestens am 37. Tag vor dem Wahltag bis 13 Uhr einlangen. `vor13Uhr` ist die Tatsache
der Uhrzeit des Einlangens (nur am 37. Tag von Belang; Pflichtfeld). `none` vor der Fassung von 2018. -/
def wahlvorschlagRechtzeitig (wahltag eingang : Datum) (vor13Uhr : Bool) : Option Bool :=
  if !gilt fassung2018 wahltag then none
  else some (decide (eingang.toTag < wahltag.toTag - 37)
    || (decide (eingang.toTag = wahltag.toTag - 37) && vor13Uhr))

/-- § 34 Abs 2: mindestens 50 Unterschriften von Wahlberechtigten (`n` gültige Unterschriften mit den Angaben des Satzes 2). -/
def unterschriftenAusreichend (n : Nat) : Bool := decide (50 ≤ n)

/-- § 34 Abs 4 Z 2: die Parteiliste enthält höchstens doppelt so viele Bewerber, als Mitglieder zu wählen sind (`bewerber`). -/
def listeZulaessig (bewerber : Nat) : Bool := decide (bewerber ≤ 2 * mitglieder)

/-- § 34 Abs 6: der Kostenbeitrag von 240 Euro, in Cent. -/
def kostenbeitragCent : Nat := 24000

/-- Ein Wahlvorschlag gilt als eingebracht, wenn er rechtzeitig einlangt (§ 34 Abs 1), genug Unterschriften hat (§ 37 Abs 2) und der
Kostenbeitrag erlegt ist (§ 34 Abs 6 letzter Satz). Zu viele Bewerber machen ihn nicht ungültig: § 40 Abs 1 streicht die überzähligen
(`listeZulaessig` beschreibt nur die Obergrenze der Liste). `none` vor der Fassung von 2018. -/
def wahlvorschlagEingebracht (wahltag eingang : Datum) (vor13Uhr : Bool) (unterschriften : Nat) (kostenBezahlt : Bool) :
    Option Bool :=
  match wahlvorschlagRechtzeitig wahltag eingang vor13Uhr with
  | none => none
  | some rechtzeitig => some (rechtzeitig && unterschriftenAusreichend unterschriften && kostenBezahlt)

/-- § 38: Ergänzungsvorschläge müssen spätestens am 24. Tag vor dem Wahltag einlangen. `none` vor der Fassung von 2016. `some false` gilt vorbehaltlich § 10 Abs 5:
Die Landeswahlbehörde kann eine Überschreitung für zulässig erklären. -/
def ergaenzungRechtzeitig (wahltag eingang : Datum) : Option Bool :=
  if !gilt fassung2016 wahltag then none else some (decide (eingang.toTag ≤ wahltag.toTag - 24))

/-- § 41 Abs 1 und 2: Die Zurücknahme eines Wahlvorschlages (schriftliche Erklärung nach Abs 1 oder Verzicht nach Abs 2; das Erfordernis der Unterschriften der halben Unterzeichner nach Abs 1 ist hier nicht geprüft) muss spätestens am 24. Tag vor dem Wahltag
einlangen. `none` vor der Fassung von 2016. -/
def zurueckziehungRechtzeitig (wahltag eingang : Datum) : Option Bool :=
  if !gilt fassung2016 wahltag then none else some (decide (eingang.toTag ≤ wahltag.toTag - 24))

/-- § 31 Abs 1: Die Wahlkarte ist spätestens am dritten Tag vor dem Wahltag zu beantragen (seit 1991; Wahltage vor 2000 `none`). -/
def wahlkarteRechtzeitig (wahltag antrag : Datum) : Option Bool :=
  if !gilt ⟨2000, 1, 1⟩ wahltag then none else some (decide (antrag.toTag ≤ wahltag.toTag - 3))

/-! ## Beispiele und Grenzen -/

theorem ktn_flaeche_grenze_eigentuemer :
    grundlageAmStichtag 10000 0 false = true ∧ grundlageAmStichtag 9999 0 false = false := by decide

theorem ktn_flaeche_grenze_paechter :
    grundlageAmStichtag 0 20000 false = false ∧ grundlageAmStichtag 0 20001 false = true := by decide

theorem ktn_wahlberechtigt_beispiel :
    wahlberechtigtNatuerlich ⟨2000, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 4, 25⟩ true 10000 0 false = some .ja := by decide

theorem ktn_wahlberechtigt_ausgeschlossen :
    wahlberechtigtNatuerlich ⟨2000, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 4, 25⟩ true 50000 0 false = some .ja
    ∧ wahlberechtigtNatuerlich ⟨2000, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 4, 25⟩ false 50000 0 false = some .nein := by decide

theorem ktn_wahlvorschlag_frist_grenze :
    wahlvorschlagRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 3, 19⟩ true = some true
    ∧ wahlvorschlagRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 3, 19⟩ false = some false
    ∧ wahlvorschlagRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 3, 18⟩ false = some true
    ∧ wahlvorschlagRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 3, 20⟩ true = some false := by decide

theorem ktn_wahlvorschlag_vor_fassung :
    wahlvorschlagRechtzeitig ⟨2018, 11, 30⟩ ⟨2018, 10, 1⟩ true = none := by decide

theorem ktn_unterschriften_grenze : unterschriftenAusreichend 49 = false ∧ unterschriftenAusreichend 50 = true := by decide

theorem ktn_liste_grenze : listeZulaessig 72 = true ∧ listeZulaessig 73 = false := by decide

theorem ktn_ergaenzung_frist_grenze :
    ergaenzungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 1⟩ = some true
    ∧ ergaenzungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 2⟩ = some false := by decide

theorem ktn_zurueckziehung_frist_grenze :
    zurueckziehungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 1⟩ = some true
    ∧ zurueckziehungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 2⟩ = some false := by decide

theorem ktn_wahlkarte_frist_grenze :
    wahlkarteRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 22⟩ = some true ∧ wahlkarteRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 23⟩ = some false := by decide

/-- Beispiel: 18 Jahre am Wahltag, Wahlrecht und Hauptwohnsitz: wählbar; ohne Hauptwohnsitz nicht. -/
example : waehlbar ⟨2009, 4, 25⟩ ⟨2027, 4, 25⟩ true true = some .ja ∧
    waehlbar ⟨2009, 4, 25⟩ ⟨2027, 4, 25⟩ true false = some .nein := by decide +kernel

/-- Beispiel: Sonntag, 25. April 2027, ist ein zulässiger Wahltag, Montag ohne Feiertag nicht. -/
example : wahltagZulaessig ⟨2027, 4, 25⟩ false = true ∧ wahltagZulaessig ⟨2027, 4, 26⟩ false = false := by decide +kernel

/-- Beispiel: am 37. Tag vor 13 Uhr mit 50 Unterschriften und Kostenbeitrag eingebracht, ohne Beitrag nicht. -/
example : wahlvorschlagEingebracht ⟨2027, 4, 25⟩ ⟨2027, 3, 19⟩ true 50 true = some true ∧
    wahlvorschlagEingebracht ⟨2027, 4, 25⟩ ⟨2027, 3, 19⟩ true 50 false = some false := by decide +kernel

end AustrianLawLean.KtnLWKWO.Wahlrecht
