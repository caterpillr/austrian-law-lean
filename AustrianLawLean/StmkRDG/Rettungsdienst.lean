import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Rettungsdienstgesetz: Vertragsgenehmigung mit Fiktion, Rettungsbeitrag und Aufteilung, Strafrahmen (§ 3, § 4, § 11, § 16 StRDG)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 22. Dezember 2026 (abgefragt am 22. Dezember 2026), CC BY 4.0.
Steiermärkisches Rettungsdienstgesetz, LGBl. Nr. 20/1990, zuletzt geändert durch LGBl. Nr. 19/2026 (Gesetzesnummer `20000433`).
Dokumentnummern (Landesnummern, NOR): § 2 `LST40006987`, § 3 `LST40006988`, § 4 `LST40006989`, § 11 `LST40033821`, § 16 `LST40011185`, § 18 `LST40035701`.

**Geltung:** Die Antworten gelten für Sachverhalte ab dem 1. Jänner 2025; davor nicht erfasst. § 11 Abs 1 in der verwendeten Fassung
(LGBl. Nr. 164/2024) ‚tritt mit 1. Jänner 2025 in Kraft‘ (§ 18 Abs 9); §§ 3 und 4 gelten in ihrer Fassung seit 1. Juli 2009 (§ 18 Abs 6),
§ 16 Abs 1 seit 1. Jänner 2014 (§ 18 Abs 7).

Zitate:
* **§ 3 Abs 2 Z 1 und 4 Steiermärkisches Rettungsdienstgesetz (Auszug):** „Voraussetzungen für die Anerkennung als Organisation des
  allgemeinen Rettungsdienstes sind insbesondere: 1. Sitz in der Steiermark; […] 4. die Tätigkeit darf nicht auf Gewinn berechnet sein;
  […]“
* **§ 4 Abs 2 Steiermärkisches Rettungsdienstgesetz (Auszug):** „Verträge nach Abs. 1 haben jedenfalls Bestimmungen zu enthalten über: 1.
  die Aufgaben der Organisation (§ 2); 2. die Standorte der Einsatzkräfte und der ihnen zugeordneten Einsatzmittel innerhalb des Bereiches
  (§ 3 Abs. 2 Z 3), für den die Organisation des allgemeinen Rettungsdienstes anerkannt wurde; 3. die Dauer des Vertragsverhältnisses; 4.
  die regionale Aufteilung des Rettungsbeitrages der Gemeinde; 5. die Verpflichtung der Organisation, den Rettungsdienst im gesamten Gebiet
  der Gemeinde gegenüber jedermann zu erbringen.“
* **§ 4 Abs 3 Steiermärkisches Rettungsdienstgesetz:** „Die Verträge bedürfen zu ihrer Rechtswirksamkeit der Genehmigung durch die
  Landesregierung. Die Genehmigung gilt als erteilt, wenn die Landesregierung nicht binnen sechs Monaten, gerechnet vom Zeitpunkt der Vorlage,
  die Genehmigung schriftlich versagt. Die Genehmigung ist zu versagen, wenn der Vertrag den Bestimmungen des Abs. 2 nicht entspricht oder
  sonst die Erfüllung der Aufgaben des allgemeinen Rettungsdienstes offensichtlich nicht zu gewährleisten vermag.“
* **§ 11 Abs 1 Steiermärkisches Rettungsdienstgesetz (Auszug):** „Die Gemeinden haben für die Besorgung der Aufgaben des allgemeinen
  Rettungsdienstes einen jährlichen Rettungsbeitrag je Einwohner zu entrichten. Der Rettungsbeitrag beträgt ab 01. Jänner 2025 12,00 Euro.
  Dieser Betrag wird jährlich gemäß Verbraucherpreisindex – VPI angepasst.“
