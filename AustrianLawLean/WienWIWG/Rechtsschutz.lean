import AustrianLawLean.AVG.Fristen

/-!
# Wiener Informationsweiterverwendungsgesetz 2022 (WIWG 2022): Rechtsschutz bei ablehnenden Mitteilungen, Nutzungsverträgen und Säumnis

Keine Rechtsauskunft. Siehe README.

Zitate (RIS, Landesrecht Wien, Gesetzesnummer 20000660; Wortlaut in Kraft am 1. Jänner 2027):

* § 15 Abs 1 Satz 1 (`LWI40015369`): „hat die öffentliche Stelle … auf Antrag binnen vier Wochen einen Bescheid zu erlassen“.
* § 15 Abs 1 Satz 2 (`LWI40015369`): „binnen vier Wochen nach Zugang der ablehnenden Mitteilung“.
* § 15 Abs 2 Satz 2 (`LWI40015369`): „Die Aufsichtsbehörde hat binnen acht Wochen zu entscheiden.“
* § 16 Abs 1 Satz 2 bis 4 (`LWI40015370`): „innerhalb von vier Wochen ab Zugang des Vertragsangebots“; „binnen vier Wochen ab Einlangen“;
  „innerhalb von zwei Wochen neuerlich ein endgültiges Vertragsangebot“.
* § 17 Abs 1 Satz 1 (`LWI40015371`): „innerhalb von vier Wochen ab Einlangen des Antrages“.

Fassung: § 15 (`LWI40015369`), § 16 (`LWI40015370`), § 17 (`LWI40015371`), § 18 (`LWI40015372`; die Fristberechnung nach §§ 32, 33 AVG).
In Kraft seit 9. Juli 2022.

Frühjahr 2020 (COVID-19): Im Frühjahr 2020 galt in Wien der Vorgänger (LGBl. Nr. 52/2005 in der Fassung Nr. 29/2015), in Tirol
die Fassung der §§ 5 und 14 seit 26. August 2015. Ob eine Hemmung nach den COVID-19-Gesetzen Fristen verlängert hat, die in dieser Zeit
liefen, ist hier nicht geprüft. Das Modul rechnet nur die Fassung dieses Gesetzes. Für Tirol ist das eine offene Frage.

## Geltungsbeginn

Für Verfahren, die am 9. Juli 2022 anhängig waren (Ersuchen davor), gilt das Vorgängergesetz (§ 23 Abs 2). Die Funktion `antragFristAb` prüft den Stichtag `stichtag`; die übrigen Funktionen rechnen ohne Stichtag.

## Rechtsprechung

RIS-Suche am 31. Dezember 2026 nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): kein Rechtssatz gefunden. Keine Rechtssätze eingebunden.

## Befunde

* Alle Fristen des Rechtsschutzes laufen nach § 18 Abs 2 mit den §§ 32 und 33 AVG. Das Ende ist deshalb ein fester Tag. Ein Antrag gilt
  als rechtzeitig, wenn er spätestens am letzten Tag bei der Behörde eingelangt oder dem Zustelldienst übergeben wurde (§ 33 Abs 3
  AVG; das Gesetz verweist darauf mit § 18 Abs 2 ausdrücklich).
* Zu § 15 Abs 1 nennt der Text keinen Fristbeginn für die Entscheidung (§ 17 Abs 1 nennt ihn: ab Einlangen); das Modell rechnet ab Einlangen des Antrags
  (Annahme).
* Zu § 16 Abs 1 (neues Vertragsangebot binnen zwei Wochen) nennt der Text keinen Beginn; das Modell nimmt die Zustellung der Entscheidung
  an (Annahme). Eine andere Lesart verschiebt die Frist um die Zeit bis zur Zustellung.

## Annahmen

* Der Tag des Zugangs oder des Einlangens zählt nicht mit (§ 32 Abs 2 AVG).
* Die Aufsichtsbehörde (§ 15 Abs 2, § 16 Abs 2) entscheidet im Verfahren, in dem die öffentliche Stelle Partei ist; Fristbeginn ist das
  Einlangen der Weiterleitung bei der Aufsichtsbehörde (Annahme, der Text sagt „ohne unnötigen Aufschub“ weiterzuleiten, nicht wann).
  Das Modell rechnet ab dem Tag, an dem die Aufsichtsbehörde den Vorgang erhält.
* Der Kalender ist der Kalender 2026/2027.

