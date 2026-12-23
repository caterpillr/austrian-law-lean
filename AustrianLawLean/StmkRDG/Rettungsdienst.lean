import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Rettungsdienstgesetz: Vertragsgenehmigung mit Fiktion, Rettungsbeitrag und Aufteilung, Strafrahmen (§ 3, § 4, § 11, § 16 StRDG)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 22. Dezember 2026 (abgefragt am 22. Dezember 2026), CC BY 4.0.
Steiermärkisches Rettungsdienstgesetz, LGBl. Nr. 20/1990, zuletzt geändert durch LGBl. Nr. 19/2026 (Gesetzesnummer `20000433`).
Dokumentnummern (Landesnummern, NOR): § 2 `LST40006987`, § 3 `LST40006988`, § 4 `LST40006989`, § 11 `LST40033821`, § 16 `LST40011185`.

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

* **Die Genehmigung gilt nach sechs Monaten als erteilt, wenn nicht schriftlich versagt wurde (`fiktion_nach_sechs_monaten`):** Die
  Fiktion knüpft an die fehlende schriftliche Versagung. Abs 3 Satz 3 ordnet die Versagung an, wenn der Vertrag den Vorgaben des Abs 2
  nicht entspricht oder die Erfüllung der Aufgaben offensichtlich nicht zu gewährleisten vermag. Satz 2 nimmt diese Fälle von der
  Fiktion nicht aus; ob sie auch dann eintritt, sagt der Text nicht ausdrücklich, das Modell antwortet offen
  (`fiktion_bei_mangel_offen`).
* **Rettungsbeitrag (`beitrag_wortlaut`):** 12,00 Euro je Einwohner ab 1. Jänner 2025; der Betrag wird jährlich nach dem
  Verbraucherpreisindex angepasst. Der heute geltende Betrag steht nicht im Gesetz und ist hier nicht angegeben.
* **Die Geldstrafe ist nur nach oben begrenzt (`stmk_strafrahmen_grenzen`):** „bis zu 3634 Euro“; die Tatbestände nach § 16 Abs 1 sind fünf
  Alternativen (`jede_alternative_allein`).

## Nicht modelliert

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
* **Frist des § 4 Abs 3 („binnen sechs Monaten, gerechnet vom Zeitpunkt der Vorlage“):** Die Zählweise (Tag der Vorlage nicht mitgerechnet) und ein
  Fristende auf einen Samstag, Sonntag oder Feiertag sind im Text nicht geregelt. Das Modell zählt in ganzen Monaten; die Verschiebung
  ist offen.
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
-- Modultabelle: §§ 3, 4, 11, 16 StRDG | `genehmigungFiktiv`, `fiktion_bei_mangel_offen`, `stmk_strafrahmen_grenzen`, `jede_alternative_allein`

namespace AustrianLawLean.StmkRDG.Rettungsdienst

open AustrianLawLean.Grundlagen.Wertung

/-- § 4 Abs 3 Steiermärkisches Rettungsdienstgesetz, Satz 2: die Genehmigung gilt als erteilt, wenn die Landesregierung nicht binnen sechs
Monaten ab Vorlage schriftlich versagt. `abgelaufeneMonate` zählt die vollen, abgelaufenen Monate seit der Vorlage (Lesart; die
Verschiebung des Fristendes ist nicht gerechnet). `keinVersagungsgrund` ist die Wertung, ob keiner der beiden Gründe des Satzes 3
vorliegt (der Vertrag entspricht dem Abs 2 und vermag die Aufgaben nicht offensichtlich nicht zu gewährleisten). Müsste die Behörde
versagen, ist `offen`, ob die Fiktion trotzdem eintritt: Satz 2 macht keine Ausnahme, Satz 3 ordnet die Versagung an. `nein` heißt:
(noch) keine fingierte Genehmigung. Eine ausdrückliche Genehmigung ist nicht Gegenstand. -/
def genehmigungFiktiv (abgelaufeneMonate : Nat) (innerhalbSechsMonatenVersagt : Bool) (keinVersagungsgrund : Wertung) : Wertung :=
  if innerhalbSechsMonatenVersagt || abgelaufeneMonate < 6 then .nein
  else if keinVersagungsgrund = .ja then .ja else .offen

