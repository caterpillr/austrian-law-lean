import AustrianLawLean.TirBSFG.Befugnis

/-!
# Tiroler Bergsportführergesetz: Lehrgänge, Prüfungszulassung und Prüfungskommissionen (§§ 10, 11, 18, 19, 23, 24, 25e bis 25i)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 10 (`LTI40046078`, ab
3. Juli 2021), § 11 (`LTI40051523`, ab 16. November 2024), § 18 (`LTI40036527`, ab 1. Juli 2014), § 19 (`LTI40044666`, ab
30. Juli 2020), § 23 (`LTI40046083`, ab 3. Juli 2021), § 24 (`LTI40046084`, ab 3. Juli 2021), § 25e (`LTI40046088`, ab 3. Juli
2021), § 25f (`LTI40046089`, ab 3. Juli 2021), § 25g (`LTI40046097`, ab 3. Juli 2021), § 25h (`LTI40046098`, ab 3. Juli 2021),
§ 25i (`LTI40046099`, ab 3. Juli 2021).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 10 Abs 4** (Anfang): „Zu einem Ausbildungslehrgang dürfen nur Personen zugelassen werden, die das 18. Lebensjahr vollendet
  haben, über die körperliche Eignung sowie über jene Fertigkeiten und Kenntnisse im Bergsteigen und Schibergsteigen sowie im
  Sportklettern verfügen, die die erfolgreiche Ablegung der Berg- und Schiführerprüfung nach der Teilnahme am Ausbildungslehrgang
  erwarten lassen. Die körperliche Eignung ist durch ein höchstens drei Monate altes ärztliches Attest nachzuweisen.“
* **§ 10 Abs 4** (Nachweis): „Die erforderlichen Fertigkeiten und Kenntnisse sind durch einen Tourenbericht und die Ablegung der
  Eignungsprüfung nachzuweisen.“
* **§ 10 Abs 1** (Praktikum): „ein mindestens sechswöchiges Praktikum, im Zug dessen Tätigkeiten als Berg- und Schiführeranwärter
  (§ 14) im Rahmen von Berg- und Schitouren sowie Sportklettertätigkeiten auszuüben sind, zu absolvieren.“
* **§ 23 Abs 1** (Praktikum): „mindestens zehn verschiedene Schluchtentouren selbstständig durchzuführen und darüber Routentopos
  anzufertigen sowie ein mindestens zweiwöchiges Praktikum zu absolvieren. Diese hat in der Ausübung einer Schluchtenführertätigkeit
  unter der unmittelbaren Leitung und Aufsicht eines Schluchtenführers zu bestehen.“
* **§ 25g Abs 1** (Praktikum): „ein Praktikum im Ausmaß von mindestens 20 Stunden zu absolvieren. Dieses hat in der Ausübung einer
  Sportkletterlehrertätigkeit unter der unmittelbaren Leitung und Aufsicht eines Sportkletterlehrers oder eines Berg- und
  Schiführers zu bestehen.“
* **§ 10 Abs 1** (Verlängerung): „In begründeten Fällen kann die durch Verordnung nach Abs. 2 festzulegende Frist, binnen derer der
  Ausbildungslehrgang zu absolvieren ist, mit Bescheid des Präsidenten des Tiroler Bergsportführerverbandes um höchstens ein Jahr
  verlängert werden.“
* **§ 25e Abs 8**: „Die Bezirksverwaltungsbehörde kann einer Person auf deren Antrag die Nachsicht vom Erfordernis der Teilnahme am
  Ausbildungslehrgang für die Zulassung zur Prüfung nach § 25f erteilen, wenn auf Grund einer sonstigen Ausbildung und der
  bisherigen Tätigkeit dieser Person angenommen werden kann, dass sie über die entsprechenden Fertigkeiten und Kenntnisse verfügt.“
* **§ 11 Abs 4** (Kommission): „Zu weiteren Mitgliedern dürfen nur Personen bestellt werden, die die Tätigkeit als Berg- und
  Schiführer mindestens zwanzig Wochen ausgeübt haben.“
* **§ 24 Abs 4** (Zusammensetzung): „von denen eines jedenfalls Berg- und Schiführer, eines jedenfalls Schluchtenführer und eines
  Berg- und Schiführer und Schluchtenführer sein muss.“

## Annahmen und Lesarten

1. **Notwendige Bedingungen**: „Zu einem Ausbildungslehrgang dürfen nur Personen zugelassen werden“ nennt Voraussetzungen. Sind
   sie erfüllt, ist das Ergebnis `keinHindernis` (nach diesen Bestimmungen steht nichts entgegen), nicht ein Anspruch auf
   Zulassung (etwa bei begrenzten Plätzen). Das 18. Lebensjahr ist wie in `TirBSFG.Befugnis` mit dem Beginn des 18. Geburtstags
   vollendet (Lesart, siehe `Grundlagen.Lebensalter`).
2. **Alter des Attests**: ‚höchstens drei Monate‘ wird wie § 4 Abs 6 gerechnet (`Befugnis.frischBis`): am Tag, der drei Monate
   nach der Ausstellung liegt, noch gültig. Der Stichtag ist der Tag, an dem der Nachweis geprüft wird (`nachweisTag`); ob es der
   Tag des Antrags ist, sagt der Text nicht. Ein freier Tag verschiebt das Alter nicht (Lesart: Alter eines Dokuments, keine Frist
   für eine Handlung). § 18 Abs 4 (Bergwanderführer) verlangt kein Attest.
3. **Eignungsprüfung**: ‚Ablegung‘ als Nachweis der Fertigkeiten wird als Ablegung mit Erfolg gelesen. Wurde sie ohne Erfolg
   abgelegt, ist das Ergebnis `offen`. Grund für `offen` statt ‚abgelehnt‘: Das Gesetz nennt die ‚Ablegung‘; dass erst die bestandene Prüfung zur Teilnahme
   berechtigt, steht in § 1 Abs 4 der Tiroler Bergsportführerverordnung (gelesen, nicht modelliert) für den Berg- und
   Schiführer; § 17 Abs 1 und § 24i Abs 1 der Verordnung wenden ihn für Schluchtenführer und Sportkletterlehrer sinngemäß an.