* **§ 11 Abs 3 Steiermärkisches Rettungsdienstgesetz:** „Der von jeder Gemeinde jährlich aufzubringende Anteil am Gesamtrettungsbeitrag der
  Gemeinden ist zu 85 % an die von ihr vertraglich verpflichtete allgemeine Rettungsorganisation bzw. an die Freiwillige Feuerwehr (§ 2
  Abs. 2) zu leisten. 15 % dieses Betrages sind an jenen Rechtsträger zu leisten, mit dem das Land einen Vertrag über die Leistung des
  bodengebundenen Notarztrettungsdienstes geschlossen hat. Diese Beträge sind je zur Hälfte zum 1. April und 1. September zur Zahlung
  fällig.“
* **§ 16 Abs 1 Steiermärkisches Rettungsdienstgesetz (Satz nach der Aufzählung):** „Wer eine derartige Verwaltungsübertretung begeht, ist von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 3634 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Nicht gelesen und nicht zitiert: die Materialien zu den
Novellen (LGBl. Nr. 164/2024, Nr. 68/2025, Nr. 19/2026) und die Verträge und Verordnungen nach diesem Gesetz.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS mit der Norm ‚RettungsdienstG Stmk‘ (Vwgh, Lvwg). Zu § 3 Abs 2:

* VwGH 26. 3. 1998, 96/11/0125 (ECLI:AT:VWGH:1998:1996110125.X02), und 22. 4. 2008, 2006/11/0111: Die Anerkennung kommt nur in
  Betracht, wenn alle Voraussetzungen des § 3 Abs 2 vorliegen. `sitzUndGewinnverbot` prüft nur zwei notwendige davon; `true` heißt
  nicht, dass anzuerkennen ist.
* VwGH 24. 7. 2013, 2011/11/0164 (ECLI:AT:VWGH:2013:2011110164.X02): keine Bedenken gegen das Sitzerfordernis der Z 1.

* VwGH 27. 3. 2008, 2005/11/0077 (ECLI:AT:VWGH:2008:2005110077.X02), zu § 25 Wr LeichenbestattungsG 2004: »Die Genehmigungsfiktion des Abs. 6 gilt also nicht umfassend.« Der
  Rechtssatz betrifft ein anders gebautes Gesetz; für § 4 Abs 3 wäre er nur eine **Analogie** und entscheidet die offene Frage nicht.

Unter den angesehenen Vwgh-Rechtssätzen ist keiner zur Genehmigungsfiktion des § 4 Abs 3. Das LVwG Steiermark führt zum Gesetz eine
Entscheidung (LVwG 41.9-1643/2017, Zivildienst), nicht zu den modellierten Regeln.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Die Genehmigung gilt nach sechs Monaten als erteilt, wenn nicht schriftlich versagt wurde (`fiktion_nach_sechs_monaten`,
  `fiktion_fristende_wochenende`):** Die
  Fiktion knüpft an die fehlende schriftliche Versagung. Die Frist wird ab dem Tag der Vorlage in Monaten gezählt; fällt ihr Ende auf
  einen freien Tag, rechnet das Modell es nach § 33 Abs 2 AVG und nach Art 5 EuFrÜb und antwortet zwischen den Enden offen. Abs 3 Satz 3 ordnet die Versagung an, wenn der Vertrag den Vorgaben des Abs 2
  nicht entspricht oder die Erfüllung der Aufgaben offensichtlich nicht zu gewährleisten vermag. Satz 2 nimmt diese Fälle von der
  Fiktion nicht aus; ob sie auch dann eintritt, sagt der Text nicht ausdrücklich, das Modell antwortet offen
  (`fiktion_bei_mangel_offen`).
* **Rettungsbeitrag (`beitrag_wortlaut`):** 12,00 Euro je Einwohner ab 1. Jänner 2025; der Betrag wird jährlich nach dem
  Verbraucherpreisindex angepasst. Der heute geltende Betrag steht nicht im Gesetz und ist hier nicht angegeben.
