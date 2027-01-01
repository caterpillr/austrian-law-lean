import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Antrag und Stellungnahme bei Windschutzanlagen (§ 3 Abs 3, § 5)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: § 3 Abs 3 und § 5 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `zwei_drittel_grenze`, `bgldforstausfg_stellungnahme_grenze`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`, Gesamttext in Kraft am 2. Jänner 2027. § 3 (`LBG40027099`) und § 5
(`LBG40027100`), beide seit 29. Oktober 2024 (LGBl. Nr. 68/2024). Die Fassungen davor sind nicht gelesen: für frühere Tage `none`.
Die Hemmung im Frühjahr 2020 kommt damit nicht vor.

## Annahmen (Lesarten)

* § 3 Abs 3 lit a: stellen alle Eigentümer der Grundstücke der Anlage den Antrag, sind sie berechtigt. Ob einer von mehreren allein
  berechtigt ist, sagt der Text nicht (`offen`, wenn nicht schon lit b greift).
* § 3 Abs 3 lit b: maßgeblich ist das Eigentum der Antragsteller zusammen („die Eigentümer …, deren Eigentum“); genau zwei Drittel genügen.
* § 5: „durch vier Wochen“ aufzulegen. Ob die Frist mit dem 28. Tag (Auflagebeginn + 27) oder nach § 32 Abs 2 AVG am gleich benannten
  Wochentag (Beginn + 28) endet, ist offen; dazwischen und bis zum nach § 33 Abs 2 AVG verschobenen Tag ist die Antwort `offen` (auch die Lesart, dass ein freies Ende nicht
  verschoben wird, bleibt damit offen).
* Eine verspätet eingelangte, mit der Post geschickte Stellungnahme ist `offen` (§ 33 Abs 3 AVG, Postlauf; die Aufgabe ist nicht Eingabe).

## Rechtsprechung

Keine Entscheidung gefunden: Suche im RIS nach dem Titel (Vwgh, Lvwg, Vfgh) und nach ‚ForstausführungsG Bgld § 3‘ in den Rechtssätzen
der Justiz (Abruf 1. Jänner 2027, 0 Treffer). Zu § 5 nicht nach der Norm gesucht.

## Befunde

* Wem kein Grund der Anlage gehört, der kann als Eigentümer im Windschutzgebiet den Antrag erst ab zwei Dritteln der Fläche stellen (`zwei_drittel_grenze`).

## Nicht modelliert

* § 3 Abs 1 Satz 1 und Abs 2 (Bewilligungspflicht, Abgrenzung des Gebiets im Antrag), § 4 (Projekt).
* § 5 Abs 1 Kundmachung und Verhandlung, Abs 2 Satz 2 (Übermittlung durch den Bürgermeister).
* §§ 6 bis 8 (Voraussetzungen der Bewilligung, Beginn erst nach Rechtskraft, Übergang des Nutzungsrechts).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldForstAusfG.Errichtung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Geltungsbeginn der abgebildeten Fassung. -/
def fassungAb : Datum := ⟨2024, 10, 29⟩

/-- Wie weit die Antragsteller Eigentümer der Grundstücke sind, auf denen die Anlage errichtet werden soll. -/
inductive Anlagengrund where
  | alle
  | teilweise
  | keine
  deriving DecidableEq, Repr

/-- Antwort zur Antragsberechtigung. -/
inductive Antrag where
  | berechtigt
  | nichtBerechtigt
  /-- § 3 Abs 1 Satz 2: gemeinsame Anlage im Zuge agrarischer Operationen, der Abschnitt gilt nicht. -/
  | abschnittNichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Antragsberechtigung. `eigenM2` ist die Fläche der Antragsteller im Windschutzgebiet, `gebietM2` die gesamte Fläche des
    Gebiets. Unmögliche Flächen und Stichtage, die älter als die Fassung sind, ergeben `none`.
    @key p3/abs1/satz2
    @key p3/abs3 -/
def antragsberechtigung (stichtag : Datum) (agrarischeOperation : Bool) (grund : Anlagengrund) (eigenM2 gebietM2 : Nat) : Option Antrag :=
  if !Datum.le fassungAb stichtag then none
  else if agrarischeOperation then some .abschnittNichtAnwendbar
  else if gebietM2 < eigenM2 || gebietM2 == 0 then none
  else if grund = .alle || 2 * gebietM2 ≤ 3 * eigenM2 then some .berechtigt
  else if grund = .teilweise then some .offen
  else some .nichtBerechtigt

/-- § 5 Abs 2: ist eine schriftliche Stellungnahme, die am Tag `eingang` einlangt, innerhalb der Auflegungsfrist? Vor dem Beginn der
    Auflage: `offen`. Gilt nur für Anlagen außerhalb agrarischer Operationen (§ 3 Abs 1 Satz 2 schließt für gemeinsame
    Anlagen im Zuge agrarischer Operationen den ganzen Abschnitt aus); die Funktion fragt nicht danach.
    @key p5/abs1/satz2
    @key p5/abs2/satz1
    @nicht-modelliert p3/abs1/satz1: die Bewilligungspflicht selbst; keine Zahl und keine Frist.
    @nicht-modelliert p3/abs2: Inhalt des Antrags (Abgrenzung des Windschutzgebiets); keine Zahl und keine Frist.
    @nicht-modelliert p5/abs1/satz1: Übermittlung des Projekts an den zuständigen Bürgermeister; Behördenpflicht ohne Frist.
    @nicht-modelliert p5/abs1/satz3: Kundmachung an den Amtstafeln; Behördenpflicht ohne Frist.
    @nicht-modelliert p5/abs1/satz4: Inhalt der Kundmachung (Verhandlung); keine Frist.
    @nicht-modelliert p5/abs2/satz2: Sammeln und Übermitteln durch den Bürgermeister; Behördenpflicht, „unmittelbar“ ohne Zahl. -/
def stellungnahmeRechtzeitig (auflageBeginn eingang : Datum) (perPost : Bool) : Option Wertung :=
  if !Datum.le fassungAb auflageBeginn then none
  else if !Datum.le auflageBeginn eingang then some .offen
  else if Datum.le eingang (Datum.plusTage auflageBeginn 27) then some .ja
  else if Datum.le eingang (fristendeAvg33 (Datum.plusTage auflageBeginn 28)) then some .offen
  else if perPost then some .offen
  else some .nein

/-- Grenze: zwei Drittel genügen, ein Quadratmeter weniger nicht. -/
theorem zwei_drittel_grenze :
    antragsberechtigung ⟨2027, 1, 2⟩ false .keine 20000 30000 = some .berechtigt ∧
    antragsberechtigung ⟨2027, 1, 2⟩ false .keine 19999 30000 = some .nichtBerechtigt := by decide

/-- Alle Eigentümer des Anlagengrundes sind berechtigt; ein Teil von ihnen ohne zwei Drittel ist offen. -/
theorem anlagengrund_antrag :
    antragsberechtigung ⟨2027, 1, 2⟩ false .alle 0 30000 = some .berechtigt ∧
    antragsberechtigung ⟨2027, 1, 2⟩ false .teilweise 0 30000 = some .offen := by decide

/-- Agrarische Operation, unmögliche Fläche, frühere Fassung. -/
theorem antrag_ausnahmen :
    antragsberechtigung ⟨2027, 1, 2⟩ true .alle 0 1 = some .abschnittNichtAnwendbar ∧
    antragsberechtigung ⟨2027, 1, 2⟩ false .keine 2 1 = none ∧
    antragsberechtigung ⟨2027, 1, 2⟩ false .alle 0 0 = none ∧
    antragsberechtigung ⟨2024, 10, 28⟩ false .alle 0 1 = none := by decide

/-- Auflage ab Montag, 1. März 2027: bis 28. März rechtzeitig, am 29. März (Ostermontag) und 30. März offen, am 31. März verspätet. -/
theorem bgldforstausfg_stellungnahme_grenze :
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ false = some .ja ∧
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ false = some .offen ∧
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ false = some .nein ∧
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true = some .offen := by
  decide +kernel

/-- Vor der Auflage offen; frühere Fassung ohne Antwort. -/
theorem stellungnahme_raender :
    stellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ false = some .offen ∧
    stellungnahmeRechtzeitig ⟨2024, 10, 28⟩ ⟨2024, 11, 1⟩ false = none := by
  decide +kernel

end AustrianLawLean.BgldForstAusfG.Errichtung
