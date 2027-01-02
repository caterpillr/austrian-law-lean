import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Feuerpolizeigesetz 2015: Überprüfungstermine, Befund und Wiederinbetriebnahme (§§ 14, 16 und 23)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 2. Jänner 2027. § 14 `LWI40012080` (seit 19. Dezember 2017),
§ 16 `LWI40010891` (seit 5. Juni 2016), § 23 `LWI40016651` (seit 1. März 2024), § 0 `LWI40010901` (Gesamtfassung seit
4. Juni 2016). Gesetzesnummer 20000504; Kurzzitat WFPolG 2015.

Zitate:
* **§ 14 Abs 5:** „Die Überprüfungen gemäß Abs. 1 haben in regelmäßigen Zeitabständen von 13 Wochen zu erfolgen. Überprüfungen können – ohne Wirkung für den Zeitpunkt der nächsten Überprüfung – auch in der Zeit vom Beginn der den vorgesehenen Zeitpunkt beinhaltenden Kalenderwoche bis zum Ablauf der darauffolgenden Kalenderwoche erfolgen.“
* **§ 14 Abs 2 Z 2:** „wenn von der Betreiberin bzw. vom Betreiber ein positiver, schlüssiger und dem Stand der Technik entsprechender Befund einer befugten Person über die ausreichende Verbrennungsluftzufuhr vorgelegt wird, der zum Zeitpunkt der Überprüfung nicht älter als dreizehn Wochen ist.“
* **§ 14 Abs 6 erster Satz:** „Die Überprüfungstermine für ein Kalenderjahr sind von der Rauchfangkehrerin bzw. vom Rauchfangkehrer mindestens vier Wochen vor dem ersten Termin im Haus anzuschlagen.“
* **§ 16 Abs 1:** „Ohne diese Bestätigung gilt die Feuerungsanlage weiterhin als benützt.“
* **§ 16 Abs 2 Satz 3:** „Die Wiederinbetriebnahme einer nicht benützten Abgasanlage ohne einen entsprechenden positiven Befund ist untersagt.“
* **§ 23 Abs 3:** „Verwaltungsübertretungen nach den Abs. 1 und 2 werden mit Geldstrafen bis zu 21 000 Euro bestraft; für den Fall der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu sechs Wochen festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit `Datum`-Argument geben vor dem Beginn der geltenden Fassung `none` zurück: § 14 gilt in dieser Fassung ab
19. Dezember 2017 (`geltungsbeginn14`), die Vorfassung `LWI40010889` ist nicht gelesen. § 23 gilt in dieser Fassung ab
1. März 2024 (`geltungsbeginn23`), die Vorfassung `LWI40013219` (2019 bis 2024) ist nicht gelesen: für den Höchstbetrag davor
steht `none`, nicht der Betrag von damals. § 16 ist seit 5. Juni 2016 unverändert (`LWI40010891`).

## Anwendung

Die Funktionen rechnen nur den Wortlaut der §§ 14, 16 und 23 nach. Ob ein Haus, eine Anlage oder ein Befund den Pflichten genügt, sagen
sie nur, wenn die Tatsachen als Eingabe vorliegen. Wann eine Überprüfung stattfindet, bestimmt die Kehrverordnung 2016 (LGBl. für
Wien Nr. 29/2016) über die Hauptkehrung (§ 13a Abs 3 verweist darauf); sie ist hier nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim LVwG Wien und beim VwGH mit `"FPolG Wr 2015"` und `"FPolG Wr"` (LVwG 28 und 29 Treffer, VwGH 18 und 33 Treffer). Die Volltexte der 14 neuesten Entscheidungen
(Zwischenspeicher) wurden nach den Stichworten „§ 14“ und „14 Abs“ durchsucht: kein Treffer. Zu § 23 Abs 3 stehen dort nur
Straferkenntnisse, die den Höchstbetrag als Rahmen anwenden; eine Aussage über den Rahmen selbst gibt es nicht. Eine Aussage zu § 16 Abs 2 (Befund) steht im Erkenntnis des LVwG Wien vom 2. Juni 2025, ECLI:AT:LVWGWI:2025:VGW.101.042.10516.2024:
»Damit stellt aber die Nichtvorlage bzw. die Nichterstellung eines Befundes i.S.d. § 16 Abs. 2 Wr. FeuerpolizeiG keinen Übelstand,
daher weder einen feuerpolizeilichen Übelstand noch einen luftverunreinigenden Übelstand, i.S.d. § 19 Wr. FeuerpolizeiG, dar.«
Das ist ein Satz zu § 19 (Beseitigungsauftrag), den dieses Modul nicht modelliert; er betrifft die Funktionen hier nicht, und er ist
kein höchstgerichtlicher Rechtssatz.