* **Die Geldstrafe ist nur nach oben begrenzt (`stmk_strafrahmen_grenzen`):** „bis zu 3634 Euro“; die Tatbestände nach § 16 Abs 1 sind fünf
  Alternativen (`jede_alternative_allein`).

## Nicht modelliert

* Das Verschulden (§ 5 VStG): § 16 Abs 1 ist nur als objektiver Tatbestand modelliert.
* Die Verschiebung der Zahlungstermine 1. April und 1. September (§ 11 Abs 3), wenn sie auf einen Samstag, Sonntag oder Feiertag fallen.
* **§ 1, § 2 (Aufgaben der Gemeinde, Kooperationsverträge, Dienstvorschriften, Ausbildung):** Organisationspflichten ohne Zahl oder Frist.
* **§ 3 Abs 2 Z 2, 3, 5 bis 9 und Abs 3 (weitere Voraussetzungen, Bedingungen mit Frist, Widerruf):** Die Aufzählung ist „insbesondere“, also nicht
  erschöpfend; nur Z 1 und Z 4 sind modelliert. Die übrigen Voraussetzungen sind Wertungen oder Tatsachen, die dem Modell fehlen.
* **§ 3 Abs 5:** Das Österreichische Rote Kreuz, Landesverband Steiermark, gilt kraft Gesetzes als anerkannt; `sitzUndGewinnverbot` ist auf
  diesen Landesverband nicht anzuwenden.
* **§ 5 bis § 10 (Bergrettung und besondere Rettungsdienste, Anerkennung und Verträge):** Die Verträge und Anerkennungen folgen den §§ 3 und 4
  sinngemäß; nicht eigens modelliert.
* **§ 4 Abs 2 Z 1 bis 5 (Vertragsinhalt) und Abs 3 Satz 3 (Versagungspflicht):** Die Versagung ist nicht als Funktion gemodelt; ob einer
  der beiden Gründe vorliegt, ist eine Wertung der Eingabe (`keinVersagungsgrund`). Nur die Fiktion ist gemodelt.
* **Frist des § 4 Abs 3 („binnen sechs Monaten, gerechnet vom Zeitpunkt der Vorlage“):** Die Zählweise (Tag der Vorlage nicht
  mitgerechnet, Ende am Tag mit gleicher Zahl) und ein Fristende auf einem freien Tag sind im Text nicht geregelt. Das Modell wendet § 33
  Abs 2 AVG und Art 5 EuFrÜb an (Lesart) und antwortet offen, wo sie auseinandergehen; Zustellung der Versagung nimmt es als Tag der
  Eingabe.
* **§ 11 Abs 4 (Antrag auf Entscheidung der Landesregierung innerhalb von sechs Wochen ab Zustellung):** Fristende nicht modelliert.
* **§ 11 Abs 2 und 5 (Landesleistung, Einwohnerzahl nach Statistik Austria):** Der Gesamtbeitrag des Landes entspricht dem Gesamtbetrag der
  Gemeinden; die Volkszahl ist Eingabe.
* **§ 12 bis § 15 (Aufsicht, Verständigungs- und Duldungspflicht, Wirkungsbereich):** Keine Zahl oder Frist im Modell; die Duldung ist eine
  Pflicht ohne eigene Rechtsfolge.
* **§ 16 Abs 1 (Tatbestände: Verständigung, Duldung, Alarmierung, Missbrauch, Bezeichnung):** Die Tatbestände sind hier als fünf Eingaben
  geführt; ob ein Verhalten „mutwillig“ oder „geeignet“ ist, ist eine Wertung.
* **§ 16a (Übergangsbestimmungen zur Novelle 2009):** Vor der Novelle anerkannte Organisationen gelten als anerkannt (mit Nachweispflicht
  bis Ende 2010); nicht modelliert. **§ 18 (Inkrafttreten der Novellen):** nur geschichtlich; nicht modelliert.
  § 18 Abs 11 nennt den Außerkrafttretenszeitpunkt des § 12 Abs 4 (27. Februar 2026); der Abs 4 ist im Modell nicht gelesen.