4. **Praktikum**: ‚Sechswöchig‘ sind 42, ‚zweiwöchig‘ 14 Kalendertage (Lesart; ob Unterbrechungen zählen, sagt der Text nicht).
   Beim Schluchtenführer muss zu jeder der zehn Touren ein Routentopo vorliegen (zehn Topos). Ob die 14 Tage und die zehn Touren
   sich überschneiden dürfen, ist nicht geregelt und hier nicht geprüft.
   Beim Berg- und Schiführer verlangt § 10 Abs 1 die Tätigkeit als Anwärter; § 14 Abs 3 erlaubt Anwärtern manches ohne unmittelbare
   Aufsicht. Ohne sie ist das Ergebnis deshalb `offen` (die Aufsicht im Praktikum regelt § 4 Abs 3 der Verordnung, nicht modelliert).
5. **Verlängerung**: ‚Um höchstens ein Jahr‘ verlängert wird die durch Verordnung festgelegte Frist; das neue Ende liegt
   höchstens ein Jahr nach deren Ende, auch bei mehreren Bescheiden (Lesart).
6. **Prüfungszulassung**: Der Text verlangt die **Teilnahme** am Lehrgang, nicht dessen erfolgreichen Abschluss (Lesart, nah am
   Wortlaut; dass jeder Abschnitt den erfolgreichen vorherigen voraussetzt, steht in den Lehrgangsbestimmungen). Die
   Ergänzungsprüfung nach dem Tiroler EU-Berufsangelegenheiten-Gesetz nennen §§ 11, 19, 24 und 25h, nicht § 25f; die Nachsicht
   (§ 25e Abs 8) nennt nur § 25f.
7. **Kommissionen**: Die drei (§ 19: zwei) weiteren Mitglieder werden durch ihre Berufsqualifikationen beschrieben; „eines … eines
   … eines“ wird als drei verschiedene Personen gelesen. Ein Mitglied kann beide Qualifikationen haben.

Die Tiroler Bergsportführerverordnung (Gesetzesnummer 10000275) regelt Näheres, unter anderem welche Ausbildungen und
Prüfungen andere ersetzen (§§ 25, 26) und die Aufsicht im Praktikum (§ 4 Abs 3). Sie ist nicht modelliert; eine Ersetzung ist
Eingabe. Die Novelle LGBl. Nr. 102/2026 dieser Verordnung (kundgemacht 21. Dezember 2026, in Kraft mit dem Ablauf dieses Tages) ist gelesen:
*Sie ändert § 12 Abs 1 (Bergwanderführer-Lehrgang 14 bis 18 statt 12 bis 16 Tage), § 30 Abs 2 und § 30b Abs 2 (Abzeichen) und
ersetzt die Anlagen; die hier gerechneten Funktionen ändert sie nicht.*

## Befunde

* Ein ärztliches Attest verlangt das Gesetz für jeden Lehrgang außer dem zum Bergwanderführer (`attest_nur_bergwander_entbehrlich`).
* Die Nachsicht von der Lehrgangsteilnahme hilft nur bei der Anwärterprüfung (`nachsicht_hilft_nur_dem_anwaerter`).

## Geltungsbeginn

Jede Funktion mit Stichtag antwortet vor dem ersten Tag der gelesenen Fassung der jeweiligen Bestimmung mit `nichtGeregelt`. Die
früheren Fassungen (§ 10 seit 2008 mehrfach, § 11 seit 2014, § 18, § 19 seit 2014, § 23, § 24, §§ 25e und 25f seit 2014) sind nicht
gelesen. Der Übergang für Prüfungen nach dem Tiroler Bergführergesetz (§ 38 Abs 2) steht in `TirBSFG.Verleihung`.

## Rechtsprechung

Abfrage `judikatur "BergsportführerG Tir 1998"` und `judikatur "BergsportführerG Tir"`: Vwgh je 5, Lvwg 13 und 14 Treffer, Vfgh und
Justiz 0. Zu Anerkennung von Ausbildung und Prüfung (§ 10 Abs 8, § 11 Abs 7) LVwG Tirol 20. 2. 2025, LVwG-2024/29/0071-16,
ECLI:AT:LVWGTI:2025:LVwG.2024.29.0071.16 (nur teilweise Anerkennung der Ausbildung als Heeresbergführer); die Gleichwertigkeit ist
hier eine Eingabe.

## Nicht modelliert

* **§ 10 Abs 2, 3, 6 und 7, § 11 Abs 2, 3, 6, § 18 Abs 2 und 3, § 23 Abs 2, 3, 6 und 7, § 25e Abs 2, 3 und 6, § 25g Abs 2, 3 und 5,
  § 25h Abs 2, 3 und 5**: Verordnungsermächtigungen, Lehrstoff und Prüfungsgegenstände (Kataloge) und die Ersetzung durch
  Verordnung (die Ersetzung ist Eingabe).