## Befunde

* **Die 13 Wochen sind 91 Tage (`befund_zu_alt`):** Ein Befund vom 4. Jänner 2027 ist für eine Überprüfung am 5. April 2027 (91 Tage)
  noch gültig, am 6. April 2027 (92 Tage) nicht mehr. Lesart: „Wochen“ als Wochen zu sieben Tagen; der Wortlaut sagt das nicht
  ausdrücklich.
* **Die Überprüfungsfrist läuft vom vorgesehenen Termin, nicht vom tatsächlichen (`naechster_termin_vorgesehen`):** § 14 Abs 5 Satz 2
  sagt, dass eine frühere Überprüfung den nächsten Termin nicht verschiebt.
* **Die Ankündigung muss vier Wochen vorher liegen (`ankuendigung_grenze`):** 28 Tage vor dem ersten Termin genügt, 27 Tage nicht.
* **Eine unbenützte Anlage gilt ohne vollständige Bestätigung als benützt (`nur_alle_vier_benuetzt_nicht`):** Fehlt Unterschrift der
  Betreiberin, Unterschrift der Rauchfangkehrerin oder das Datum, gilt die Anlage weiter als benützt.
* **Ein positiver Befund hebt das Verbot auf, sonst nicht (`positiver_befund_hebt_verbot`):** Das gilt für die Wiederinbetriebnahme
  und für die in § 16 Abs 2 Satz 4 genannten Änderungen (neue Einmündung, Brennstoffwechsel, Heizleistung, Austausch).
* **Der Höchstbetrag ist eine Obergrenze (`geldstrafe_hoechstens`):** Das Gesetz sagt „bis zu“; eine Strafe darf kleiner sein, und
  der Satz nennt keine Mindeststrafe.

## Nicht modelliert

* § 14 Abs 1 Satz 1 und Abs 3: Verweis auf die Überprüfpflichten nach dem WHeizKG 2015 (nicht gelesen); Wartung, Veranlassung durch
  Haus- und Betreiberseite (wer zahlt und wer beauftragt): Zuständigkeit ohne Rechnung.
* § 14 Abs 2 Z 1 (keine bauliche Änderung seit der letzten Prüfung, Dokumentation): Tatfrage, kein Zahlenwert.
* § 14 Abs 4 (zusätzliche Termine und Ausnahmen durch Bescheid): Ermessen der Behörde.
* § 14 Abs 6 zweiter Satz, Abs 7 (Verständigung der übrigen Häuser „in geeigneter Weise“): Form, keine Frist.
* Kehrtermine und Hauptkehrung nach der Kehrverordnung 2016 (LGBl. für Wien Nr. 29/2016, 20000513): Die Termine des Jahres stehen dort, nicht im Gesetz.
* § 13 (Bestellung der Rauchfangkehrerin, Anzeige), § 13a und § 19a (Datenerfassung, Fristen für das Register: ‚bis zum Ende des dritten Folgemonats‘): Fristen für die Datenerfassung stehen hier nicht als Funktion; offen für eine spätere Fassung.
* § 15 (Bezeichnung von Abgasanlagen), § 16 Abs 3 (Feststellung durch Bescheid), § 16 Abs 4 und 5 (Prüfung nicht benützter
  Abgasanlagen einmal jährlich, Anzeige nach dem nächsten Termin), § 17 (Übelstände in Wohngebäuden), § 18 (Heizverbot und Sperre),
  § 19 bis § 22 (Beseitigung, Verantwortung, Zwangsbefugnisse): Pflichten und Verfahren ohne eigene Zahl, außer § 16 Abs 5 (ein Termin
  nach dem nächsten Überprüfungstermin): nicht modelliert.