-/
-- Modultabelle: §§ 3, 4, 11, 16 StRDG | `genehmigungFiktiv`, `fiktion_fristende_wochenende`, `fiktion_bei_mangel_offen`, `stmk_strafrahmen_grenzen`, `jede_alternative_allein`

namespace AustrianLawLean.StmkRDG.Rettungsdienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ab diesem Tag gilt § 11 Abs 1 in der verwendeten Fassung LGBl. Nr. 164/2024 (§ 18 Abs 9); §§ 3, 4 und 16 gelten in ihrer Fassung schon früher. -/
def geltungsbeginn : Datum := ⟨2025, 1, 1⟩

/-- Die einzige Stelle, an der der Geltungsbeginn wirkt: Für einen Sachverhalt vor `geltungsbeginn` gibt es keine Antwort. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-- § 4 Abs 3 Satz 2: das Ende der ‚sechs Monate, gerechnet vom Zeitpunkt der Vorlage‘. Fällt der rechnerische Tag auf einen freien Tag,
rücken § 33 Abs 2 AVG und Art 5 EuFrÜb das Ende; gehen beide auseinander (Karfreitag, 24. Dezember), ist es ein `Ende` zwischen zwei
Tagen. -/
def versagungsfristEnde (vorlage : Datum) : Ende :=
  endeAvgOderArt5 (vorlage.plusMonate 6)

/-- § 4 Abs 3 Steiermärkisches Rettungsdienstgesetz, Satz 2: die Genehmigung gilt als erteilt, wenn die Landesregierung nicht binnen sechs
Monaten ab Vorlage schriftlich versagt. `vorlage`: Tag der Vorlage; `pruefung`: Tag, an dem gefragt wird; `versagtAm`: Tag der
schriftlichen Versagung (`none`: keine). `keinVersagungsgrund` ist die Wertung, ob keiner der beiden Gründe des Satzes 3 vorliegt (der
Vertrag entspricht dem Abs 2 und vermag die Aufgaben nicht offensichtlich nicht zu gewährleisten). Müsste die Behörde versagen, ist
`offen`, ob die Fiktion trotzdem eintritt: Satz 2 macht keine Ausnahme, Satz 3 ordnet die Versagung an. `nein` heißt: (noch) keine
fingierte Genehmigung. Eine Versagung nach dem Fristende hindert die Fiktion nicht; eine vor der Vorlage ist eine unmögliche Eingabe
(`none`). Geltung: nach dem Tag der Vorlage. -/
def genehmigungFiktiv (vorlage pruefung : Datum) (versagtAm : Option Datum) (keinVersagungsgrund : Wertung) : Option Wertung :=
  if versagtAm.any (fun v => Datum.lt v vorlage) then none
  else geltend vorlage <|
    let e := versagungsfristEnde vorlage
    if pruefung.toTag ≤ e.frueh then .nein
    else if versagtAm.any (fun v => decide (v.toTag ≤ e.frueh)) then .nein
    else if versagtAm.any (fun v => decide (v.toTag ≤ e.spaet)) then .offen
    else if pruefung.toTag ≤ e.spaet then .offen
    else if keinVersagungsgrund = .ja then .ja else .offen

/-- Fiktion nach sechs Monaten (Vorlage am 2. März 2026, Ende am Mittwoch 2. September 2026): am Ende noch nicht, am Tag danach ja. -/
theorem fiktion_nach_sechs_monaten :
    genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ none .ja = some .nein ∧
      genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ none .ja = some .ja := by decide +kernel