* **§ 10 Abs 5 und 8, § 23 Abs 5 und 8, § 25e Abs 5 und 7, § 11 Abs 7**: Bescheid und Anerkennung (die Anerkennung ist Eingabe).
* **§ 11 Abs 5**: Ende und Widerruf einer Bestellung zur Kommission.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p10@LTI40046078/abs2: Verordnung über den Lehrgang
@nicht-modelliert 10000261/p10@LTI40046078/abs3: Lehrstoff, Katalog
@nicht-modelliert 10000261/p10@LTI40046078/abs4/satz4: zuständige Kommission
@nicht-modelliert 10000261/p23@LTI40046083/abs4/satz4: zuständige Kommission
@nicht-modelliert 10000261/p25g@LTI40046097/abs4/satz4: zuständige Kommission
@nicht-modelliert 10000261/p25g@LTI40046097/abs4/satz5: sinngemäße Geltung von § 25e Abs 5 bis 7 (Bescheid, Ersetzung, Anerkennung)
@nicht-modelliert 10000261/p10@LTI40046078/abs5: Bescheidform der Ablehnung
@nicht-modelliert 10000261/p10@LTI40046078/abs6: Verordnungsermächtigung
@nicht-modelliert 10000261/p10@LTI40046078/abs7: Verordnung über die Ersetzung, Ersetzung ist Eingabe
@nicht-modelliert 10000261/p10@LTI40046078/abs8: Anerkennung mit Bescheid, Gleichwertigkeit ist Eingabe
@nicht-modelliert 10000261/p11@LTI40051523/abs2: Verordnung über die Prüfung
@nicht-modelliert 10000261/p11@LTI40051523/abs3: Prüfungsgegenstände, Katalog
@nicht-modelliert 10000261/p11@LTI40051523/abs5: Ende und Widerruf der Bestellung
@nicht-modelliert 10000261/p11@LTI40051523/abs6: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p11@LTI40051523/abs7: Anerkennung mit Bescheid, Gleichwertigkeit ist Eingabe
@nicht-modelliert 10000261/p18@LTI40036527/abs2: Verordnung über den Lehrgang
@nicht-modelliert 10000261/p18@LTI40036527/abs3: Lehrstoff, Katalog
@nicht-modelliert 10000261/p18@LTI40036527/abs5: sinngemäße Anerkennung
@nicht-modelliert 10000261/p19@LTI40044666/abs2: Verordnung über die Prüfung
@nicht-modelliert 10000261/p19@LTI40044666/abs3: Prüfungsgegenstände, Katalog
@nicht-modelliert 10000261/p19@LTI40044666/abs5: sinngemäße Anerkennung
@nicht-modelliert 10000261/p23@LTI40046083/abs2: Verordnung über den Lehrgang
@nicht-modelliert 10000261/p23@LTI40046083/abs3: Lehrstoff, Katalog
@nicht-modelliert 10000261/p23@LTI40046083/abs5: Bescheidform der Ablehnung
@nicht-modelliert 10000261/p23@LTI40046083/abs6: Verordnungsermächtigung
@nicht-modelliert 10000261/p23@LTI40046083/abs7: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p23@LTI40046083/abs8: sinngemäße Anerkennung
@nicht-modelliert 10000261/p24@LTI40046084/abs2: Verordnung über die Prüfung
@nicht-modelliert 10000261/p24@LTI40046084/abs3: Prüfungsgegenstände, Katalog
@nicht-modelliert 10000261/p24@LTI40046084/abs5: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p24@LTI40046084/abs6: sinngemäße Anerkennung
@nicht-modelliert 10000261/p25e@LTI40046088/abs2: Verordnung über den Lehrgang
@nicht-modelliert 10000261/p25e@LTI40046088/abs3: Lehrstoff, Katalog
@nicht-modelliert 10000261/p25e@LTI40046088/abs5: Bescheidform der Ablehnung
@nicht-modelliert 10000261/p25e@LTI40046088/abs6: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p25e@LTI40046088/abs7: sinngemäße Anerkennung
@nicht-modelliert 10000261/p25f@LTI40046089/abs2: Verordnung über die Prüfung
@nicht-modelliert 10000261/p25f@LTI40046089/abs3: Prüfungsgegenstände, Katalog
@nicht-modelliert 10000261/p25f@LTI40046089/abs4: Zuständige Kommission
@nicht-modelliert 10000261/p25f@LTI40046089/abs5: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p25f@LTI40046089/abs6: sinngemäße Anerkennung
@nicht-modelliert 10000261/p25g@LTI40046097/abs2: Verordnung über den Lehrgang
@nicht-modelliert 10000261/p25g@LTI40046097/abs3: Lehrstoff, Katalog
@nicht-modelliert 10000261/p25g@LTI40046097/abs5: Verordnungsermächtigung
@nicht-modelliert 10000261/p25h@LTI40046098/abs2: Verordnung über die Prüfung
@nicht-modelliert 10000261/p25h@LTI40046098/abs3: Prüfungsgegenstände, Katalog
@nicht-modelliert 10000261/p25h@LTI40046098/abs4: Zuständige Kommission
@nicht-modelliert 10000261/p25h@LTI40046098/abs5: Verordnung über die Ersetzung
@nicht-modelliert 10000261/p25h@LTI40046098/abs6: sinngemäße Anerkennung
@nicht-modelliert 10000261/p10@LTI40046078/abs1/satz1: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p10@LTI40046078/abs1/satz2: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p10@LTI40046078/abs1/satz3: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p11@LTI40051523/abs4/satz1: Prüfung vor der Kommission und Vorsitz, ohne Rechnung
@nicht-modelliert 10000261/p11@LTI40051523/abs4/satz4: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p11@LTI40051523/abs4/satz5: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p18@LTI40036527/abs1/satz1: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p18@LTI40036527/abs1/satz2: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p18@LTI40036527/abs1/satz3: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p19@LTI40044666/abs4/satz1: Prüfung vor der Kommission und Vorsitz, ohne Rechnung
@nicht-modelliert 10000261/p19@LTI40044666/abs4/satz4: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p19@LTI40044666/abs4/satz5: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p19@LTI40044666/abs4/satz6: Ende und Widerruf der Bestellung wie in § 11 Abs 5
@nicht-modelliert 10000261/p23@LTI40046083/abs1/satz1: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p23@LTI40046083/abs1/satz2: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p23@LTI40046083/abs1/satz3: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p24@LTI40046084/abs4/satz1: Prüfung vor der Kommission und Vorsitz, ohne Rechnung
@nicht-modelliert 10000261/p24@LTI40046084/abs4/satz4: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p24@LTI40046084/abs4/satz5: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p24@LTI40046084/abs4/satz6: Ende und Widerruf der Bestellung wie in § 11 Abs 5
@nicht-modelliert 10000261/p25e@LTI40046088/abs1/satz1: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25e@LTI40046088/abs1/satz2: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25e@LTI40046088/abs1/satz3: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25g@LTI40046097/abs1/satz1: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25g@LTI40046097/abs1/satz2: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25g@LTI40046097/abs1/satz3: Aufgabe des Verbands, Ausbildungsziel und Gliederung in Abschnitte
@nicht-modelliert 10000261/p25i@LTI40046099/abs1/satz1: eigene Prüfungskommission als Organ, ohne Rechnung
@nicht-modelliert 10000261/p25i@LTI40046099/abs2/satz2: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p25i@LTI40046099/abs2/satz3: Bestellung von Ersatzmitgliedern
@nicht-modelliert 10000261/p25i@LTI40046099/abs2/satz4: Ende und Widerruf der Bestellung wie in § 11 Abs 5
-/

