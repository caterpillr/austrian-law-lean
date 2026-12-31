import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesstatistikgesetz 2000: Klassifizierung, Einspruch und Abänderung (§ 21 Abs 4, 6 und 7 Z 1 BStatG)

Fassung: RIS, Bundesstatistikgesetz 2000 (BStatG, Gesetzesnummer 10006095, BGBl. I Nr. 163/1999), geltende Fassung am 31. Dezember 2026,
CC BY 4.0. Dokumentnummer des § 21: `NOR40112758`, gilt seit 1. Jänner 2010. Die Fassung 2003 bis 2009 (`NOR40042663`) ist nicht verglichen.

Die Fristen dieses Moduls rechnen mit dem Fristende aus `Grundlagen/Fristende.lean`: Die Frist von vier Wochen endet am rechnerischen Tag
(28 Tage nach dem Anfangsdatum), und ob ein freier Tag sie verschiebt, bleibt offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb. Wer die
Bundesanstalt ist (Verwaltungsbehörde oder nicht), ist im Gesetz nicht ausdrücklich gesagt, daher beide Rahmen.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich)

* **§ 21 Abs 4 BStatG:** „binnen vier Wochen nach Zusendung der Mitteilung bei der Bundesanstalt den schriftlichen Antrag auf
  bescheidmäßige Feststellung zu stellen.“
* **§ 21 Abs 6 BStatG:** „Die Bundesanstalt kann binnen vier Wochen nach Einbringung des Antrages gemäß Abs. 4 und allfälliger weiterer
  Ermittlungen die Zuordnung im Sinne dieses Antrages abändern. Anderenfalls hat sie diesen Antrag unverzüglich, spätestens jedoch nach
  Ablauf dieser Frist, dem zuständigen Bundesminister vorzulegen.“
* **§ 21 Abs 7 Z 1 BStatG:** „mit Ablauf der Frist gemäß Abs. 4, wenn kein Antrag auf bescheidmäßige Feststellung gestellt wird;“
* **§ 21 Abs 3 BStatG (Mitteilung):** „Die Mitteilung ist kein Bescheid.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Anfangsdatum.** „nach Zusendung“ und „nach Einbringung“: Der Tag der Zusendung bzw. Einbringung zählt nicht mit, die Frist läuft
  28 Tage (Lesart nach dem Vorbild des § 32 Abs 2 AVG). Die Eingabe ist das Datum der Zusendung; ob die Absendung oder der Zugang gemeint
  ist, sagt der Wortlaut nicht. Mit einem späteren Zugang verschiebt sich das Ende; das Modul rechnet mit dem eingegebenen Datum.
* **Freier Tag.** Fällt der rechnerische letzte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, gilt der Rahmen des § 33 Abs 2 AVG
  oder des Art 5 EuFrÜb: beide Rahmen werden gerechnet, liefern sie denselben Tag, steht das Ende fest, sonst ist es `offen`.
* **Eingabedatum.** Ob für die Frist die Absendung, das Einlangen oder ein Postlauf zählt, sagt der Wortlaut nicht. Das Modul nimmt das
  eingegebene Datum; die Regel des AVG über den Postlauf ist hier nicht gelesen und nicht angewendet (offene Lesart).
* **Abänderung (Abs 6).** „kann … abändern“ ist eine Befugnis, keine Pflicht. `ja` heißt: die Bundesanstalt darf noch abändern. `ja` gilt
  bis zum frühesten Ende der Frist nach beiden Rahmen; dass auch diese Höchstfrist der Behörde an einem freien Tag auf den nächsten Werktag
  rückt, ist eine **Lesart** wie bei Abs 4 (Gegenlesart: sie endet am rechnerischen Tag). Danach ist das Ergebnis `offen`, nicht `nein`: die
  ‚allfälligen weiteren Ermittlungen‘ können die Frist verlängern (Lesart). Die Vorlagepflicht des Satzes 2 rechnet das Modul nicht.
