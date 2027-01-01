import AustrianLawLean.KtnWBFG.Grundsaetze

/-!
# K-WBFG 2017: Baubeginn, Bauausführung, Widerruf und Verfügungsverbot (§§ 43, 44 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer `20000312`): § 43 (`LKT40017398`, seit 1. Jänner 2023), § 44
(`LKT40011864`, seit 1. Jänner 2018). Frühere Fassungen des § 43: `LKT40011863` (1. Jänner 2018 bis 9. Dezember 2019) und
`LKT40014408` (10. Dezember 2019 bis 31. Dezember 2022). § 4 Abs 3: `LKT40020738`. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 43 Abs 1 (`LKT40017398`):** „Mit der Bauausführung darf – unbeschadet der folgenden Bestimmungen – vor Annahme der Zusicherung
  der Förderung nicht begonnen werden.“
* **§ 43 Abs 2 (Auszug):** „Bei Förderungen nach dem II. Abschnitt und nach § 25 Abs. 2 Z 7, sofern kein mehrgeschossiger Wohnbau
  vorliegt, darf eine schriftliche Zustimmung zum vorzeitigen Baubeginn erteilt werden, wenn 1. nach den baurechtlichen Vorschriften
  erforderliche Baubewilligungen oder Mitteilungen vorliegen, 2. der Förderungswerber sich schriftlich mit der Überwachung der
  Bauausführung durch das Land einverstanden erklärt hat und 3. der Nachweis über die elektronische Übermittlung des Energieausweises
  und des Energieberatungsprotokolls in die dafür vorgesehene Datenbank für Energieausweise vorliegt, sofern die Vorlage eines
  Energieausweises und eines Energieberatungsprotokolls eine Fördervoraussetzung darstellt.“
* **§ 43 Abs 3:** „Bei Förderungen nach dem III. Abschnitt und nach § 25 Abs. 2 Z 7 im mehrgeschossigen Wohnbau und nach § 25 Abs. 2
  Z 9 darf eine schriftliche Zustimmung zum vorzeitigen Baubeginn erteilt werden, wenn das Vorhaben von der Landesregierung geprüft
  und als den Fördervoraussetzungen entsprechend beurteilt wurde.“
* **§ 43 Abs 4:** „Aus der Zustimmung zum vorzeitigen Baubeginn kann ein Anspruch auf Förderung nicht abgeleitet werden. Darauf ist
  in der Zustimmung hinzuweisen.“
* **§ 43 Abs 5:** „Die Bauausführung hat gemäß den der Zusicherung oder der Zustimmung zum vorzeitigen Baubeginn (Abs. 2 und Abs. 3)
  zugrundeliegenden Unterlagen zu erfolgen. Sollten sich während der Bauausführung Änderungen als notwendig oder sinnvoll erweisen,
  ist um schriftliche Zustimmung zu diesen Änderungen anzusuchen.“
* **§ 43 Abs 6:** „Soweit dies der Sicherstellung des Förderungszweckes nicht zuwiderläuft, kann die Landesregierung bei Förderungen
  von Bereichen gemäß § 25 Abs. 2 Z 2, 3, 4, 5, 6, 10 und 11 und damit im Zusammenhang stehenden Beratungsleistungen in Richtlinien
  von Abs. 1 Abweichendes regeln.“
* **§ 44 Abs 1 (`LKT40011864`):** „Vor Zuzählung von Kreditbeträgen oder Zuschüssen kann die Zusicherung widerrufen werden, wenn der
  Förderungswerber nicht alle für die Auszahlung vorgesehenen Voraussetzungen (Bedingungen) erfüllt.“
* **§ 44 Abs 2:** „Über den Anspruch aus der Förderungszusicherung kann weder durch Abtretung, Anweisung oder Verpfändung noch auf
  irgendeine andere Weise unter Lebenden verfügt werden. Dieser Anspruch kann auch nicht von Dritten in Exekution gezogen werden.“

Frühere Fassungen des § 43 (nicht mehr in Kraft): Bis 9. Dezember 2019 verlangte Abs 3 zusätzlich, dass das Vorhaben im
Wohnbauprogramm (§ 3) enthalten ist. Bis 31. Dezember 2022 lautete Abs 6 (Auszug aus `LKT40014408`): „Bei Förderungen nach
§ 25 Abs. 2 Z 2, 3, 4, 5, 6, 10 und 11 darf mit der Bauausführung bereits zum Zeitpunkt der Antragstellung begonnen werden, wenn
1. zum Zeitpunkt der Antragstellung nach den baurechtlichen Vorschriften allenfalls erforderliche Baubewilligungen oder
Mitteilungen vorgelegt werden, und 2. zum Zeitpunkt der Antragstellung der Nachweis über die elektronische Übermittlung des
Energieausweises und des Energieberatungsprotokolls in die dafür vorgesehene Datenbank für Energieausweise vorgelegt wird, sofern
die Vorlage eines Energieausweises und eines Energieberatungsprotokolls eine Fördervoraussetzung darstellt.“ Die Abs 1, 2, 4
und 5 sind in allen drei Fassungen gleich.