-- Modultabelle: §§ 10, 11, 18, 19, 23, 24, 25e bis 25i Tiroler Bergsportführergesetz (Lehrgänge, Prüfungen, Kommissionen) | `attest_grenze`, `lehrgang_achtzehn_grenze`

namespace AustrianLawLean.TirBSFG.Ausbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirBSFG.Befugnis (volljaehrig frischBis)

/-- Die fünf Ausbildungswege des Gesetzes: Berg- und Schiführer (§§ 10, 11), Bergwanderführer (§§ 18, 19), Schluchtenführer
(§§ 23, 24), Sportkletterlehreranwärter (§§ 25e, 25f) und Sportkletterlehrer (§§ 25g, 25h). -/
inductive Kurs where
  | bergUndSchifuehrer
  | bergwanderfuehrer
  | schluchtenfuehrer
  | sportkletteranwaerter
  | sportkletterlehrer
  deriving DecidableEq, Repr

/-! ## Zulassung zum Ausbildungslehrgang -/

/-- Erster Tag der gelesenen Fassung der Lehrgangsbestimmung. -/
def lehrgangAb : Kurs → Datum
  | .bergwanderfuehrer => ⟨2014, 7, 1⟩
  | _ => ⟨2021, 7, 3⟩

/-- Ein ärztliches Attest verlangen §§ 10, 23, 25e und 25g, nicht § 18. -/
def brauchtAttest : Kurs → Bool
  | .bergwanderfuehrer => false
  | _ => true

/-- Einen Tourenbericht verlangen nur §§ 10 und 23. -/
def brauchtTourenbericht : Kurs → Bool
  | .bergUndSchifuehrer | .schluchtenfuehrer => true
  | _ => false

/-- Eine Eignungsprüfung verlangen §§ 10, 23 und 25g. -/
def brauchtEignungspruefung : Kurs → Bool
  | .bergUndSchifuehrer | .schluchtenfuehrer | .sportkletterlehrer => true
  | _ => false

/-- § 25g Abs 4: Nur der Lehrgang zum Sportkletterlehrer setzt die Anwärterprüfung voraus. -/
def brauchtAnwaerterpruefung : Kurs → Bool
  | .sportkletterlehrer => true
  | _ => false

/-- Stand der Eignungsprüfung (Tatsache). -/
inductive Eignungstest where
  | nichtAbgelegt
  | ohneErfolg
  | bestanden
  deriving DecidableEq, Repr

/-- Womit die Sportkletterlehreranwärterprüfung nachgewiesen ist (Tatsache). Neben der eigenen Prüfung genügt eine, die sie nach
der Verordnung der Landesregierung ersetzt (§ 25f Abs 5; nach § 26 Abs 7 und 8 der Tiroler Bergsportführerverordnung etwa die
Berg- und Schiführerprüfung), oder eine mit Bescheid anerkannte (§ 25f Abs 6 mit § 11 Abs 7). -/
inductive Anwaerternachweis where
  | abgelegt
  | ersetzt
  | anerkannt
  | keiner
  deriving DecidableEq, Repr

/-- Die Angaben zu einem Bewerber um die Zulassung zu einem Ausbildungslehrgang. -/
structure Bewerber where
  geburtstag : Datum
  /-- Tag, an dem die Nachweise geprüft werden. -/
  nachweisTag : Datum
  /-- Körperliche Eignung (Wertung). -/
  koerperlich : Wertung
  /-- Ausstellungsdatum des ärztlichen Attests, `none` = keines vorgelegt. -/
  attest : Option Datum
  /-- Fertigkeiten und Kenntnisse, die den Prüfungserfolg erwarten lassen (Wertung). -/
  koennen : Wertung
  tourenbericht : Bool
  eignungstest : Eignungstest
  /-- Sportkletterlehreranwärterprüfung (nur § 25g). -/
  anwaerterpruefung : Anwaerternachweis

/-- Ergebnis der Zulassungsprüfung. -/
inductive Zulassung where
  /-- Prüfungstag vor dem ersten Tag der gelesenen Fassung. -/
  | nichtGeregelt
  /-- Eine Voraussetzung fehlt feststehend: Die Ablehnung ist mit Bescheid auszusprechen. -/
  | abgelehnt
  /-- Ein verlangter Nachweis fehlt oder das Attest ist älter als drei Monate. -/
  | nachweisFehlt
  /-- Die offenen Wertungen oder eine erfolglose Eignungsprüfung entscheiden. -/
  | offen
  /-- Nach diesen Voraussetzungen steht der Zulassung nichts entgegen. -/
  | keinHindernis
  deriving DecidableEq, Repr

/-- §§ 10 Abs 4, 18 Abs 4, 23 Abs 4, 25e Abs 4, 25g Abs 4: Zulassung zum Ausbildungslehrgang.

@key 10000261/p10@LTI40046078/abs4/satz1-3
@key 10000261/p18@LTI40036527/abs4/satz1-2
@key 10000261/p23@LTI40046083/abs4/satz1-3
@key 10000261/p25e@LTI40046088/abs4/satz1-2
@key 10000261/p25g@LTI40046097/abs4/satz1-3 -/
def lehrgang (k : Kurs) (b : Bewerber) : Zulassung :=
  if b.nachweisTag.lt (lehrgangAb k) then .nichtGeregelt
  else if !volljaehrig b.geburtstag b.nachweisTag || b.koerperlich == .nein || b.koennen == .nein
      || (brauchtAnwaerterpruefung k && b.anwaerterpruefung == .keiner) then .abgelehnt
  else if (brauchtAttest k && !frischBis b.attest b.nachweisTag)
      || (brauchtTourenbericht k && !b.tourenbericht)
      || (brauchtEignungspruefung k && b.eignungstest == .nichtAbgelegt) then .nachweisFehlt
  else if (brauchtEignungspruefung k && b.eignungstest == .ohneErfolg) || b.koerperlich != .ja || b.koennen != .ja then .offen
  else .keinHindernis