* **Wirksamkeit (Abs 7 Z 1).** Die Zuordnung wird mit Ablauf der Frist wirksam. Lesart: wirksam ab dem Tag nach dem letzten Tag der Frist.
  Die Mitteilung selbst ist kein Bescheid (Abs 3), die Wirkung folgt aus dem Gesetz, nicht aus einem Bescheid.

## Geltungsbeginn

Die Fassung des § 21 gilt seit 1. Jänner 2010 (RIS: Fassung ab 2010-01-01, Dokumentnummer `NOR40112758`). Für Zusendungen vor diesem Tag
(Fassung 2003 bis 2009, `NOR40042663`, nicht verglichen) geben die Funktionen `offen`, ebenso für Zusendungen im Jahr 2020 bis 31. Mai:
dort kann die Hemmung der COVID-19-Gesetze (Frist vom 22. März bis 30. April 2020) eine Frist verlängert haben, und das Modul rechnet sie nicht.
Die Zeiträume dieser Gesetze sind nicht als Rechnung modelliert.

## Befunde

* **Ein Frist-Ende, bei dem die Regeln auseinandergehen.** Liefern beide Rahmen denselben Tag, steht das Ende fest (Beispiel Sonntag 1. 3. 2026,
  Ende Montag 30. 3. 2026). Weichen sie ab, ist das Ende `offen`. Das geschieht etwa, wenn der 24. Dezember in der Nähe liegt: Der § 33 Abs 2
  AVG kennt den 24. Dezember als freien Tag seit 2013, Art 5 EuFrÜb nicht (Beispiel 26. 11. 2026). Andere Fälle prüft das Fristende-Modul.

## Rechtsprechung

Im abgerufenen Stand (Vwgh, Lvwg, Vfgh zu „BundesstatistikG 2000“) wurde keine Entscheidung zu § 21 gefunden. Angesehen wurden nur die 14 neuesten der Treffer
(5 beim Vwgh, 71 beim Lvwg); sie betreffen § 9 und § 66. Die Modelle folgen dem Wortlaut.

## Nicht modelliert

* § 21 Abs 1 und 2: Anwendung der Klassifikationen, Zuordnung von Amts wegen oder auf Antrag (Ermessen und Verfahren der Bundesanstalt).
* § 21 Abs 3 Satz 2 und Abs 5: elektronische Mitteilung und Inhalt des Antrags (Begründung, Sachverhalt).
* § 21 Abs 4 Satz 2 und Abs 7 Z 2 bis 4: Bescheidzuständigkeit des Bundesministers; Zurückziehung des Antrags, Mitteilung der Änderung und
  schriftliche Zustimmung des Rechtsträgers als weitere Zeitpunkte der Wirksamkeit.
* § 21 Abs 8 und 9: Register, Auskunft über die ÖNACE-Zuordnung, Mitwirkungspflichten des Rechtsträgers.
* § 15 (Pseudonymisierung, Löschung nach 30 Jahren in Abs 5) und § 31 ff (Zugang der Wissenschaft): eigenes Vorhaben.

-/
-- Modultabelle: § 21 Abs 4, 6 und 7 Z 1 BStatG (Frist, Abänderung, Wirksamkeit) | `einspruchsfristEnde`, `antragRechtzeitig`, `abaenderungMoeglich`, `wirksamOhneAntrag`

namespace AustrianLawLean.BStatG.Klassifikation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5 rechtzeitigAvgOderArt5)

/-- Zusendungen vor dem 1. Jänner 2010 (andere Fassung, nicht verglichen) und im Jahr 2020 bis 31. Mai (Hemmung nach den COVID-19-Gesetzen,
    nicht gerechnet): `ungeklaert`. Ein Ende in diesem Zeitraum hängt sonst an einer Zusendung ab 23. Februar 2020, also ist auch sie erfasst.
    Vor dem Jahr 2000 rechnet die Tageszahl (`toTag`) nicht; deshalb vergleicht diese Prüfung die Daten direkt (`Datum.lt`, `Datum.le`). -/
def ungeklaert (zusendung : Datum) : Bool :=
  Datum.lt zusendung ⟨2010, 1, 1⟩ || (Datum.le ⟨2020, 1, 1⟩ zusendung && Datum.le zusendung ⟨2020, 5, 31⟩)