/-- Vorlage am 31. August 2025: rechnerisches Ende Samstag, 28. Februar 2026; die Versagung am Montag, 2. März 2026, ist rechtzeitig. Am
1. März 2026 ist die Frist noch nicht abgelaufen. -/
theorem fiktion_fristende_wochenende :
    genehmigungFiktiv ⟨2025, 8, 31⟩ ⟨2026, 3, 1⟩ none .ja = some .nein ∧
      genehmigungFiktiv ⟨2025, 8, 31⟩ ⟨2026, 3, 2⟩ none .ja = some .nein ∧
      genehmigungFiktiv ⟨2025, 8, 31⟩ ⟨2026, 3, 3⟩ none .ja = some .ja ∧
      genehmigungFiktiv ⟨2025, 8, 31⟩ ⟨2026, 3, 3⟩ (some ⟨2026, 3, 2⟩) .ja = some .nein := by decide +kernel

/-- Fristende am 24. Dezember 2026: § 33 Abs 2 AVG rückt auf den 28. Dezember, Art 5 EuFrÜb nicht; dazwischen offen, danach ja. -/
theorem fiktion_zwischen_den_enden :
    genehmigungFiktiv ⟨2026, 6, 24⟩ ⟨2026, 12, 24⟩ none .ja = some .nein ∧
      genehmigungFiktiv ⟨2026, 6, 24⟩ ⟨2026, 12, 28⟩ none .ja = some .offen ∧
      genehmigungFiktiv ⟨2026, 6, 24⟩ ⟨2026, 12, 29⟩ none .ja = some .ja ∧
      genehmigungFiktiv ⟨2026, 6, 24⟩ ⟨2026, 12, 29⟩ (some ⟨2026, 12, 28⟩) .ja = some .offen := by decide +kernel

/-- Liegt ein Versagungsgrund nach Satz 3 vor, lässt das Modell die Frage offen. -/
theorem fiktion_bei_mangel_offen :
    genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ none .nein = some .offen := by decide +kernel

/-- Eine rechtzeitige schriftliche Versagung verhindert die Fiktion, auch lange nach Ablauf der sechs Monate; eine verspätete nicht; eine
Versagung vor der Vorlage ist unmöglich. -/
theorem versagung_verhindert_fiktion :
    genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2027, 6, 1⟩ (some ⟨2026, 9, 2⟩) .ja = some .nein ∧
      genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2027, 6, 1⟩ (some ⟨2026, 9, 3⟩) .ja = some .ja ∧
      genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2027, 6, 1⟩ (some ⟨2026, 3, 1⟩) .ja = none := by decide +kernel

/-- Geltungsbeginn, beide Seiten (Tag der Vorlage). -/
theorem stmkrdg_geltungsbeginn_grenze :
    genehmigungFiktiv ⟨2024, 12, 31⟩ ⟨2026, 1, 1⟩ none .ja = none ∧
      genehmigungFiktiv ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ none .ja = some .ja := by decide +kernel

/-- § 11 Abs 1 Steiermärkisches Rettungsdienstgesetz: Rettungsbeitrag je Einwohner ab 1. Jänner 2025, in Cent (12,00 Euro = 1 200 Cent),
vor der jährlichen VPI-Anpassung. Die angepassten Beträge sind Eingabe. -/
def rettungsbeitragCent2025 : Nat := 1200

/-- Rettungsbeitrag der Gemeinde, gegeben die Einwohnerzahl (Volkszahl nach § 11 Abs 5 als Eingabe) und den jeweils gültigen Betrag. -/
def gemeindeBeitragCent (tag : Datum) (einwohner betragProEinwohner : Nat) : Option Nat :=
  geltend tag (einwohner * betragProEinwohner)

/-- Beispiel: 10 000 Einwohner zu 12,00 Euro ergeben 120 000,00 Euro. -/
example : gemeindeBeitragCent ⟨2025, 6, 1⟩ 10000 rettungsbeitragCent2025 = some 12000000 := by decide

/-- Ausgewiesen (`rfl`): der Wortlaut nennt 12,00 Euro ab 1. Jänner 2025 als Ausgangswert; der Satz hält nur die Konstante fest. -/
theorem beitrag_wortlaut : rettungsbeitragCent2025 = 1200 := rfl