/-! ## Praktikum -/

/-- Angaben zum Praktikum; gezählt wird nur, was während der Zeit der Ausbildung absolviert wurde. `tage` = Kalendertage, `stunden` = Stunden, `touren` = verschiedene selbstständig
durchgeführte Schluchtentouren, `topos` = dazu angefertigte Routentopos. -/
structure Praktikum where
  tage : Nat
  stunden : Nat
  touren : Nat
  topos : Nat
  /-- Als Berg- und Schiführeranwärter (§ 14) absolviert (§ 10). -/
  alsAnwaerter : Bool
  /-- Unter unmittelbarer Leitung und Aufsicht der verlangten Person (§§ 23, 25g; beim Berg- und Schiführer verlangt das § 4
  Abs 3 der Tiroler Bergsportführerverordnung). -/
  unterAufsicht : Bool

/-- Stand des Praktikums. -/
inductive PraktikumStand where
  /-- § 18 und § 25e nennen kein Praktikum. -/
  | keinesVorgeschrieben
  | erfuellt
  | nichtErfuellt
  /-- Der Text lässt es offen (Berg- und Schiführer ohne unmittelbare Aufsicht). -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 10 Abs 1, 23 Abs 1, 25g Abs 1: Ist das Praktikum erfüllt?

@key 10000261/p10@LTI40046078/abs1/satz5
@key 10000261/p23@LTI40046083/abs1/satz5-6
@key 10000261/p25g@LTI40046097/abs1/satz5-6 -/
def praktikum (k : Kurs) (p : Praktikum) : PraktikumStand :=
  match k with
  | .bergUndSchifuehrer =>
    if 42 ≤ p.tage && p.alsAnwaerter then (if p.unterAufsicht then .erfuellt else .offen) else .nichtErfuellt
  | .schluchtenfuehrer =>
    if 10 ≤ p.touren && 10 ≤ p.topos && 14 ≤ p.tage && p.unterAufsicht then .erfuellt else .nichtErfuellt
  | .sportkletterlehrer => if 20 ≤ p.stunden && p.unterAufsicht then .erfuellt else .nichtErfuellt
  | .bergwanderfuehrer | .sportkletteranwaerter => .keinesVorgeschrieben

/-! ## Abschnitte und Fristverlängerung -/

/-- §§ 10, 18, 23, 25e, 25g Abs 1: Ist die Zulassung zum Abschnitt `n` (ab 1) nach der Reihenfolge möglich, wenn die ersten
`erfolgreich` Abschnitte mit Erfolg besucht wurden? Jeder Abschnitt setzt den erfolgreichen vorherigen voraus. `true` heißt: nach
dieser Regel nicht ausgeschlossen. Einen Abschnitt 0 gibt es nicht (`none`).

@key 10000261/p10@LTI40046078/abs1/satz4
@key 10000261/p18@LTI40036527/abs1/satz4
@key 10000261/p23@LTI40046083/abs1/satz4
@key 10000261/p25e@LTI40046088/abs1/satz4
@key 10000261/p25g@LTI40046097/abs1/satz4 -/
def abschnittMoeglich (n erfolgreich : Nat) : Option Bool :=
  if n = 0 then none else some (n - 1 ≤ erfolgreich)

/-- §§ 10, 18, 23, 25e, 25g Abs 1: Darf die Ausbildungsfrist mit Bescheid bis `neu` verlängert werden? `verordnungsEnde` ist das
Ende der durch Verordnung festgelegten Frist, nicht das einer schon verlängerten: Das eine Jahr gilt insgesamt. `begruendet` ist
die Wertung ‚begründeter Fall‘. Mehr als ein Jahr ist nie gedeckt, und ein `neu`, das nicht nach `verordnungsEnde` liegt, ist
keine Verlängerung (`nein`).

@key 10000261/p10@LTI40046078/abs1/satz6
@key 10000261/p18@LTI40036527/abs1/satz5
@key 10000261/p23@LTI40046083/abs1/satz7
@key 10000261/p25e@LTI40046088/abs1/satz5
@key 10000261/p25g@LTI40046097/abs1/satz7 -/
def verlaengerung (verordnungsEnde neu : Datum) (begruendet : Wertung) : Wertung :=
  if !verordnungsEnde.lt neu || (verordnungsEnde.plusJahre 1).lt neu then .nein else begruendet

/-! ## Zulassung zur Prüfung -/

/-- Erster Tag der gelesenen Fassung der Prüfungszulassung. -/
def pruefungAb : Kurs → Datum
  | .bergUndSchifuehrer => ⟨2024, 11, 16⟩
  | .bergwanderfuehrer => ⟨2020, 7, 30⟩
  | _ => ⟨2021, 7, 3⟩

/-- Die Ergänzungsprüfung nach dem Tiroler EU-Berufsangelegenheiten-Gesetz nennen §§ 11, 19, 24 und 25h, § 25f nicht. -/
def ergaenzungspruefungGenannt : Kurs → Bool
  | .sportkletteranwaerter => false
  | _ => true

/-- Die Nachsicht von der Lehrgangsteilnahme (§ 25e Abs 8) gibt es nur für die Anwärterprüfung. -/
def nachsichtGenannt : Kurs → Bool
  | .sportkletteranwaerter => true
  | _ => false

/-- Angaben zur Zulassung zur Prüfung. -/
structure Pruefungsbewerber where
  /-- Am Ausbildungslehrgang teilgenommen. -/
  teilgenommen : Bool
  /-- Eine anerkannte Ausbildung ersetzt den Lehrgang (Wertung; ‚soweit‘). -/
  ersetzt : Wertung
  /-- Eine Ergänzungsprüfung nach dem EU-Berufsangelegenheiten-Gesetz ist abzulegen. -/
  ergaenzungspruefung : Bool
  /-- Nachsicht nach § 25e Abs 8 erteilt. -/
  nachsicht : Bool