/-- Der rechnerische letzte Tag einer Frist von vier Wochen ab dem Tag `anfang`: 28 Tage später (Lesart: der Anfangstag zählt nicht mit). -/
def vierWochenRechnerisch (anfang : Datum) : Datum :=
  Datum.plusTage anfang 28

/-- § 21 Abs 4 BStatG: Das Ende der Frist für den Antrag auf bescheidmäßige Feststellung, gerechnet ab der Zusendung der Mitteilung.
    Ein fester Tag, oder `offen` zwischen zwei Tagen, wenn der Rahmen des freien Tags offen ist (Lesart, siehe Kopf). `none`, wenn die
    Zusendung in eine ungeklärte Zeit fällt (Geltungsbeginn).
    @key 10006095/p21/abs4
    @nicht-modelliert 10006095/p21/abs1: Anwendung der Klassifikation nach dem Rechtsakt, Ermessen der Bundesanstalt, keine Frist
    @nicht-modelliert 10006095/p21/abs2: Zuordnung von Amts wegen oder auf Antrag, kein Fristrechnen
    @nicht-modelliert 10006095/p21/abs3: elektronische Mitteilung, Form der Zusendung; die Frist knüpft an die Zusendung (Eingabe)
    @nicht-modelliert 10006095/p21/abs5: Inhalt des Antrags (Gründe, Sachverhalt), keine Rechtsfolge für Fristen
    @nicht-modelliert 10006095/p21/abs8: Register und Auskunft über die ÖNACE-Zuordnung, kein Fristwert
    @nicht-modelliert 10006095/p21/abs9: Mitwirkungspflicht des Rechtsträgers, kein Fristwert -/
def einspruchsfristEnde (zusendung : Datum) : Option Ende :=
  if ungeklaert zusendung then none else some (endeAvgOderArt5 (vierWochenRechnerisch zusendung))