* § 23 Abs 1, 2, 4, 5 (welche Pflicht strafbar ist; Verwaltungsstrafgesetz § 33a): Straftatbestand ohne Betragsrechnung.
* § 24 (Zuständigkeit), § 20 (Verordnungsermächtigung): keine Rechtsfolge, die hier zu rechnen wäre.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14, 16 und 23 Wiener Feuerpolizeigesetz 2015 | `befund_zu_alt`, `naechster_termin_vorgesehen`, `ankuendigung_grenze`, `positiver_befund_hebt_verbot`, `geldstrafe_hoechstens`

namespace AustrianLawLean.WrFeuerpolG.Kehrpflicht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung Datum

/-- Beginn der geltenden Fassung des § 14 im RIS (`LWI40012080`). -/
def geltungsbeginn14 : Datum := ⟨2017, 12, 19⟩

/-- Beginn der geltenden Fassung des § 23 im RIS (`LWI40016651`). -/
def geltungsbeginn23 : Datum := ⟨2024, 3, 1⟩

/-- Dreizehn Wochen zu je sieben Tagen (§ 14 Abs 2 Z 2 und Abs 5). -/
def dreizehnWochenTage : Nat := 91

/-- § 14 Abs 5 Satz 1: Der nächste vorgesehene Termin liegt 13 Wochen nach dem vorgesehenen. Die Frist läuft vom vorgesehenen
Termin, nicht vom tatsächlichen (Satz 2: eine frühere Überprüfung hat „ohne Wirkung für den Zeitpunkt der nächsten Überprüfung“). -/
def naechsterTerminVorgesehen (vorgesehen : Datum) : Datum :=
  plusTage vorgesehen dreizehnWochenTage

/-- § 14 Abs 2 Z 2: Der Befund ist zum Zeitpunkt der Überprüfung nicht älter als 13 Wochen. Ergebnis in Tagen gemessen; `none`,
wenn der Befund nach der Überprüfung ausgestellt ist. Vor dem 19. Dezember 2017 nicht geprüft: die Funktion gibt dann `none`. -/
def befundAktuell (befund pruefung : Datum) : Option Bool :=
  if Datum.lt pruefung geltungsbeginn14 then none
  else if toTag pruefung < toTag befund then none
  else some (decide (toTag pruefung - toTag befund ≤ dreizehnWochenTage))

/-- Vor dem Beginn der geltenden Fassung des § 14 (19. Dezember 2017) gibt die Funktion `none`, auch wenn Befund und Überprüfung
passen würden. -/
theorem befund_vor_geltungsbeginn :
    befundAktuell ⟨2017, 12, 16⟩ ⟨2017, 12, 16⟩ = none := by
  decide

/-- § 14 Abs 6 erster Satz und Abs 7: Die Termine für ein Jahr müssen mindestens vier Wochen (28 Tage) vor dem ersten Termin angekündigt
sein. Gerechnet vorwärts: Ankündigung plus 28 Tage liegt nicht nach dem ersten Termin. `none`, wenn die Ankündigung nach dem ersten Termin liegt. -/
def ankuendigungRechtzeitig (ankuendigung erster : Datum) : Option Bool :=
  if Datum.lt erster geltungsbeginn14 then none
  else if toTag erster < toTag ankuendigung then none
  else some (Datum.le (plusTage ankuendigung 28) erster)

/-- § 16 Abs 1: Die Stilllegung wird von der Rauchfangkehrerin bzw. dem Rauchfangkehrer und von der Betreiberin bzw. dem Betreiber
schriftlich unter Beisetzung des Datums bestätigt. Fehlt eines davon, gilt die Anlage weiter als benützt. Ergebnis `true`: benützt. -/
def giltAlsBenuetzt (rauchfang betreiber schriftlich datiert : Bool) : Bool :=
  !(rauchfang && betreiber && schriftlich && datiert)