/-- §§ 11 Abs 1, 19 Abs 1, 24 Abs 1, 25f Abs 1, 25h Abs 1: Zulassung zur Prüfung.

@key 10000261/p11@LTI40051523/abs1/satz1-2
@key 10000261/p19@LTI40044666/abs1/satz1-2
@key 10000261/p24@LTI40046084/abs1/satz1-2
@key 10000261/p25f@LTI40046089/abs1/satz1-2
@key 10000261/p25h@LTI40046098/abs1/satz1-2 -/
def pruefung (k : Kurs) (stichtag : Datum) (p : Pruefungsbewerber) : Zulassung :=
  if stichtag.lt (pruefungAb k) then .nichtGeregelt
  else if p.teilgenommen || p.ersetzt == .ja || (ergaenzungspruefungGenannt k && p.ergaenzungspruefung)
      || (nachsichtGenannt k && p.nachsicht) then .keinHindernis
  else if p.ersetzt == .offen then .offen
  else .abgelehnt

/-- § 25e Abs 8: Nachsicht von der Lehrgangsteilnahme. Sie ‚kann‘ erteilt werden; die Annahme über die Fertigkeiten ist
die Wertung `annahmeMoeglich`, das Ermessen die Wertung `ermessen`. Ohne Antrag oder ohne die Annahme keine Nachsicht.

@key 10000261/p25e@LTI40046088/abs8 -/
def nachsicht (antrag : Bool) (annahmeMoeglich ermessen : Wertung) : Wertung :=
  if !antrag then .nein else annahmeMoeglich.und ermessen

/-! ## Prüfungskommissionen -/

/-- Qualifikationen eines weiteren Mitglieds. -/
structure Mitglied where
  berg : Bool
  wander : Bool
  schlucht : Bool
  kletter : Bool
  /-- Wochen der Ausübung der Tätigkeit. -/
  wochen : Nat

/-- §§ 11 Abs 4, 19 Abs 4, 24 Abs 4, 25i Abs 2: mindestens zwanzig Wochen ausgeübt (notwendige Bedingung).

@key 10000261/p11@LTI40051523/abs4/satz3 -/
def genugWochen (m : Mitglied) : Bool := 20 ≤ m.wochen

/-- § 11 Abs 4: drei weitere Mitglieder, jedes Berg- und Schiführer mit zwanzig Wochen.

@key 10000261/p11@LTI40051523/abs4/satz2 -/
def kommissionBerg (l : List Mitglied) : Bool :=
  l.length == 3 && l.all (fun m => m.berg && genugWochen m)

/-- § 19 Abs 4: zwei weitere Mitglieder, eines Berg- und Schiführer und eines Bergwanderführer.

@key 10000261/p19@LTI40044666/abs4/satz2-3 -/
def kommissionBergwander (a b : Mitglied) : Bool :=
  genugWochen a && genugWochen b && ((a.berg && b.wander) || (b.berg && a.wander))

/-- Drei verschiedene Personen decken die drei Rollen in irgendeiner Reihenfolge ab. -/
def dreiRollen (p q r : Mitglied → Bool) (a b c : Mitglied) : Bool :=
  (p a && q b && r c) || (p a && q c && r b) || (p b && q a && r c) || (p b && q c && r a)
    || (p c && q a && r b) || (p c && q b && r a)

/-- § 24 Abs 4: drei weitere Mitglieder: eines Berg- und Schiführer, eines Schluchtenführer, eines beides.

@key 10000261/p24@LTI40046084/abs4/satz2-3 -/
def kommissionSchlucht (a b c : Mitglied) : Bool :=
  genugWochen a && genugWochen b && genugWochen c
    && dreiRollen (·.berg) (·.schlucht) (fun m => m.berg && m.schlucht) a b c

/-- § 25i Abs 1 und 2: drei weitere Mitglieder: eines Berg- und Schiführer, eines Sportkletterlehrer, eines eines der beiden.

@key 10000261/p25i@LTI40046099/abs1/satz2
@key 10000261/p25i@LTI40046099/abs2/satz1 -/
def kommissionKletter (a b c : Mitglied) : Bool :=
  genugWochen a && genugWochen b && genugWochen c
    && dreiRollen (·.berg) (·.kletter) (fun m => m.berg || m.kletter) a b c

/-! ## Muster und Sätze -/

/-- Muster: 20 Jahre, frisches Attest, alles nachgewiesen, beide Wertungen bejaht (Muster, nicht Voreinstellung). -/
def musterBewerber : Bewerber :=
  { geburtstag := ⟨2006, 3, 1⟩, nachweisTag := ⟨2026, 6, 1⟩, koerperlich := .ja, attest := some ⟨2026, 5, 1⟩, koennen := .ja,
    tourenbericht := true, eignungstest := .bestanden, anwaerterpruefung := .abgelegt }

/-- Ein Muster, das in allen fünf Wegen zugelassen werden kann. -/
example : lehrgang .bergUndSchifuehrer musterBewerber = .keinHindernis ∧ lehrgang .bergwanderfuehrer musterBewerber = .keinHindernis
    ∧ lehrgang .schluchtenfuehrer musterBewerber = .keinHindernis ∧ lehrgang .sportkletteranwaerter musterBewerber = .keinHindernis
    ∧ lehrgang .sportkletterlehrer musterBewerber = .keinHindernis := by decide +kernel

/-- Ohne Attest fehlt der Nachweis in allen Wegen außer beim Bergwanderführer (§ 18 Abs 4). Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem attest_nur_bergwander_entbehrlich (k : Kurs) :
    lehrgang k { musterBewerber with attest := none }
      = if k = .bergwanderfuehrer then .keinHindernis else .nachweisFehlt := by
  cases k <;> decide +kernel