## Nicht modelliert

* § 15 Abs 1 Satz 1 (Bescheid nur, wenn die Stelle zur Erlassung von Bescheiden befugt ist): Zuständigkeit ohne Zahl.
* § 15 Abs 2 Satz 1 und 3, § 16 Abs 2 Satz 3 (Partei, Beschwerde, Revision, Zuständigkeit ohne Bescheid): ohne Zahl.
* § 16 Abs 4 (Inhalt des Antrags, Z 1 bis 7): Formvorschrift ohne Frist; Z 7 verweist auf die Angaben zur Rechtzeitigkeit.
* § 16 Abs 5 und 6 (Ende der Pflicht nach einem Nutzungsvertrag; Berücksichtigung künftiger Angebote): Rechtsfolge ohne Zahl.
* § 17 Abs 1 Satz 2 (Ende der Pflicht nach nachträglicher Bereitstellung): ohne Zahl.
* § 21 (Zuständigkeit des Magistrats und des Verwaltungsgerichts Wien): Zuständigkeit ohne Zahl.

## Stellen

@key 20000660/p15/abs1/satz1-2
@key 20000660/p15/abs2/satz2
@nicht-modelliert 20000660/p15/abs2/satz1: Weiterleitung „ohne unnötigen Aufschub“; keine Zahl.
@nicht-modelliert 20000660/p15/abs2/satz3-4: Partei, Beschwerde und Revision; ohne Zahl.
@nicht-modelliert 20000660/p15/abs3: Zuständigkeit des Magistrats; ohne Zahl.
@key 20000660/p16/abs1/satz2-4
@key 20000660/p16/abs2/satz2
@nicht-modelliert 20000660/p16/abs1/satz1: Antrag auf Feststellung; Zulässigkeit ohne Zahl.
@nicht-modelliert 20000660/p16/abs2/satz1: Weiterleitung; keine Zahl.
@nicht-modelliert 20000660/p16/abs2/satz3-4: sinngemäße Anwendung von Verfahrensregeln des § 15 Abs 2 und Meldung eines nachträglichen Vertragsabschlusses an die Aufsichtsbehörde; Verfahrensvorschriften.
@nicht-modelliert 20000660/p16/abs3: Zuständigkeit des Magistrats; ohne Zahl.
@nicht-modelliert 20000660/p16/abs4: Inhalt des Antrags; Formvorschrift.
@nicht-modelliert 20000660/p16/abs5: Ende der Pflicht nach einem Nutzungsvertrag; Rechtsfolge ohne Zahl.
@nicht-modelliert 20000660/p16/abs6: Berücksichtigung künftiger Angebote; ohne Zahl.
@key 20000660/p17/abs1
@nicht-modelliert 20000660/p17/abs2: Zuständigkeit des Magistrats; ohne Zahl.

-/
-- Modultabelle: §§ 15, 16, 17 WIWG 2022 (Rechtsschutz: Antrag, Bescheid, Aufsicht, Säumnis) | `bescheidFrist_nie_frueher`, `aufsichtsFrist_werktag`

namespace AustrianLawLean.WienWIWG

open AustrianLawLean.AVG.Fristen (Tag Kalender tagNr fristEndeWochen rechtzeitigMitPostlauf)


/-- § 15 Abs 1 Satz 2 und § 16 Abs 1 Satz 2: Der Antrag auf Bescheid („binnen vier Wochen nach Zugang der ablehnenden Mitteilung“, bzw.
    „ab Zugang des Vertragsangebots“) endet vier Wochen nach dem Zugang (`zugang`). -/
def antragFrist (k : Kalender) (zugang : Tag) : Tag := fristEndeWochen k zugang 4

/-- Ab `stichtag` (Inkrafttreten am 9. Juli 2022): die Antragsfrist nach § 15 Abs 1. `ersuchen` ist der Tag des Ersuchens; ein vorher begonnenes Verfahren läuft nach altem Recht weiter (§ 23 Abs 2). Vor dem Stichtag keine Aussage nach diesem Gesetz (`none`). -/
def antragFristAb (stichtag : Tag) (k : Kalender) (ersuchen zugang : Tag) : Option Tag :=
  if stichtag ≤ ersuchen then some (antragFrist k zugang) else none