/-- § 16 Abs 2 Satz 3 und 4: Die Wiederinbetriebnahme einer nicht benützten Abgasanlage, ebenso die Herstellung neuer Einmündungen,
die Änderung der Brennstoffart, eine wesentliche Änderung der Heizleistung oder der Austausch der Feuerungsanlage, sind ohne
positiven Befund untersagt. Ergebnis `true`: untersagt. -/
def untersagt (befundPositiv wiederinbetriebnahme aenderung : Bool) : Bool :=
  !befundPositiv && (wiederinbetriebnahme || aenderung)

/-- § 23 Abs 3: Höchstbetrag der Geldstrafe in Cent (21 000 Euro). Ein Höchstbetrag, keine Regelstrafe. `none` vor dem
Beginn der geltenden Fassung (`geltungsbeginn23`). -/
def geldstrafeHoechstCent (tag : Datum) : Option Nat :=
  if Datum.lt tag geltungsbeginn23 then none else some 2100000

/-- § 23 Abs 3: Ersatzfreiheitsstrafe bis zu sechs Wochen, wenn die Geldstrafe uneinbringlich ist. -/
def ersatzFreiheitsstrafeHoechstWochen : Nat := 6

/-! ## Sätze -/

/-- Ein Befund vom 4. Jänner 2027 ist für eine Überprüfung am 5. April 2027 (91 Tage) gültig, am 6. April 2027 (92 Tage) nicht. -/
theorem kehr_befund_grenze :
    befundAktuell ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some true ∧ befundAktuell ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ = some false := by
  decide

/-- Ein Befund, der nach der Überprüfung ausgestellt wurde, gilt nicht (`none`). Das ist kein `nein`. -/
theorem befund_nach_pruefung_offen :
    befundAktuell ⟨2027, 4, 5⟩ ⟨2027, 4, 1⟩ = none := by
  decide

/-- Für jedes Datum: Ein Befund, der älter als 91 Tage ist, ist nicht mehr gültig (`some false`). -/
theorem befund_zu_alt (befund pruefung : Datum) (hfrist : Datum.lt pruefung geltungsbeginn14 = false)
    (hreihe : toTag befund ≤ toTag pruefung) :
    befundAktuell befund pruefung = some false ↔ 91 < toTag pruefung - toTag befund := by
  unfold befundAktuell
  rw [hfrist]
  have hn : ¬ (toTag pruefung < toTag befund) := by omega
  simp [hn, dreizehnWochenTage]
  constructor <;> intro h <;> omega

/-- Der nächste Termin liegt 91 Tage nach dem vorgesehenen: vom 4. Jänner 2027 auf den 5. April 2027. -/
theorem naechster_termin_vorgesehen :
    naechsterTerminVorgesehen ⟨2027, 1, 4⟩ = ⟨2027, 4, 5⟩ := by
  decide +kernel

/-- Die Ankündigung am 1. März 2027 reicht für den ersten Termin am 29. März 2027 (28 Tage), nicht für den 28. März (27 Tage). -/
theorem ankuendigung_grenze :
    ankuendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true ∧
      ankuendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = some false := by
  decide

/-- Fehlt eines der vier Elemente der Bestätigung, gilt die Anlage als benützt; nur alle vier zusammen stellen sie still. -/
theorem nur_alle_vier_benuetzt_nicht :
    giltAlsBenuetzt true true true true = false ∧ giltAlsBenuetzt true true true false = true ∧
      giltAlsBenuetzt true false true true = true := by
  decide

/-- Ein positiver Befund hebt das Verbot auf; ohne ihn ist die Wiederinbetriebnahme und jede der genannten Änderungen untersagt. -/
theorem positiver_befund_hebt_verbot :
    untersagt true true false = false ∧ untersagt false true false = true ∧ untersagt false false true = true ∧
      untersagt false false false = false := by
  decide

/-- Der Höchstbetrag ist 21 000 Euro, nur für Fassungen seit dem 1. März 2024; davor ist der Betrag nicht geprüft. -/
theorem kehr_geldstrafe_hoechstens :
    geldstrafeHoechstCent ⟨2027, 1, 2⟩ = some 2100000 ∧ geldstrafeHoechstCent ⟨2024, 2, 29⟩ = none := by
  decide

end AustrianLawLean.WrFeuerpolG.Kehrpflicht