/-- Fiktion nach sechs Monaten: ohne schriftliche Versagung und ohne Versagungsgrund gilt die Genehmigung als erteilt. -/
theorem fiktion_nach_sechs_monaten :
    genehmigungFiktiv 6 false .ja = .ja ∧ genehmigungFiktiv 5 false .ja = .nein := by decide

/-- Liegt ein Versagungsgrund nach Satz 3 vor, lässt das Modell die Frage offen. -/
theorem fiktion_bei_mangel_offen : genehmigungFiktiv 6 false .nein = .offen := by decide

/-- Eine rechtzeitige schriftliche Versagung verhindert die Fiktion, auch nach Ablauf der sechs Monate. -/
theorem versagung_verhindert_fiktion : genehmigungFiktiv 7 true .ja = .nein := by decide

/-- § 11 Abs 1 Steiermärkisches Rettungsdienstgesetz: Rettungsbeitrag je Einwohner ab 1. Jänner 2025, in Cent (12,00 Euro = 1 200 Cent),
vor der jährlichen VPI-Anpassung. Die angepassten Beträge sind Eingabe. -/
def rettungsbeitragCent2025 : Nat := 1200

/-- Rettungsbeitrag der Gemeinde, gegeben die Einwohnerzahl (Volkszahl nach § 11 Abs 5 als Eingabe) und den jeweils gültigen Betrag. -/
def gemeindeBeitragCent (einwohner betragProEinwohner : Nat) : Nat :=
  einwohner * betragProEinwohner

/-- Beispiel: 10 000 Einwohner zu 12,00 Euro ergeben 120 000,00 Euro. -/
example : gemeindeBeitragCent 10000 rettungsbeitragCent2025 = 12000000 := by decide

/-- Ausgewiesen (`rfl`): der Wortlaut nennt 12,00 Euro ab 1. Jänner 2025 als Ausgangswert; der Satz hält nur die Konstante fest. -/
theorem beitrag_wortlaut : rettungsbeitragCent2025 = 1200 := rfl

/-- § 11 Abs 3 Steiermärkisches Rettungsdienstgesetz: Fälligkeit „je zur Hälfte“ am 1. April und 1. September. Lesart: Die erste Rate
ist abgerundet, die zweite trägt den Rest, so dass bei ungeradem Cent-Betrag kein Cent verloren geht; der Wortlaut sagt dazu nichts. -/
def halbjahresraten (betragCent : Nat) : Nat × Nat :=
  (betragCent / 2, betragCent - betragCent / 2)

/-- Ausgewiesen (eigene Rundungsregel): die beiden Raten ergeben den ganzen Betrag. -/
theorem stmk_raten_summe (b : Nat) : (halbjahresraten b).1 + (halbjahresraten b).2 = b := by
  unfold halbjahresraten
  omega

/-- Ausgewiesen (eigene Rundungsregel): die zweite Rate ist nie kleiner als die erste. -/
theorem raten_reihenfolge (b : Nat) : (halbjahresraten b).1 ≤ (halbjahresraten b).2 := by
  unfold halbjahresraten
  omega

/-- § 11 Abs 3 Steiermärkisches Rettungsdienstgesetz: 85 v.H. an die allgemeine Rettungsorganisation, 15 v.H. an den Notarzt-Rechtsträger.
In Cent gerechnet über Prozent; das Modell rundet bei nicht durch hundert teilbaren Beträgen ab (Lesart). -/
def anteilOrganisationCent (betragCent : Nat) : Nat :=
  betragCent * 85 / 100

def anteilNotarztCent (betragCent : Nat) : Nat :=
  betragCent * 15 / 100

example : (halbjahresraten 1201).1 + (halbjahresraten 1201).2 = 1201 := stmk_raten_summe _
example : (halbjahresraten 1201).1 ≤ (halbjahresraten 1201).2 := raten_reihenfolge _