* **§ 4 Abs 3 (`LKT40020738`, Auszug):** „Die Richtlinien binden das Land und entfalten keine Außenwirkungen.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2018 (§ 50 Abs 1) und nur für Vorhaben, deren Förderung danach beantragt wurde (Abs 6 und 7,
Eingabe `gilt`). § 43 hat drei Fassungen (ab 1. Jänner 2018, 10. Dezember 2019 und 1. Jänner 2023), § 44 ist unverändert. Für frühere
Tage ist das Ergebnis `none`.

## Annahmen

* **§ 2a Abs 1 (nicht gerechnet):** Ein Förderungsprogramm aus Bundesmitteln darf von den Bestimmungen dieses Gesetzes abweichen,
  soweit erforderlich, möglicherweise auch von den §§ 43 und 44. Die Antworten gelten ohne eine solche Abweichung; für eine
  Förderung aus einem solchen Programm rechnet `baubeginnMitProgramm` im Zeitraum 27. Juni 2024 bis 31. Dezember 2026 (und
  danach bei früherer Zusicherung) `offen` statt ‚verboten‘. § 2a tritt mit Ablauf des 31. Dezember 2026 außer Kraft (Art. II Abs 2 LGBl Nr 46/2024); zu früheren Zusicherungen § 50 Abs 16.
  Nachgesehen am 1. Jänner 2027 (Kärntner LGBl. bis Nr. 97/2026, Volltextsuchen nach ‚Wohnbauförderungsgesetz‘ und
  ‚46/2024‘): keine Verlängerung. Der RIS-Wortlaut vom 1. Jänner 2027 zeigt den Paragraphen noch; maßgeblich
  ist die Außerkrafttretensanordnung.
* **Antrag vor 2023, Baubeginn ab 2023:** Die Funktion richtet sich nach dem Tag des Baubeginns (**Lesart**). Gegenlesart: Die mit dem
  Antrag nach dem früheren Abs 6 entstandene Befugnis zum Beginn bleibt. Eine Übergangsregel dazu ist im RIS-Wortlaut nicht zu sehen.
* **§ 44a Abs 2** (betraute Dritte) und **§ 50 Abs 9 Satz 2** (das am 1. Jänner 2018 geltende Wohnbauprogramm gilt als Programm nach
  § 3, bedeutsam für die Fassung bis 9. Dezember 2019) sind in den Eingaben `geprueftUndEntsprechend` und `imWohnbauprogramm`
  mitzudenken.

* **Anwendungsbereich:** Die Eingabe `gilt` ist das Ergebnis von `Grundsaetze.anwendbar` (§ 50 Abs 6 und 7).
* **Stichtag:** `none` vor dem 1. Jänner 2018. Beim Baubeginn ist der Stichtag der Tag, an dem mit der Bauausführung begonnen wird;
  für Abs 1 und 6 gilt die an diesem Tag geltende Fassung, für die Zulässigkeit einer Zustimmung die am Tag ihrer Erteilung
  (**Lesart**: LGBl. 93/2019 und 115/2022 brachten dafür keine im RIS-Wortlaut ersichtliche Übergangsregel).
* **Vorhaben:** II. Abschnitt, III. Abschnitt oder eine Sanierungsmaßnahme nach § 25 Abs 2 mit ihrer Ziffer; bei Z 7 kommt es auf den
  mehrgeschossigen Wohnbau an. Andere Förderungen (`sonstige`) haben keine der Ausnahmen der Abs 2, 3 und 6.