/-- Rechtzeitigkeit des Antrags: spätestens am letzten Tag eingelangt oder dem Zustelldienst übergeben (§ 18 Abs 2 mit § 33 Abs 3 AVG). -/
def antragRechtzeitig (ende uebergabe : Tag) : Bool := rechtzeitigMitPostlauf ende uebergabe

/-- § 15 Abs 1 Satz 1 (Bescheid „binnen vier Wochen“ auf Antrag), § 16 Abs 1 Satz 3 (Entscheidung über den Antrag „binnen vier Wochen ab
    Einlangen“) und § 17 Abs 1 Satz 1 (Säumnis: Bescheid „innerhalb von vier Wochen ab Einlangen des Antrages“). Beginn: Einlangen
    (Annahme, siehe Kopf). -/
def bescheidFrist (k : Kalender) (einlangen : Tag) : Tag := fristEndeWochen k einlangen 4

/-- § 15 Abs 2 Satz 2 und § 16 Abs 2 Satz 2: Die Aufsichtsbehörde entscheidet „binnen acht Wochen“. Beginn: Eingang bei der
    Aufsichtsbehörde (Annahme). -/
def aufsichtsFrist (k : Kalender) (eingang : Tag) : Tag := fristEndeWochen k eingang 8

/-- § 16 Abs 1 Satz 4: Nach einer Feststellung, dass Bestimmungen nicht entsprechen, ist „innerhalb von zwei Wochen“ ein neues
    Vertragsangebot zu unterbreiten. Beginn: Zustellung der Entscheidung (Annahme). -/
def neuesAngebotFrist (k : Kalender) (zustellung : Tag) : Tag := fristEndeWochen k zustellung 2

/-! ## Sätze -/

/-- Nicht-trivial: Kein Ende der Bescheidfrist liegt vor dem rechnerischen Tag, gleich ob die Verschiebung nach § 33 Abs 2 AVG
    eintritt. Für die Bescheidfrist: vier Wochen nach Einlangen. -/
theorem bescheidFrist_nie_frueher (k : Kalender) (einlangen : Tag) : einlangen + 7 * 4 ≤ bescheidFrist k einlangen := by
  unfold bescheidFrist fristEndeWochen
  exact AustrianLawLean.AVG.Fristen.verschiebe_nie_frueher k _ _

/-- Nicht-trivial: Fällt der Tag der Aufsichtsfrist (acht Wochen) auf einen Werktag, bleibt er (§ 33 Abs 2 AVG verschiebt nichts). -/
theorem aufsichtsFrist_werktag (eingang : Tag)
    (h : AustrianLawLean.AVG.Fristen.frei AustrianLawLean.AVG.Fristen.kalender2026 (eingang + 7 * 8) = false) :
    aufsichtsFrist AustrianLawLean.AVG.Fristen.kalender2026 eingang = eingang + 7 * 8 := by
  unfold aufsichtsFrist fristEndeWochen AustrianLawLean.AVG.Fristen.maxVerschiebung
  exact AustrianLawLean.AVG.Fristen.werktag_bleibt _ 13 _ h

/-! ## Beispiele -/

/-- Beispiel: Zugang der ablehnenden Mitteilung am Dienstag, 1. Dezember 2026. Der Antrag auf Bescheid endet am Dienstag, 29. Dezember 2026. -/
example : antragFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 29 := by
  decide

/-- Beispiel Aufsicht: Eingang am Dienstag, 1. Dezember 2026, acht Wochen: Dienstag, 26. Jänner 2027. -/
example : aufsichtsFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = tagNr 2027 1 26 := by
  decide

/-- Beispiel Wochenende: Eingang am Sonntag, 6. Dezember 2026, acht Wochen: Sonntag, 31. Jänner 2027; § 33 Abs 2 AVG verschiebt auf
    Montag, 1. Februar 2027. -/
example : aufsichtsFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 6) = tagNr 2027 2 1 := by
  decide

/-- Beispiel Postlauf: Das Ende ist Dienstag, 29. Dezember 2026. Übergabe an den Zustelldienst am 29. Dezember: rechtzeitig; am
    30. Dezember: nicht rechtzeitig (auch wenn der Antrag später eingelangt ist). -/
example :
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 29) = true ∧
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 30) = false := by
  decide

/-- Beispiel zwei Wochen: Zustellung am 1. Dezember 2026 ergibt den 15. Dezember 2026 als letzten Tag für das neue Angebot. -/
example : neuesAngebotFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 15 := by
  decide

end AustrianLawLean.WienWIWG