/-- § 11 Abs 3 Steiermärkisches Rettungsdienstgesetz: Fälligkeit „je zur Hälfte“ am 1. April und 1. September. Lesart: Die erste Rate
ist abgerundet, die zweite trägt den Rest, so dass bei ungeradem Cent-Betrag kein Cent verloren geht; der Wortlaut sagt dazu nichts. -/
def halbjahresraten (tag : Datum) (betragCent : Nat) : Option (Nat × Nat) :=
  geltend tag (betragCent / 2, betragCent - betragCent / 2)

/-- Ausgewiesen (eigene Rundungsregel): die beiden Raten ergeben den ganzen Betrag. -/
theorem stmk_raten_summe (tag : Datum) (b : Nat) (r : Nat × Nat) (h : halbjahresraten tag b = some r) : r.1 + r.2 = b := by
  unfold halbjahresraten geltend at h
  split at h
  · injection h with h
    subst h
    simp
    omega
  · cases h

/-- Ausgewiesen (eigene Rundungsregel): die zweite Rate ist nie kleiner als die erste. -/
theorem raten_reihenfolge (tag : Datum) (b : Nat) (r : Nat × Nat) (h : halbjahresraten tag b = some r) : r.1 ≤ r.2 := by
  unfold halbjahresraten geltend at h
  split at h
  · injection h with h
    subst h
    simp
    omega
  · cases h

/-- § 11 Abs 3 Steiermärkisches Rettungsdienstgesetz: 85 v.H. an die allgemeine Rettungsorganisation, 15 v.H. an den Notarzt-Rechtsträger.
In Cent gerechnet über Prozent; das Modell rundet bei nicht durch hundert teilbaren Beträgen ab (Lesart). -/
def anteilOrganisationCent (tag : Datum) (betragCent : Nat) : Option Nat :=
  geltend tag (betragCent * 85 / 100)

def anteilNotarztCent (tag : Datum) (betragCent : Nat) : Option Nat :=
  geltend tag (betragCent * 15 / 100)

example : (600 : Nat) + 601 = 1201 := stmk_raten_summe ⟨2025, 6, 1⟩ 1201 (600, 601) (by decide)
example : (600 : Nat) ≤ 601 := raten_reihenfolge ⟨2025, 6, 1⟩ 1201 (600, 601) (by decide)