* **Lesart zur Zustimmung:** Die Abs 2 und 3 lassen die Zustimmung zu, wenn die Voraussetzungen vorliegen („darf … erteilt werden,
  wenn“). Ob eine ohne Voraussetzungen erteilte Zustimmung wirkt, sagt das Gesetz nicht: Dann ist der Baubeginn `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 43 Abs 6 lässt Richtlinien von Abs 1 Abweichendes regeln, § 4 Abs 3 sagt, Richtlinien bänden das Land und entfalteten keine
  Außenwirkungen. Was eine Richtlinie dem Förderungswerber gegenüber bewirkt, sagt das Gesetz damit nicht sicher; das Ergebnis
  `nachRichtlinie` heißt nur, dass eine Richtlinie den früheren Beginn vorsieht.

## Rechtsprechung

* **Analogie:** OGH 20. 10. 1999, 3 Ob 93/98t (zu § 17 Abs 2 Bgld. WFG 1991, der das Verfügungs- und Exekutionsverbot
  wortgleich enthält): Die Pfändung des Anspruchs auf Auszahlung eines zugesicherten, noch nicht ausbezahlten
  Förderungsdarlehens ist unzulässig, und die Ausnahme des § 290 Abs 2 EO (Exekution wegen einer Forderung, zu deren Begleichung
  die Leistung bestimmt ist) ist darauf nicht anzuwenden. Für § 44 Abs 2 K-WBFG 2017 ist das nicht entschieden; das Modell
  folgt dem Wortlaut, der den Zugriff ebenso ausschließt.
* Norm-Suchen im RIS zum K-WBFG 2017 (29. Dezember 2026) ohne Treffer: § 43 (VwGH, LVwG, Justiz), §§ 2 und 44 (VwGH), das
  ganze Gesetz (VfGH). Ob das Normfeld der Suche Landesgesetze in dieser Form findet, ist nicht gegengeprüft.

## Nicht modelliert

* Die Rechtsfolge eines Baubeginns entgegen § 43 Abs 1 oder einer Abweichung von den Unterlagen (§ 43 Abs 5): § 43 nennt keine.
* Der Inhalt der Richtlinien nach § 43 Abs 6 und ob die Abweichung dem Förderungszweck zuwiderläuft (beides in der Eingabe
  `richtlinieErlaubt`).
* § 44a (Förderungsverwaltung durch Dritte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 und 44 K-WBFG 2017 | `vor_annahme_ohne_zustimmung`, `verfuegung_unter_lebenden`

namespace AustrianLawLean.KtnWBFG.Baubeginn

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.KtnWBFG.Grundsaetze (fassung2018)

/-- Beginn der Fassung `LKT40014408` des § 43 (LGBl. 93/2019): Abs 3 ohne das Wohnbauprogramm. -/
def fassung2019 : Datum := ⟨2019, 12, 10⟩

/-- Beginn der geltenden Fassung des § 43 (`LKT40017398`): Abs 6 ist die Richtlinienklausel. -/
def fassung2023 : Datum := ⟨2023, 1, 1⟩

/-- Die Ziffern des § 25 Abs 2, die § 43 nennt oder auslässt. -/
inductive Vorhaben where
  | abschnittZwei
  | abschnittDrei
  /-- Sanierung nach § 25 Abs 2 Z `ziffer`. -/
  | sanierung (ziffer : Nat) (mehrgeschossig : Bool)
  /-- Eine andere Förderung nach diesem Gesetz. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 43 Abs 2: Fällt das Vorhaben unter die Zustimmung mit den drei Voraussetzungen? -/
def unterAbs2 : Vorhaben → Bool
  | .abschnittZwei => true
  | .sanierung z mehr => z == 7 && !mehr
  | _ => false

/-- § 43 Abs 3: Fällt das Vorhaben unter die Zustimmung nach Prüfung durch die Landesregierung? -/
def unterAbs3 : Vorhaben → Bool
  | .abschnittDrei => true
  | .sanierung z mehr => (z == 7 && mehr) || z == 9
  | _ => false

/-- § 43 Abs 6: Nennt der Absatz die Sanierung? Seit 2023 für die Richtlinien, davor für den Beginn ab Antragstellung. -/
def unterAbs6 : Vorhaben → Bool
  | .sanierung z _ => [2, 3, 4, 5, 6, 10, 11].contains z
  | _ => false

/-- Die Unterlagen für die Zustimmung. -/
structure Unterlagen where
  /-- Abs 2 Z 1: Die nach Baurecht erforderlichen Bewilligungen oder Mitteilungen liegen vor. -/
  baurechtlichGedeckt : Bool
  /-- Abs 2 Z 2: schriftliches Einverständnis mit der Überwachung durch das Land. -/
  ueberwachungZugestimmt : Bool
  /-- Abs 2 Z 3: Sind Energieausweis und Energieberatungsprotokoll Fördervoraussetzung? -/
  energieausweisVerlangt : Bool
  /-- Abs 2 Z 3: Der Nachweis der elektronischen Übermittlung liegt vor. -/
  energieausweisNachgewiesen : Bool
  /-- Abs 3: Die Landesregierung hat das Vorhaben geprüft und als den Fördervoraussetzungen entsprechend beurteilt. -/
  geprueftUndEntsprechend : Bool
  /-- Abs 3 in der Fassung bis 9. Dezember 2019: Das Vorhaben ist im Wohnbauprogramm (§ 3) enthalten. -/
  imWohnbauprogramm : Bool
  /-- Abs 6 in den Fassungen bis 2022 Z 1: Allenfalls erforderliche Bewilligungen oder Mitteilungen wurden bei der Antragstellung
      vorgelegt (auch `true`, wenn keine erforderlich sind). -/
  beiAntragBewilligungen : Bool
  /-- Abs 6 in den Fassungen bis 2022 Z 2: Der Nachweis zum Energieausweis wurde bei der Antragstellung vorgelegt. -/
  beiAntragEnergienachweis : Bool

/-- § 43 Abs 2 und 3: Darf die schriftliche Zustimmung zum vorzeitigen Baubeginn erteilt werden? `false` für Vorhaben, für die
    weder Abs 2 noch Abs 3 eine Zustimmung vorsieht, und wenn eine Voraussetzung fehlt. `true` heißt „darf“, nicht „muss“.
    Bis 9. Dezember 2019 verlangt Abs 3 auch das Wohnbauprogramm.
    `none` vor dem 1. Jänner 2018 oder außerhalb des Anwendungsbereichs.
    @key p43/abs2
    @key p43/abs3 -/
def zustimmungZulaessig (v : Vorhaben) (u : Unterlagen) (gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some <|
    (unterAbs2 v && u.baurechtlichGedeckt && u.ueberwachungZugestimmt &&
        (!u.energieausweisVerlangt || u.energieausweisNachgewiesen)) ||
      (unterAbs3 v && u.geprueftUndEntsprechend && (!Datum.lt stichtag fassung2019 || u.imWohnbauprogramm))

/-- Ergebnis für den Baubeginn. -/
inductive Baubeginn where
  /-- Die Zusicherung ist angenommen: § 43 Abs 1 steht nicht entgegen. -/
  | nachAnnahme
  /-- Vor der Annahme, aber mit zulässiger schriftlicher Zustimmung (Abs 2 oder 3). -/
  | mitZustimmung
  /-- Vor der Annahme; eine Richtlinie nach Abs 6 sieht den früheren Beginn vor (seit 2023; zur Wirkung siehe § 4 Abs 3). -/
  | nachRichtlinie
  /-- Vor der Annahme, ab der Antragstellung nach Abs 6 in den Fassungen bis 2022. -/
  | abAntragstellung
  /-- § 43 Abs 1: nicht erlaubt. -/
  | verboten
  /-- Zustimmung ohne die Voraussetzungen, oder der Inhalt der Richtlinie ist unbekannt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 6 in den Fassungen bis 31. Dezember 2022: Ab der Antragstellung darf begonnen werden, wenn bei ihr die Bewilligungen und,
    wo verlangt, der Energienachweis vorgelegt wurden. -/
def abAntragErlaubt (v : Vorhaben) (u : Unterlagen) (antragGestellt : Bool) : Bool :=
  unterAbs6 v && antragGestellt && u.beiAntragBewilligungen && (!u.energieausweisVerlangt || u.beiAntragEnergienachweis)

/-- § 43 Abs 1 bis 3 und 6: Darf zum Stichtag mit der Bauausführung begonnen werden? `zustimmungVom` ist der Tag, an dem eine
    schriftliche Zustimmung erteilt wurde (`none`: keine); eine später erteilte zählt nicht, und ihre Zulässigkeit wird nach der
    Fassung des Erteilungstags geprüft. `antragGestellt` heißt, dass der Förderantrag eingebracht ist (siehe § 42 Abs 5,
    `KtnWBFG.Nutzung.antragEingebracht`; nur bis 2022 erheblich); `richtlinieErlaubt`, dass eine Richtlinie nach Abs 6 den früheren
    Beginn zulässt (nur seit 2023 erheblich).
    @key p43/abs1
    @key p43/abs6 -/
def baubeginn (v : Vorhaben) (u : Unterlagen) (zusicherungAngenommen : Bool) (zustimmungVom : Option Datum) (antragGestellt : Bool)
    (richtlinieErlaubt : Wertung) (gilt : Bool) (stichtag : Datum) : Option Baubeginn :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some <|
    let erteilt := zustimmungVom.any (fun t => Datum.le t stichtag)
    let zulaessig := zustimmungVom.any (fun t => Datum.le t stichtag && zustimmungZulaessig v u gilt t == some true)
    if zusicherungAngenommen then .nachAnnahme
    else if zulaessig then .mitZustimmung
    else if Datum.lt stichtag fassung2023 && abAntragErlaubt v u antragGestellt then .abAntragstellung
    else
      let richtlinie := if !Datum.lt stichtag fassung2023 && unterAbs6 v then richtlinieErlaubt else .nein
      match richtlinie with
      | .ja => .nachRichtlinie
      | .offen => .offen
      | .nein => if erteilt && (unterAbs2 v || unterAbs3 v) then .offen else .verboten

/-- § 2a Abs 1 (seit 27. Juni 2024, außer Kraft mit Ablauf des 31. Dezember 2026): Kann für eine Förderung aus einem Programm aus
    Bundesmitteln eine abweichende Regel gelten? Ja ab dem 27. Juni 2024 bis zum 31. Dezember 2026; danach nur, wenn die Förderung
    nach § 50 Abs 16 vor dem Außerkrafttreten zugesichert wurde (`zugesichert`). -/
def programmAbweichungMoeglich (zugesichert : Option Datum) (stichtag : Datum) : Bool :=
  !Datum.lt stichtag ⟨2024, 6, 27⟩ &&
    (Datum.le stichtag ⟨2026, 12, 31⟩ || zugesichert.any (fun t => Datum.le t ⟨2026, 12, 31⟩))

/-- `baubeginn` für eine Förderung, die aus einem Programm nach § 2a stammt (`ausProgramm`): Wo das Gesetz den Beginn verbietet, kann
    das Programm ihn zulassen; sein Inhalt ist nicht gerechnet, daher `offen`, solange eine Abweichung möglich ist. -/
def baubeginnMitProgramm (ausProgramm : Bool) (zugesichert : Option Datum) (v : Vorhaben) (u : Unterlagen)
    (zusicherungAngenommen : Bool) (zustimmungVom : Option Datum) (antragGestellt : Bool) (richtlinieErlaubt : Wertung)
    (gilt : Bool) (stichtag : Datum) : Option Baubeginn :=
  match baubeginn v u zusicherungAngenommen zustimmungVom antragGestellt richtlinieErlaubt gilt stichtag with
  | some .verboten => some (if ausProgramm && programmAbweichungMoeglich zugesichert stichtag then .offen else .verboten)
  | x => x

/-- § 2a als Zeitraum: am 26. Juni 2024 noch nicht, am 27. Juni 2024 und am 31. Dezember 2026 möglich, am 1. Jänner 2027 nur mit
    früher zugesicherter Förderung. -/
theorem programm_zeitraum :
    programmAbweichungMoeglich none ⟨2024, 6, 26⟩ = false ∧ programmAbweichungMoeglich none ⟨2024, 6, 27⟩ = true ∧
    programmAbweichungMoeglich none ⟨2026, 12, 31⟩ = true ∧ programmAbweichungMoeglich none ⟨2027, 1, 1⟩ = false ∧
    programmAbweichungMoeglich (some ⟨2026, 12, 31⟩) ⟨2027, 1, 1⟩ = true ∧
    programmAbweichungMoeglich (some ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ = false := by decide

/-- § 43 Abs 4: Kann aus der Zustimmung zum vorzeitigen Baubeginn ein Anspruch auf Förderung abgeleitet werden? Nein. Ohne
    Zustimmung sagt der Absatz nichts (`none`). Dass die Zustimmung darauf hinweisen muss (Satz 2), ist eine Vorgabe an die Behörde
    ohne genannte Folge. `none` auch vor 2018 und außerhalb des Anwendungsbereichs.
    @key p43/abs4 -/
def anspruchAusZustimmung (zustimmungErteilt gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || !zustimmungErteilt || Datum.lt stichtag fassung2018 then none
  else
    some false

/-- § 43 Abs 5: Muss um schriftliche Zustimmung zu einer Änderung angesucht werden, und ist die Ausführung von den zugrunde
    liegenden Unterlagen gedeckt? `true` heißt: Ausführung entsprechend den Unterlagen oder einer schriftlich zugestimmten Änderung.
    `none` vor dem 1. Jänner 2018 und außerhalb des Anwendungsbereichs.
    @key p43/abs5 -/
def ausfuehrungGedeckt (entsprichtUnterlagen aenderungSchriftlichZugestimmt gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 then none else some (entsprichtUnterlagen || aenderungSchriftlichZugestimmt)

/-! ## Widerruf und Verfügungsverbot (§ 44) -/

/-- § 44 Abs 1: Kann die Zusicherung widerrufen werden? Vor der Zuzählung, wenn nicht alle Auszahlungsbedingungen erfüllt sind
    (`some true`, ein Ermessen); sind alle erfüllt, gibt Abs 1 dazu nichts (`none`, kein sicheres Nein). Nach der Zuzählung regelt Abs 1
    nichts (`none`; Kündigung und Fälligstellung stehen in den §§ 12 und 13). Auch eine teilweise Zuzählung zählt als
    zugezählt: Ob Abs 1 die restlichen Beträge erfasst, sagt der Text nicht. `none` vor 2018 und außerhalb des Anwendungsbereichs.
    @key p44/abs1 -/
def widerrufMoeglich (zugezaehlt alleBedingungenErfuellt gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 || zugezaehlt || alleBedingungenErfuellt then none else some true

/-- Wie über den Anspruch aus der Förderungszusicherung verfügt oder auf ihn gegriffen wird. -/
inductive Zugriff where
  | abtretung
  | anweisung
  | verpfaendung
  | sonstigeVerfuegungUnterLebenden
  | exekutionDurchDritte
  /-- Pfändung des Anspruchs auf Auszahlung des zugesicherten Kredits; `wegenBaukosten`: wegen einer Forderung aus der geförderten
      Bauführung. -/
  | exekutionAufAuszahlung (wegenBaukosten : Bool)
  | verfuegungVonTodesWegen
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Ist der Zugriff auf den Anspruch aus der Zusicherung möglich? Unter Lebenden und durch Exekution Dritter nicht
    (`some false`). Zu Verfügungen von Todes wegen sagt der Absatz nichts (`none`). `none` vor 2018.
    @key p44/abs2 -/
def zugriffMoeglich (z : Zugriff) (gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else match z with
    | .verfuegungVonTodesWegen => none
    | _ => some false

/-! ## Sätze -/

/-- Unterlagen, die alles enthalten. -/
def musterUnterlagen : Unterlagen :=
  { baurechtlichGedeckt := true, ueberwachungZugestimmt := true, energieausweisVerlangt := true,
    energieausweisNachgewiesen := true, geprueftUndEntsprechend := true, imWohnbauprogramm := true,
    beiAntragBewilligungen := true, beiAntragEnergienachweis := true }

/-- **Beispiel (Lesart zum Übergang 2023):** Sanierungsmaßnahme nach § 25 Abs 2 Z 2, Antrag schon gestellt, Baubeginn am 2. Jänner
2023 ohne Annahme, Zustimmung und Richtlinie: nach dem Tag des Baubeginns `verboten`. -/
example : baubeginn (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2023, 1, 2⟩ = some .verboten := by
  decide

/-- § 43 Abs 1 seit 2023: Ohne angenommene Zusicherung, ohne Zustimmung und ohne Richtlinie ist der Beginn für jedes Vorhaben
    verboten, gleich wie die Unterlagen aussehen und ob der Antrag gestellt ist. -/
theorem vor_annahme_ohne_zustimmung (v : Vorhaben) (u : Unterlagen) (antrag : Bool) (s : Datum)
    (h1 : Datum.lt s fassung2018 = false) (h3 : Datum.lt s fassung2023 = false) :
    baubeginn v u false none antrag .nein true s = some .verboten := by
  simp [baubeginn, h1, h3]

example : baubeginn .abschnittZwei musterUnterlagen false none true .nein true ⟨2026, 5, 4⟩ = some .verboten :=
  vor_annahme_ohne_zustimmung _ _ _ _ (by decide) (by decide)

/-- Nach Annahme der Zusicherung steht Abs 1 nie entgegen. -/
theorem nach_annahme (v : Vorhaben) (u : Unterlagen) (z : Option Datum) (a : Bool) (r : Wertung) (s : Datum)
    (hs : Datum.lt s fassung2018 = false) : baubeginn v u true z a r true s = some .nachAnnahme := by
  simp [baubeginn, hs]

example : baubeginn (.sanierung 1 false) musterUnterlagen true none false .nein true ⟨2018, 1, 1⟩ = some .nachAnnahme :=
  nach_annahme _ _ _ _ _ _ (by decide)

/-- § 43 Abs 2: Im II. Abschnitt darf genau dann zugestimmt werden, wenn die drei Voraussetzungen vorliegen; die Prüfung nach Abs 3
    spielt keine Rolle. -/
theorem zustimmung_abschnitt_zwei (u : Unterlagen) (s : Datum) (hs : Datum.lt s fassung2018 = false) :
    zustimmungZulaessig .abschnittZwei u true s = some true ↔
      u.baurechtlichGedeckt = true ∧ u.ueberwachungZugestimmt = true ∧
        (u.energieausweisVerlangt = false ∨ u.energieausweisNachgewiesen = true) := by
  cases h1 : u.baurechtlichGedeckt <;> cases h2 : u.ueberwachungZugestimmt <;> cases h3 : u.energieausweisVerlangt <;>
    cases h4 : u.energieausweisNachgewiesen <;>
    simp [zustimmungZulaessig, unterAbs2, unterAbs3, hs, h1, h2, h3, h4]

example : zustimmungZulaessig .abschnittZwei musterUnterlagen true ⟨2026, 1, 1⟩ = some true :=
  (zustimmung_abschnitt_zwei _ _ (by decide)).mpr ⟨rfl, rfl, Or.inr rfl⟩

theorem ktnwbfg_zustimmung_beispiele :
    zustimmungZulaessig .abschnittZwei { musterUnterlagen with baurechtlichGedeckt := false } true ⟨2026, 1, 1⟩ = some false ∧
    zustimmungZulaessig .abschnittZwei { musterUnterlagen with ueberwachungZugestimmt := false } true ⟨2026, 1, 1⟩
      = some false ∧
    zustimmungZulaessig .abschnittZwei { musterUnterlagen with energieausweisNachgewiesen := false } true ⟨2026, 1, 1⟩
      = some false ∧
    zustimmungZulaessig .abschnittZwei
      { musterUnterlagen with energieausweisVerlangt := false, energieausweisNachgewiesen := false } true ⟨2026, 1, 1⟩
      = some true ∧
    zustimmungZulaessig .abschnittDrei { musterUnterlagen with geprueftUndEntsprechend := false } true ⟨2026, 1, 1⟩
      = some false ∧
    zustimmungZulaessig .abschnittDrei { musterUnterlagen with baurechtlichGedeckt := false } true ⟨2026, 1, 1⟩ = some true ∧
    zustimmungZulaessig (.sanierung 7 false) { musterUnterlagen with geprueftUndEntsprechend := false } true ⟨2026, 1, 1⟩
      = some true ∧
    zustimmungZulaessig (.sanierung 7 true) { musterUnterlagen with geprueftUndEntsprechend := false } true ⟨2026, 1, 1⟩
      = some false ∧
    zustimmungZulaessig (.sanierung 9 false) musterUnterlagen true ⟨2026, 1, 1⟩ = some true ∧
    zustimmungZulaessig (.sanierung 8 false) musterUnterlagen true ⟨2026, 1, 1⟩ = some false ∧
    zustimmungZulaessig .sonstige musterUnterlagen true ⟨2026, 1, 1⟩ = some false ∧
    zustimmungZulaessig .abschnittZwei musterUnterlagen true ⟨2017, 12, 31⟩ = none ∧
    zustimmungZulaessig .abschnittZwei musterUnterlagen false ⟨2026, 1, 1⟩ = none := by decide

theorem baubeginn_beispiele :
    baubeginn .abschnittZwei musterUnterlagen false (some ⟨2025, 12, 1⟩) true .nein true ⟨2026, 1, 1⟩ = some .mitZustimmung ∧
    baubeginn .abschnittZwei { musterUnterlagen with baurechtlichGedeckt := false } false (some ⟨2025, 12, 1⟩) true .nein true ⟨2026, 1, 1⟩
      = some .offen ∧
    baubeginn .sonstige musterUnterlagen false (some ⟨2025, 12, 1⟩) true .nein true ⟨2026, 1, 1⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .ja true ⟨2026, 1, 1⟩ = some .nachRichtlinie ∧
    baubeginn (.sanierung 11 true) musterUnterlagen false none true .offen true ⟨2026, 1, 1⟩ = some .offen ∧
    baubeginn (.sanierung 8 false) musterUnterlagen false none true .ja true ⟨2026, 1, 1⟩ = some .verboten ∧
    baubeginn .abschnittZwei musterUnterlagen false none true .ja true ⟨2026, 1, 1⟩ = some .verboten ∧
    baubeginn .abschnittZwei musterUnterlagen false none true .nein true ⟨2017, 12, 31⟩ = none ∧
    baubeginn .abschnittZwei musterUnterlagen false (some ⟨2026, 1, 2⟩) true .nein true ⟨2026, 1, 1⟩ = some .verboten ∧
    baubeginn .abschnittZwei musterUnterlagen false (some ⟨2026, 1, 1⟩) true .nein true ⟨2026, 1, 1⟩ = some .mitZustimmung ∧
    baubeginn .abschnittDrei { musterUnterlagen with imWohnbauprogramm := false } false (some ⟨2019, 6, 1⟩) true .nein true
      ⟨2020, 3, 1⟩ = some .offen ∧
    baubeginn .abschnittDrei { musterUnterlagen with imWohnbauprogramm := false } false (some ⟨2020, 2, 1⟩) true .nein true
      ⟨2020, 3, 1⟩ = some .mitZustimmung := by decide

/-- § 43 Abs 6 an den beiden Grenzen: bis 31. Dezember 2022 Beginn ab Antragstellung, seit 1. Jänner 2023 nur nach Richtlinie. -/
theorem abs6_fassungen :
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2022, 12, 31⟩ = some .abAntragstellung ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2023, 1, 1⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none false .nein true ⟨2022, 12, 31⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) { musterUnterlagen with beiAntragBewilligungen := false } false none true .nein true
      ⟨2022, 12, 31⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) { musterUnterlagen with beiAntragEnergienachweis := false } false none true .nein true
      ⟨2022, 12, 31⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false)
      { musterUnterlagen with beiAntragEnergienachweis := false, energieausweisVerlangt := false } false none true .nein true
      ⟨2018, 1, 1⟩ = some .abAntragstellung ∧
    baubeginn (.sanierung 8 false) musterUnterlagen false none true .nein true ⟨2022, 12, 31⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .ja true ⟨2022, 12, 31⟩ = some .abAntragstellung := by decide

/-- § 43 Abs 3 an der Grenze: Bis 9. Dezember 2019 muss das Vorhaben auch im Wohnbauprogramm enthalten sein. -/
theorem abs3_wohnbauprogramm :
    zustimmungZulaessig .abschnittDrei { musterUnterlagen with imWohnbauprogramm := false } true ⟨2019, 12, 9⟩ = some false ∧
    zustimmungZulaessig .abschnittDrei { musterUnterlagen with imWohnbauprogramm := false } true ⟨2019, 12, 10⟩ = some true ∧
    zustimmungZulaessig .abschnittDrei musterUnterlagen true ⟨2019, 12, 9⟩ = some true ∧
    zustimmungZulaessig .abschnittDrei { musterUnterlagen with geprueftUndEntsprechend := false } true ⟨2018, 1, 1⟩
      = some false := by decide

/-- § 43 Abs 6 nennt die Ziffern 2, 3, 4, 5, 6, 10 und 11; die Ziffern 1, 7, 8 und 9 nicht. -/
theorem richtlinien_ziffern :
    (List.range 13).filter (fun z => unterAbs6 (.sanierung z false)) = [2, 3, 4, 5, 6, 10, 11] := by decide

theorem anspruch_und_ausfuehrung :
    anspruchAusZustimmung true true ⟨2026, 1, 1⟩ = some false ∧ anspruchAusZustimmung false true ⟨2026, 1, 1⟩ = none ∧
    anspruchAusZustimmung true true ⟨2017, 12, 31⟩ = none ∧ anspruchAusZustimmung true false ⟨2026, 1, 1⟩ = none ∧
    ausfuehrungGedeckt true false true ⟨2026, 1, 1⟩ = some true ∧ ausfuehrungGedeckt false true true ⟨2026, 1, 1⟩ = some true ∧
    ausfuehrungGedeckt false false true ⟨2026, 1, 1⟩ = some false ∧ ausfuehrungGedeckt true true true ⟨2017, 12, 31⟩ = none ∧
    ausfuehrungGedeckt true true false ⟨2026, 1, 1⟩ = none := by decide

theorem ktnwbfg_widerruf_grenzen :
    widerrufMoeglich false false true ⟨2026, 1, 1⟩ = some true ∧ widerrufMoeglich false true true ⟨2026, 1, 1⟩ = none ∧
    widerrufMoeglich true false true ⟨2026, 1, 1⟩ = none ∧ widerrufMoeglich false false true ⟨2017, 12, 31⟩ = none ∧
    widerrufMoeglich false false false ⟨2026, 1, 1⟩ = none := by decide

/-- § 44 Abs 2: Jeder Zugriff unter Lebenden und jede Exekution durch Dritte ist ausgeschlossen. -/
theorem verfuegung_unter_lebenden (z : Zugriff) (s : Datum) (hz : z ≠ .verfuegungVonTodesWegen)
    (hs : Datum.lt s fassung2018 = false) : zugriffMoeglich z true s = some false := by
  cases z <;> simp_all [zugriffMoeglich]

example : zugriffMoeglich .verpfaendung true ⟨2026, 1, 1⟩ = some false :=
  verfuegung_unter_lebenden _ _ (by decide) (by decide)

/-- § 44 Abs 2 (vgl. zur wortgleichen burgenländischen Bestimmung OGH 3 Ob 93/98t, **Analogie**): Für die Pfändung des
    Auszahlungsanspruchs ist unerheblich, ob die betriebene Forderung aus der geförderten Bauführung stammt. -/
theorem auszahlungsanspruch_auch_fuer_baukosten (gilt : Bool) (s : Datum) :
    zugriffMoeglich (.exekutionAufAuszahlung true) gilt s = zugriffMoeglich (.exekutionAufAuszahlung false) gilt s := by
  simp [zugriffMoeglich]

example : zugriffMoeglich (.exekutionAufAuszahlung true) true ⟨2026, 1, 1⟩ = some false := by decide

theorem ktnwbfg_zugriff_grenzen :
    zugriffMoeglich .exekutionDurchDritte true ⟨2018, 1, 1⟩ = some false ∧
    zugriffMoeglich .verfuegungVonTodesWegen true ⟨2026, 1, 1⟩ = none ∧
    zugriffMoeglich .abtretung true ⟨2017, 12, 31⟩ = none ∧ zugriffMoeglich .abtretung false ⟨2026, 1, 1⟩ = none := by decide

example : baubeginnMitProgramm true none .abschnittZwei musterUnterlagen false none true .nein true ⟨2026, 5, 4⟩ = some .offen ∧
    baubeginnMitProgramm false none .abschnittZwei musterUnterlagen false none true .nein true ⟨2026, 5, 4⟩ = some .verboten ∧
    baubeginnMitProgramm true none .abschnittZwei musterUnterlagen false none true .nein true ⟨2027, 1, 4⟩ = some .verboten ∧
    baubeginnMitProgramm true none .abschnittZwei musterUnterlagen true none true .nein true ⟨2026, 5, 4⟩ = some .nachAnnahme := by
  decide

/-- `baubeginnMitProgramm` reicht die Eingaben an `baubeginn` durch: vor 2023 erlaubt die Antragstellung den Beginn nach Abs 6. -/
example : baubeginnMitProgramm true none (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2022, 5, 4⟩ =
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2022, 5, 4⟩ ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none true .nein true ⟨2022, 5, 4⟩ ≠
    baubeginn (.sanierung 2 false) musterUnterlagen false none false .nein true ⟨2022, 5, 4⟩ := by decide

/-- Ränder aus der Mutationsprüfung: § 43 Abs 3 (Sanierungsziffer 7 mit Mehrbedarf und 9), Zustimmung am Tag des Baubeginns,
    Richtlinie erst ab 2023, erster Tag der Fassung. -/
example : unterAbs3 (.sanierung 7 true) = true ∧ unterAbs3 (.sanierung 9 false) = true ∧ unterAbs3 (.sanierung 7 false) = false ∧
    unterAbs3 (.sanierung 8 true) = false ∧ unterAbs3 (.sanierung 6 true) = false ∧
    baubeginn .abschnittZwei { musterUnterlagen with baurechtlichGedeckt := false } false (some ⟨2026, 5, 4⟩) true .nein true
      ⟨2026, 5, 4⟩ = some .offen ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none false .ja true ⟨2021, 5, 4⟩ = some .verboten ∧
    baubeginn (.sanierung 2 false) musterUnterlagen false none false .ja true ⟨2023, 1, 1⟩ = some .nachRichtlinie ∧
    anspruchAusZustimmung true true ⟨2018, 1, 1⟩ = some false ∧ ausfuehrungGedeckt true false true ⟨2018, 1, 1⟩ = some true ∧
    widerrufMoeglich false false true ⟨2018, 1, 1⟩ = some true := by
  decide

end AustrianLawLean.KtnWBFG.Baubeginn