/-- Satz: Bei einem durch hundert teilbaren Betrag ergeben 85 und 15 v.H. genau den ganzen Betrag (ohne Rundung). -/
theorem anteile_exakt (b : Nat) (h : b % 100 = 0) :
    anteilOrganisationCent b + anteilNotarztCent b = b := by
  unfold anteilOrganisationCent anteilNotarztCent
  omega

example : anteilOrganisationCent 2000 + anteilNotarztCent 2000 = 2000 := anteile_exakt _ rfl

/-- Beispiel: 1 200 Cent ergeben 1 020 Cent für die Organisation und 180 Cent für den Notarzt-Rechtsträger. -/
example : anteilOrganisationCent 1200 = 1020 ∧ anteilNotarztCent 1200 = 180 := by decide

/-- § 16 Abs 1 Steiermärkisches Rettungsdienstgesetz: Geldstrafe bis 3 634 Euro, in Cent 363 400 (nur eine Obergrenze). -/
def geldstrafeMaxCent : Nat := 363400

/-- Die Geldstrafe ist nach oben begrenzt; eine Untergrenze nennt die Vorschrift nicht. -/
def geldstrafeHoechstens (cent : Nat) : Bool :=
  cent ≤ geldstrafeMaxCent

/-- Grenze: 363 400 Cent zulässig, 363 401 nicht. -/
theorem stmk_strafrahmen_grenzen :
    geldstrafeHoechstens 363400 = true ∧ geldstrafeHoechstens 363401 = false := by decide

/-- § 16 Abs 1 Steiermärkisches Rettungsdienstgesetz: die fünf Tatbestände der Verwaltungsübertretung (Verständigungspflicht § 13,
Duldungspflicht § 14, mutwillige Alarmierung, Missbrauch oder Beschädigung von Gerät, unbefugte Bezeichnung). Jede Eingabe ist eine Tatsache. -/
structure Verstoss where
  verstaendigungNichtErfuellt : Bool
  duldungNichtErfuellt : Bool
  alarmierungMutwillig : Bool
  geraetMissbraucht : Bool
  bezeichnungUnbefugt : Bool

/-- Eine Verwaltungsübertretung liegt vor, wenn mindestens einer der fünf Tatbestände erfüllt ist. -/
def verwaltungsuebertretung (v : Verstoss) : Bool :=
  v.verstaendigungNichtErfuellt || v.duldungNichtErfuellt || v.alarmierungMutwillig || v.geraetMissbraucht || v.bezeichnungUnbefugt

/-- Satz: Jede der fünf Alternativen reicht für sich allein (Gegenbeispiel: ohne jede Alternative keine Übertretung). -/
theorem jede_alternative_allein :
    verwaltungsuebertretung ⟨true, false, false, false, false⟩ = true ∧
      verwaltungsuebertretung ⟨false, true, false, false, false⟩ = true ∧
      verwaltungsuebertretung ⟨false, false, true, false, false⟩ = true ∧
      verwaltungsuebertretung ⟨false, false, false, true, false⟩ = true ∧
      verwaltungsuebertretung ⟨false, false, false, false, true⟩ = true := by decide

/-- Nicht-Leerheit: ohne jeden Tatbestand liegt keine Übertretung vor. -/
theorem ohne_tatbestand_keine_uebertretung :
    verwaltungsuebertretung ⟨false, false, false, false, false⟩ = false := by decide

/-- § 3 Abs 2 Z 1 und Z 4 Steiermärkisches Rettungsdienstgesetz: Sitz in der Steiermark und Gewinnverbot als Voraussetzungen der
Anerkennung. Die übrigen Voraussetzungen sind im Text mit „insbesondere“ nicht erschöpfend aufgezählt und hier nicht gemodelt. -/
def sitzUndGewinnverbot (sitzSteiermark nichtAufGewinnBerechnet : Bool) : Bool :=
  sitzSteiermark && nichtAufGewinnBerechnet

/-- Nicht-Leerheit: Ohne Sitz im Land genügt das Gewinnverbot nicht. -/
theorem sitz_fehlt : sitzUndGewinnverbot false true = false ∧ sitzUndGewinnverbot true true = true := by decide

end AustrianLawLean.StmkRDG.Rettungsdienst