/-- Satz: Bei einem durch hundert teilbaren Betrag ergeben 85 und 15 v.H. ab dem Geltungsbeginn genau den ganzen Betrag (ohne
Rundung). -/
theorem anteile_exakt (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (b : Nat) (h : b % 100 = 0) :
    ∃ o n, anteilOrganisationCent tag b = some o ∧ anteilNotarztCent tag b = some n ∧ o + n = b := by
  refine ⟨b * 85 / 100, b * 15 / 100, ?_, ?_, by omega⟩ <;> simp [anteilOrganisationCent, anteilNotarztCent, geltend, hg]

example : ∃ o n, anteilOrganisationCent ⟨2025, 6, 1⟩ 2000 = some o ∧ anteilNotarztCent ⟨2025, 6, 1⟩ 2000 = some n ∧ o + n = 2000 :=
  anteile_exakt _ (by decide) _ rfl

/-- Beispiel: 1 200 Cent ergeben 1 020 Cent für die Organisation und 180 Cent für den Notarzt-Rechtsträger. -/
example : anteilOrganisationCent ⟨2025, 6, 1⟩ 1200 = some 1020 ∧ anteilNotarztCent ⟨2025, 6, 1⟩ 1200 = some 180 := by decide

/-- § 16 Abs 1 Steiermärkisches Rettungsdienstgesetz: Geldstrafe bis 3 634 Euro, in Cent 363 400 (nur eine Obergrenze). -/
def geldstrafeMaxCent : Nat := 363400

/-- Die Geldstrafe ist nach oben begrenzt; eine Untergrenze nennt die Vorschrift nicht. -/
def geldstrafeHoechstens (tag : Datum) (cent : Nat) : Option Bool :=
  geltend tag (cent ≤ geldstrafeMaxCent)

/-- Grenze: 363 400 Cent zulässig, 363 401 nicht. -/
theorem stmk_strafrahmen_grenzen :
    geldstrafeHoechstens ⟨2025, 6, 1⟩ 363400 = some true ∧ geldstrafeHoechstens ⟨2025, 6, 1⟩ 363401 = some false := by decide

/-- § 16 Abs 1 Steiermärkisches Rettungsdienstgesetz: die fünf Tatbestände der Verwaltungsübertretung (Verständigungspflicht § 13,
Duldungspflicht § 14, mutwillige Alarmierung, Missbrauch oder Beschädigung von Gerät, unbefugte Bezeichnung). Jede Eingabe ist eine Tatsache. -/
structure Verstoss where
  verstaendigungNichtErfuellt : Bool
  duldungNichtErfuellt : Bool
  alarmierungMutwillig : Bool
  geraetMissbraucht : Bool
  bezeichnungUnbefugt : Bool

/-- § 16 Abs 1, **objektiver Tatbestand**: mindestens eine der fünf Alternativen ist erfüllt. Das Verschulden (§ 5 VStG) ist nicht geprüft;
`true` heißt nicht, dass bestraft werden darf. `tag` ist der Tag der Tat. -/
def objektiverTatbestand (tag : Datum) (v : Verstoss) : Option Bool :=
  geltend tag (v.verstaendigungNichtErfuellt || v.duldungNichtErfuellt || v.alarmierungMutwillig || v.geraetMissbraucht ||
    v.bezeichnungUnbefugt)

/-- Satz: Jede der fünf Alternativen reicht für sich allein (Gegenbeispiel: ohne jede Alternative kein Tatbestand). -/
theorem jede_alternative_allein :
    objektiverTatbestand ⟨2025, 6, 1⟩ ⟨true, false, false, false, false⟩ = some true ∧
      objektiverTatbestand ⟨2025, 6, 1⟩ ⟨false, true, false, false, false⟩ = some true ∧
      objektiverTatbestand ⟨2025, 6, 1⟩ ⟨false, false, true, false, false⟩ = some true ∧
      objektiverTatbestand ⟨2025, 6, 1⟩ ⟨false, false, false, true, false⟩ = some true ∧
      objektiverTatbestand ⟨2025, 6, 1⟩ ⟨false, false, false, false, true⟩ = some true := by decide

/-- Nicht-Leerheit: ohne jeden Tatbestand liegt nichts vor. -/
theorem ohne_tatbestand_keine_uebertretung :
    objektiverTatbestand ⟨2025, 6, 1⟩ ⟨false, false, false, false, false⟩ = some false := by decide

/-- § 3 Abs 2 Z 1 und Z 4 Steiermärkisches Rettungsdienstgesetz: Sitz in der Steiermark und Gewinnverbot als Voraussetzungen der
Anerkennung. Die übrigen Voraussetzungen sind im Text mit „insbesondere“ nicht erschöpfend aufgezählt und hier nicht gemodelt. -/
def sitzUndGewinnverbot (tag : Datum) (sitzSteiermark nichtAufGewinnBerechnet : Bool) : Option Bool :=
  geltend tag (sitzSteiermark && nichtAufGewinnBerechnet)

/-- Nicht-Leerheit: Ohne Sitz im Land genügt das Gewinnverbot nicht. -/
theorem sitz_fehlt : sitzUndGewinnverbot ⟨2025, 6, 1⟩ false true = some false ∧
    sitzUndGewinnverbot ⟨2025, 6, 1⟩ true true = some true := by decide

/-- Eine Versagung am Tag der Vorlage ist möglich und verhindert die Fiktion. -/
example : genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ (some ⟨2026, 3, 2⟩) .ja = some .nein := by decide +kernel

end AustrianLawLean.StmkRDG.Rettungsdienst