example : lehrgang .bergwanderfuehrer { musterBewerber with attest := none } = .keinHindernis :=
  by simpa using attest_nur_bergwander_entbehrlich .bergwanderfuehrer

/-- Das Attest ist am Tag drei Monate nach der Ausstellung noch gültig, einen Tag später nicht mehr. -/
theorem attest_grenze :
    lehrgang .schluchtenfuehrer { musterBewerber with attest := some ⟨2026, 3, 1⟩ } = .keinHindernis ∧
    lehrgang .schluchtenfuehrer { musterBewerber with attest := some ⟨2026, 2, 28⟩ } = .nachweisFehlt := by
  decide +kernel

/-- Die Altersgrenze liegt am 18. Geburtstag. -/
theorem lehrgang_achtzehn_grenze :
    lehrgang .bergUndSchifuehrer { musterBewerber with geburtstag := ⟨2008, 6, 1⟩ } = .keinHindernis ∧
    lehrgang .bergUndSchifuehrer { musterBewerber with geburtstag := ⟨2008, 6, 2⟩ } = .abgelehnt := by
  decide +kernel

/-- Die Anwärterprüfung ist nur für den Lehrgang zum Sportkletterlehrer eine Voraussetzung. -/
theorem anwaerterpruefung_nur_fuer_sportkletterlehrer (k : Kurs) :
    lehrgang k { musterBewerber with anwaerterpruefung := .keiner }
      = if k = .sportkletterlehrer then .abgelehnt else .keinHindernis := by
  cases k <;> decide +kernel

/-- Eine ersetzende oder anerkannte Prüfung steht der eigenen gleich. -/
theorem anwaerterpruefung_ersetzt_oder_anerkannt :
    lehrgang .sportkletterlehrer { musterBewerber with anwaerterpruefung := .ersetzt } = .keinHindernis ∧
    lehrgang .sportkletterlehrer { musterBewerber with anwaerterpruefung := .anerkannt } = .keinHindernis := by
  decide +kernel

/-- Eine erfolglose Eignungsprüfung lässt offen, wo eine verlangt ist, und schadet sonst nicht. -/
theorem eignungstest_ohne_erfolg (k : Kurs) :
    lehrgang k { musterBewerber with eignungstest := .ohneErfolg }
      = if brauchtEignungspruefung k = true then .offen else .keinHindernis := by
  cases k <;> decide +kernel

/-- Vor der gelesenen Fassung wird nichts beantwortet. -/
theorem lehrgang_fassungsgrenze :
    lehrgang .bergUndSchifuehrer { musterBewerber with nachweisTag := ⟨2021, 7, 2⟩ } = .nichtGeregelt ∧
    lehrgang .bergwanderfuehrer { musterBewerber with geburtstag := ⟨1990, 1, 1⟩, nachweisTag := ⟨2014, 7, 1⟩ } = .keinHindernis ∧
    lehrgang .bergwanderfuehrer { musterBewerber with nachweisTag := ⟨2014, 6, 30⟩ } = .nichtGeregelt := by
  decide +kernel

/-- Praktikum: sechs Wochen (42 Tage) als Anwärter, zehn Touren mit Topos und 14 Tage unter Aufsicht, 20 Stunden unter Aufsicht. -/
theorem praktikum_grenzen :
    praktikum .bergUndSchifuehrer ⟨42, 0, 0, 0, true, true⟩ = .erfuellt ∧
    praktikum .bergUndSchifuehrer ⟨41, 0, 0, 0, true, true⟩ = .nichtErfuellt ∧
    praktikum .bergUndSchifuehrer ⟨42, 0, 0, 0, false, true⟩ = .nichtErfuellt ∧
    praktikum .bergUndSchifuehrer ⟨42, 0, 0, 0, true, false⟩ = .offen ∧
    praktikum .schluchtenfuehrer ⟨14, 0, 10, 10, false, true⟩ = .erfuellt ∧
    praktikum .schluchtenfuehrer ⟨13, 0, 10, 10, false, true⟩ = .nichtErfuellt ∧
    praktikum .schluchtenfuehrer ⟨14, 0, 9, 10, false, true⟩ = .nichtErfuellt ∧
    praktikum .schluchtenfuehrer ⟨14, 0, 10, 9, false, true⟩ = .nichtErfuellt ∧
    praktikum .schluchtenfuehrer ⟨14, 0, 10, 10, false, false⟩ = .nichtErfuellt ∧
    praktikum .sportkletterlehrer ⟨0, 20, 0, 0, false, true⟩ = .erfuellt ∧
    praktikum .sportkletterlehrer ⟨0, 19, 0, 0, false, true⟩ = .nichtErfuellt ∧
    praktikum .sportkletterlehrer ⟨0, 20, 0, 0, false, false⟩ = .nichtErfuellt := by
  decide

/-- Bergwanderführer und Sportkletterlehreranwärter haben kein gesetzliches Praktikum. (Ausgewiesen: entfaltet die Definition.) -/
theorem praktikum_keines (p : Praktikum) :
    praktikum .bergwanderfuehrer p = .keinesVorgeschrieben ∧ praktikum .sportkletteranwaerter p = .keinesVorgeschrieben :=
  ⟨rfl, rfl⟩

example : praktikum .bergwanderfuehrer ⟨0, 0, 0, 0, false, false⟩ = .keinesVorgeschrieben := (praktikum_keines _).1

/-- Abschnitt 1 geht immer, Abschnitt 3 erst nach zwei erfolgreichen. -/
theorem abschnitt_reihenfolge :
    abschnittMoeglich 1 0 = some true ∧ abschnittMoeglich 3 1 = some false ∧ abschnittMoeglich 3 2 = some true
    ∧ abschnittMoeglich 0 0 = none := by decide