/-- § 21 Abs 4 BStatG: Ist der Antrag am Tag `antrag` rechtzeitig? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`.
    @key 10006095/p21/abs4 -/
def antragRechtzeitig (zusendung antrag : Datum) : Wertung :=
  if ungeklaert zusendung then .offen else rechtzeitigAvgOderArt5 (vierWochenRechnerisch zusendung) antrag

/-- § 21 Abs 6 Satz 1 BStatG: Die Bundesanstalt „kann binnen vier Wochen nach Einbringung des Antrages … abändern“. `ja`: die Befugnis besteht
    noch am Tag `tag`; danach `offen` (der Satz „und allfälliger weiterer Ermittlungen“ kann die Frist verlängern, Lesart).
    @key 10006095/p21/abs6 -/
def abaenderungMoeglich (einbringung tag : Datum) : Wertung :=
  if ungeklaert einbringung then .offen else
  if rechtzeitigAvgOderArt5 (vierWochenRechnerisch einbringung) tag = .ja then .ja else .offen

/-- § 21 Abs 7 Z 1 BStatG: Die Zuordnung wird „mit Ablauf der Frist gemäß Abs. 4, wenn kein Antrag … gestellt wird“ wirksam. `ja` ab dem
    Tag nach dem spätesten Ende, `nein` bis zum frühesten Ende (Tag des Ablaufs eingeschlossen), `offen` dazwischen.
    @key 10006095/p21/abs7/satz1
    @key 10006095/p21/abs7/z1
    @nicht-modelliert 10006095/p21/abs7/z2: Wirksamkeit mit Zurückziehung des Antrags; kein Fristwert, der Tag ist eine Tatsache.
    @nicht-modelliert 10006095/p21/abs7/z3: Wirksamkeit mit Mitteilung der Änderung der Zuordnung; der Tag ist eine Tatsache.
    @nicht-modelliert 10006095/p21/abs7/z4: Wirksamkeit mit Einlangen der schriftlichen Zustimmung; der Tag ist eine Tatsache. -/
def wirksamOhneAntrag (zusendung tag : Datum) : Wertung :=
  if ungeklaert zusendung then .offen else
  let e := endeAvgOderArt5 (vierWochenRechnerisch zusendung)
  if tag.toTag ≤ e.frueh then .nein else if e.spaet < tag.toTag then .ja else .offen

/-! ## Sätze -/

/-- Ausgewiesen (folgt aus der Definition): Die Wirkung ohne Antrag nach Z 1 tritt nie vor dem spätesten Ende der Frist ein: Ein `ja` setzt voraus, dass der Tag nach dem spätesten Ende liegt.
    Der Satz gilt für jede Zusendung, nicht nur für die Beispiele. -/
theorem wirksam_erst_nach_spaetestem_ende (z t : Datum) (h : wirksamOhneAntrag z t = .ja) :
    (endeAvgOderArt5 (vierWochenRechnerisch z)).spaet < t.toTag := by
  unfold wirksamOhneAntrag at h
  dsimp only at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · assumption
      · cases h

/-- Ein Sonntag als Ende: Beide Rahmen rücken auf denselben nächsten Werktag, das Ende steht fest. Beispiel: Zusendung am Sonntag 1. März 2026,
    die Frist endet rechnerisch am Sonntag 29. März 2026 und dann am Montag 30. März 2026. -/
theorem einspruch_sonntag_montag_ende :
    einspruchsfristEnde ⟨2026, 3, 1⟩ = some (.am (Datum.toTag ⟨2026, 3, 30⟩)) := by
  decide +kernel

/-- Der Antrag am Montag 30. März 2026 ist rechtzeitig, am Dienstag 31. März 2026 nicht. -/
theorem einspruch_grenze_30_31_maerz :
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

/-- Der 24. Dezember 2026: AVG § 33 Abs 2 rückt das Ende auf den 28. Dezember, Art 5 EuFrÜb lässt es am 24. Dezember. Das Ende bleibt
    deshalb zwischen beiden offen (Lesart des Rahmens, Abschnitt Lesarten). -/
theorem einspruch_heiligabend_offen :
    einspruchsfristEnde ⟨2026, 11, 26⟩ =
      some (.offen (Datum.toTag ⟨2026, 12, 24⟩) (Datum.toTag ⟨2026, 12, 28⟩)) := by
  decide +kernel

/-- Die Befugnis zur Abänderung nach Abs 6 folgt derselben Frist: Am Sonntag 29. März 2026 ist sie noch da (`ja`), am Dienstag 31. März
    nicht sicher mehr (`offen`, Lesart der Ermittlungen). -/
theorem abaenderung_beispiel :
    abaenderungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = .ja ∧
    abaenderungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .offen := by
  decide +kernel

/-- Wirksam ohne Antrag: am Ende noch nicht, am Tag danach ja. -/
theorem wirksam_beispiel :
    wirksamOhneAntrag ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .nein ∧
    wirksamOhneAntrag ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .ja := by
  decide +kernel

/-- Mit dem Ende zwischen dem 24. und dem 28. Dezember 2026 ist am 25. Dezember offen, ob die Zuordnung schon wirkt. -/
theorem wirksam_heiligabend_offen :
    wirksamOhneAntrag ⟨2026, 11, 26⟩ ⟨2026, 12, 25⟩ = .offen := by
  decide +kernel

/-- Zusendungen vor 2010 und im Frühjahr 2020 geben `offen`, auch wenn die Rechnung eine Antwort hätte. -/
theorem vor_2010_offen :
    antragRechtzeitig ⟨2009, 12, 1⟩ ⟨2009, 12, 20⟩ = .offen ∧
    wirksamOhneAntrag ⟨2020, 3, 1⟩ ⟨2020, 6, 1⟩ = .offen := by
  decide +kernel

/-! ## Beispiele -/

example : vierWochenRechnerisch ⟨2026, 3, 1⟩ = ⟨2026, 3, 29⟩ := by decide +kernel
example : vierWochenRechnerisch ⟨2026, 2, 1⟩ = ⟨2026, 3, 1⟩ := by decide +kernel

end AustrianLawLean.BStatG.Klassifikation