/-- Die Verlängerung bis genau ein Jahr ist in einem begründeten Fall gedeckt, ein Tag mehr nie. -/
theorem tirbsfg_verlaengerung_grenze (w : Wertung) :
    verlaengerung ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ w = w ∧ verlaengerung ⟨2026, 6, 30⟩ ⟨2027, 7, 1⟩ w = .nein := by
  have h1 : (Datum.plusJahre ⟨2026, 6, 30⟩ 1).lt ⟨2027, 6, 30⟩ = false := by decide +kernel
  have h2 : (Datum.plusJahre ⟨2026, 6, 30⟩ 1).lt ⟨2027, 7, 1⟩ = true := by decide +kernel
  have h3 : Datum.lt ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = true := by decide +kernel
  have h4 : Datum.lt ⟨2026, 6, 30⟩ ⟨2027, 7, 1⟩ = true := by decide +kernel
  constructor <;> simp [verlaengerung, h1, h2, h3, h4]

/-- Ein Ende, das nicht nach dem der Verordnung liegt, ist keine Verlängerung. -/
theorem verlaengerung_nicht_verkuerzen :
    verlaengerung ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ .ja = .nein ∧ verlaengerung ⟨2026, 6, 30⟩ ⟨2026, 1, 1⟩ .ja = .nein := by
  decide +kernel

example : verlaengerung ⟨2026, 6, 30⟩ ⟨2027, 1, 31⟩ .ja = .ja := by decide +kernel

/-- Muster ohne Lehrgang und ohne Ersatz. -/
def musterOhne : Pruefungsbewerber := { teilgenommen := false, ersetzt := .nein, ergaenzungspruefung := false, nachsicht := false }

/-- Ohne Teilnahme, Ersatz, Ergänzungsprüfung und Nachsicht wird die Zulassung in allen Wegen abgelehnt. -/
theorem pruefung_ohne_alles (k : Kurs) : pruefung k ⟨2026, 6, 1⟩ musterOhne = .abgelehnt := by
  cases k <;> decide +kernel

/-- Die Teilnahme am Lehrgang genügt überall. -/
theorem pruefung_teilnahme (k : Kurs) : pruefung k ⟨2026, 6, 1⟩ { musterOhne with teilgenommen := true } = .keinHindernis := by
  cases k <;> decide +kernel

/-- Eine Nachsicht hilft nur bei der Anwärterprüfung. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem nachsicht_hilft_nur_dem_anwaerter (k : Kurs) :
    pruefung k ⟨2026, 6, 1⟩ { musterOhne with nachsicht := true }
      = if k = .sportkletteranwaerter then .keinHindernis else .abgelehnt := by
  cases k <;> decide +kernel

/-- Die Ergänzungsprüfung hilft überall außer bei der Anwärterprüfung. -/
theorem ergaenzungspruefung_nicht_beim_anwaerter (k : Kurs) :
    pruefung k ⟨2026, 6, 1⟩ { musterOhne with ergaenzungspruefung := true }
      = if k = .sportkletteranwaerter then .abgelehnt else .keinHindernis := by
  cases k <;> decide +kernel

/-- Eine offene Ersetzung lässt die Zulassung offen. -/
theorem pruefung_ersatz_offen (k : Kurs) : pruefung k ⟨2026, 6, 1⟩ { musterOhne with ersetzt := .offen } = .offen := by
  cases k <;> decide +kernel

example : pruefung .bergUndSchifuehrer ⟨2024, 11, 15⟩ musterOhne = .nichtGeregelt ∧
    pruefung .bergUndSchifuehrer ⟨2024, 11, 16⟩ musterOhne = .abgelehnt ∧
    pruefung .bergwanderfuehrer ⟨2020, 7, 29⟩ musterOhne = .nichtGeregelt ∧
    pruefung .bergUndSchifuehrer ⟨2026, 6, 1⟩ { musterOhne with ersetzt := .ja } = .keinHindernis := by decide +kernel

/-- Nachsicht ohne Antrag gibt es nicht; mit Antrag entscheiden Annahme und Ermessen. -/
theorem nachsicht_braucht_antrag :
    nachsicht false .ja .ja = .nein ∧ nachsicht true .ja .ja = .ja ∧ nachsicht true .nein .offen = .nein
    ∧ nachsicht true .ja .offen = .offen := by decide

/-- Zwanzig Wochen genügen, neunzehn nicht. -/
theorem genug_wochen_grenze :
    genugWochen ⟨true, false, false, false, 20⟩ = true ∧ genugWochen ⟨true, false, false, false, 19⟩ = false := by decide

/-- Beim Schluchtenführer braucht es jemanden mit beiden Qualifikationen; drei Berg- und Schiführer genügen nicht. -/
theorem kommission_schlucht_braucht_doppelt :
    kommissionSchlucht ⟨true, false, false, false, 25⟩ ⟨false, false, true, false, 25⟩ ⟨true, false, true, false, 25⟩ = true ∧
    kommissionSchlucht ⟨true, false, false, false, 25⟩ ⟨false, false, true, false, 25⟩ ⟨true, false, false, false, 25⟩ = false ∧
    kommissionSchlucht ⟨true, false, false, false, 25⟩ ⟨true, false, false, false, 25⟩ ⟨true, false, false, false, 25⟩ = false := by
  decide

/-- Bei der Kletterprüfung braucht es neben Berg- und Schiführer und Sportkletterlehrer eine dritte Person mit einer der beiden. -/
theorem kommission_kletter_beispiele :
    kommissionKletter ⟨true, false, false, false, 20⟩ ⟨false, false, false, true, 20⟩ ⟨false, false, false, true, 20⟩ = true ∧
    kommissionKletter ⟨true, false, false, false, 20⟩ ⟨false, false, false, true, 20⟩ ⟨false, true, false, false, 20⟩ = false := by
  decide

example : kommissionBergwander ⟨true, false, false, false, 20⟩ ⟨false, true, false, false, 20⟩ = true ∧
    kommissionBergwander ⟨true, false, false, false, 20⟩ ⟨true, false, false, false, 20⟩ = false ∧
    kommissionBerg [⟨true, false, false, false, 20⟩, ⟨true, false, false, false, 21⟩, ⟨true, false, false, false, 30⟩] = true ∧
    kommissionBerg [⟨true, false, false, false, 20⟩, ⟨true, false, false, false, 21⟩] = false := by decide

end AustrianLawLean.TirBSFG.Ausbildung
