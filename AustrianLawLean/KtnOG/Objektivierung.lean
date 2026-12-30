import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Objektivierungsgesetz (K-OG): Ausschreibung und Auswahl bei der Aufnahme in den Landesdienst (§§ 2, 4, 5, 6, 8, 10, 11)

Fassung: RIS, Landesrecht Kärnten, K-OG, Gesetzesnummer `10000149`, Stand 30. Dezember 2026 (Abruf 29. Dezember 2026).
Dokumentnummern: § 2 `LKT12002201` (1. 11. 1992), § 4 `LKT40018541` (1. 1. 2024), § 5 `LKT12002204` (1. 11. 1992),
§ 6 `LKT40018542` (1. 1. 2024), § 8 `LKT12002207` (1. 11. 1992), § 10 `LKT40012581` (1. 12. 2018), § 11 `LKT12002210`
(1. 11. 1992). Frühere Fassungen, gegen die geprüft wurde (RIS-Abruf mit Datum, ohne eigene Dokumentnummer im Modell): § 4 am 1. 6. 2021,
1. 3. 2022 und 1. 6. 2023; § 6 am 1. 6. 2021, 1. 3. 2022 und 1. 6. 2023; § 10 am 1. 6. 2018.

@nicht-modelliert 10000149/p4/abs1: Ausschreibungspflicht und Sammelausschreibung; Grundsatz ohne Rechenregel.
@nicht-modelliert 10000149/p4/abs2: Ort der Veröffentlichung.
@nicht-modelliert 10000149/p5/abs1: Inhalt der Ausschreibung.
@nicht-modelliert 10000149/p5/abs4: Staatsbürgerschaft als Voraussetzung.
@nicht-modelliert 10000149/p6/abs4/satz2: Wer das Bewerbergespräch führt und was es beurteilt.
@nicht-modelliert 10000149/p6/abs1: Grundsatz des objektivierten Verfahrens.
@nicht-modelliert 10000149/p6/abs1a: Weiterbeschäftigung von Mitarbeitern ohne Ausschreibung; nicht gerechnet.
@nicht-modelliert 10000149/p6/abs1b: Weiterbeschäftigung; nicht gerechnet.
@nicht-modelliert 10000149/p6/abs1c: Fristhemmung zu Abs 1b.
@nicht-modelliert 10000149/p6/abs2: Anforderungsprofil.
@nicht-modelliert 10000149/p6/abs3/satz3: Mitteilung an die Bewerber.
@nicht-modelliert 10000149/p6/abs3/satz4: Keine Parteistellung.
@nicht-modelliert 10000149/p6/abs5: Verordnungsermächtigung.
@nicht-modelliert 10000149/p6/abs5a: Verordnungsermächtigung.
@nicht-modelliert 10000149/p6/abs6: Zusätzliche Verfahrensschritte.
@nicht-modelliert 10000149/p8/abs1: Beurteilung durch Gutachter.
@nicht-modelliert 10000149/p8/abs2: Verordnung über die Bewertung.
@nicht-modelliert 10000149/p8/abs3: Durchschnittsbildung; der Durchschnitt ist Eingabe.
@nicht-modelliert 10000149/p8/abs6/satz2: Mitteilung an nicht in Betracht kommende Bewerber.
@nicht-modelliert 10000149/p8/abs6/satz3: Sinngemäße Anwendung bei Sammelausschreibungen.
@nicht-modelliert 10000149/p8/abs7: Keine Parteistellung.
@nicht-modelliert 10000149/p10/abs1/lita: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs1/litb: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs1/litc: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs4: Gang der Überprüfung.
@nicht-modelliert 10000149/p10/abs5: Folgen der Überprüfung.
@nicht-modelliert 10000149/p10/abs6/satz2: Verständigung des bisher besten Bewerbers.
@nicht-modelliert 10000149/p10/abs7: Verweis auf § 9.
@nicht-modelliert 10000149/p10/abs8: Keine Parteistellung.
@nicht-modelliert 10000149/p11/abs1: Ergebnis gilt als Aufnahmeempfehlung; nur über die Ausnahme in Abs 2 gerechnet.
@nicht-modelliert 10000149/p11/abs2/satz2: Kenntnisnahme durch die Landesregierung.
@nicht-modelliert 10000149/p11/abs3: Begründungspflicht bei Abweichen.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Funktionen zu geänderten Vorschriften antworten vor dem 1. Jänner 2022 mit `none` („nicht modelliert“), nie mit „nein“:
`ausschreibungEntfaellt`, `unterbleibenAbs3` (§ 4 Abs 3 lit d, der Vergleich mit dem Mitbewerber, galt bis 31. 12. 2021),
`vorauswahlNoetig` und `weiterBeteiligte` (§ 6 Abs 3: vor 2022 die Schwellen fünf und zehn). Die Ausnahme § 4 Abs 6 lit h
(Pflegeassistenz) steht seit 1. September 2022, lit i (Naturkatastrophe) seit 1. Jänner 2024.
Die Funktionen zu § 4 Abs 4 und 5 und § 6 Abs 4 antworten ebenfalls erst ab 2022. Die übrigen Funktionen (§§ 5, 8, 10, 11) rechnen mit dem Wortlaut seit 1992 bzw. seit 1. 12. 2018 (§ 10: nur das Wort „fernmündlich“
gestrichen, ohne Einfluss auf die Fristen); sie brauchen keinen Stichtag.
Übergangsrecht: Für die Ausnahme lit h gilt die Novelle erst für Ausschreibungen ab ihrem Inkrafttreten (1. 9. 2022); das Modell stellt bei
jeder Ausnahme auf den Ausschreibungstag ab. Nicht gelesen sind die Übergangsregeln der Novellen 2020 (LGBl 117/2020, Verlängerung nach
§ 4 Abs 5 lit b; sie betrifft § 4 Abs 5, der nicht modelliert ist) und 2025 (LGBl 26/2025).

## Wortlaut

* **§ 2 lit a und b:** „Die Bestimmungen dieses Gesetzes gelten nicht a) für die Aufnahme in den Landesdienst, wenn
  dienstrechtliche Bestimmungen gesonderte Aufnahmeverfahren enthalten, b) für Landeslehrer und für die Betrauung mit
  Leitungsfunktionen an öffentlichen Pflichtschulen.“
* **§ 4 Abs 3:** „Die Ausschreibung darf aus wichtigen dienstlichen Gründen, wie insbesondere bei dringendem Personalbedarf,
  unterbleiben, wenn das Dienstverhältnis mit einer Person begründet werden soll,“ lit a „die sich bereits auf Grund einer
  vorausgegangenen Ausschreibung dem vorgesehenen Objektivierungsverfahren (§ 6) unterzogen hat, und wenn“ lit b „dieses
  Objektivierungsverfahren oder das Ende eines auf Grund dieses Objektivierungsverfahrens begründeten Dienstverhältnisses
  nicht länger als zwei Jahre zurückliegt, und wenn“ lit c „die zu besetzende Planstelle der Planstelle vergleichbar ist,
  für die die damalige Bewerbung erfolgt ist.“
* **§ 4 Abs 6 lit a bis i:** „Die Ausschreibung hat zu unterbleiben bei a) Ferialpraktikanten, … h) Personen, die aufgrund
  eines die Chancengleichheit aller Bewerber gewährleistenden Auswahlverfahrens (Objektivierungsverfahrens) in ein
  Ausbildungsverhältnis an der Schule für Gesundheits- und Krankenpflege des Landes Kärnten … aufgenommen werden, i) Personen,
  die im Fall einer Naturkatastrophe … befristet zur Bewältigung dieses Einsatzes aufgenommen werden.“ (Die Aufzählung ist
  im Modell als `Ausnahme6` nachgebaut; die Voraussetzungen der einzelnen lit sind als Eingabe zu geben.)
* **§ 5 Abs 2:** „Die Frist für die Übermittlung einer Bewerbung ist mit mindestens zwei Wochen festzusetzen.“
* **§ 6 Abs 3:** „Ist für das Objektivierungsverfahren mehr als ein Verfahrensschritt vorgesehen, und bewerben sich um die
  einzeln ausgeschriebenen Planstellen mehr als zehn Bewerber – bei Sammelausschreibungen mehr als zwanzig Bewerber –, so
  sind mit allen Bewerbern vorerst einzelne … Verfahrensschritte durchzuführen und zu bewerten.“ Die weiteren Schritte
  gehen an „die zehn besten Bewerber – bei Sammelausschreibungen als die, einer Zahl der ausgeschriebenen Planstellen
  vermehrt um zehn, besten Bewerber“.
* **§ 8 Abs 5:** „Besteht ein Verfahrensschritt aus mehreren Teilbereichen zur Beurteilung von fachlichen Qualifikationen, so
  darf dieser Verfahrensschritt insgesamt nur dann positiv bewertet werden, wenn jeder einzelne Teilbereich positiv beurteilt
  wurde.“
* **§ 8 Abs 6 Satz 1:** „Jedem einzelnen Bewerber ist unverzüglich, längstens jedoch innerhalb einer Woche nach dem letzten
  Verfahrensschritt, schriftlich mitzuteilen, ob er … gereiht worden ist oder nicht.“
* **§ 10 Abs 1:** „Ein Bewerber, der für die Aufnahme in den Landesdienst nicht in Betracht kommt, hat binnen drei Tagen nach
  Erhalt dieser Information (§ 8 Abs.6) die Möglichkeit, von der Landesregierung Information zu begehren“
* **§ 10 Abs 3:** „Beträgt der Durchschnittswert eines Bewerbers, der Informationen nach Abs. 1 begehrt, mindestens 3, so hat er
  die Möglichkeit, von der Landesregierung binnen drei Tagen nach Erhalt der Antwort nach Abs. 2 die amtswegige Überprüfung
  seiner Beurteilung zu begehren.“
* **§ 11 Abs 2:** „Das Ergebnis des Objektivierungsverfahrens gilt nicht als Aufnahmeempfehlung, wenn sich für alle Bewerber
  … eine Durchschnittsnote ergeben hat, die schlechter als die Note 3 ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 30. 12. 2026 mit `Krnt ObjektivierungsG`: Vwgh 14 Treffer, davon zehn in der Liste gezeigt (Normen §§ 1, 14, 15, 16
der Fassung 1992 mit Änderungen); Vfgh 6 Treffer (Normen §§ 13, 15, 16, 24, 37; G3/2020 zu §§ 15 und 16 nur als Zurückweisung).
Je modellierten Paragraphen (`Krnt ObjektivierungsG § 4`, `§ 5`, `§ 6`, `§ 8`, `§ 10`, `§ 11`, Vwgh und Vfgh) jeweils 0 Treffer.
Die Suche nach der Norm kann Entscheidungen übersehen, die den Paragraphen nur im Text nennen. Kein Rechtssatz in diesem Modul.

## Befunde

* **Ausschreibung entfällt nicht von selbst (`unterbleibenAbs3`, `unterbleibenAbs4`, `unterbleibenAbs5`):** § 4 Abs 3 bis 5 sagen „darf unterbleiben“.
  Die unbestimmten Voraussetzungen (wichtige dienstliche Gründe, dringender Bedarf) werden als Wertung abgefragt. Ob die Befugnis ausgeübt wird, bleibt
  eine Entscheidung der Landesregierung. Bei Abs 5 lit b ist das halbe Jahr gerechnet; endet das Dienstverhältnis genau am gleichen Tag sechs Monate
  nach dem Beginn, ist das `offen`.
* **Zwei-Jahres-Frist, „oder“ (`zweiJahreFrist`):** lit b verbindet das Verfahren und das Ende des Dienstverhältnisses mit „oder“.
  Gelesen wird: einer der beiden Zeitpunkte liegt nicht länger als zwei Jahre zurück. Die Gegenlesart (nur das Verfahren) würde den
  zweiten Halbsatz streichen und ist darum nicht gewählt. Die Zählung: der Begründungstag liegt nicht nach dem gleichen Tag zwei Jahre
  später (Annahme). Für den 29. Februar gilt die Klemmregel des Datumsmoduls (28. Februar).
* **Frist „binnen drei Tagen“ und „innerhalb einer Woche“ (`fristGewahrt`):** Der Tag des Ereignisses zählt nicht. Ob sich ein Ende an einem
  freien Tag nach § 33 Abs 2 AVG verschiebt, sagt das K-OG nicht. Bis zum rechnerischen Ende ist die Handlung rechtzeitig (`ja`), nach dem verschobenen
  Ende zu spät (`nein`), dazwischen `offen`. Landesfeiertage sind nicht berücksichtigt. Ereignisse vor 2000 sind nicht gerechnet (`offen`).
* **Mitteilung nach der Überprüfung (`ueberpruefungMitgeteiltRechtzeitig`):** § 10 Abs 6 nennt zwei Wochen, aber keinen Beginn. Sicher rechtzeitig ist
  die Mitteilung binnen zwei Wochen ab dem Begehren, sicher zu spät erst mehr als zwei Wochen nach dem Ende der Überprüfung.
* **Ausschreibung ausgenommen (`ausschreibungEntfaellt`):** Die lit b, c, d, e, g, h und i des § 4 Abs 6 verlangen eine befristete Aufnahme; ohne sie
  entfällt die Ausschreibung nicht. Bei lit a und f ist die Befristung ohne Bedeutung.
* **Vorauswahl (`vorauswahlNoetig`):** Die Schwelle ab 1. 1. 2022 ist „mehr als zehn“ und bei Sammelausschreibungen „mehr als zwanzig“.
  Die Ausnahme „es sei denn, dass einer der … Verfahrensschritte … mit der Note 5 bewertet worden ist“ (§ 6 Abs 3 Satz 2) ist nicht
  modelliert: ihr Bezug ist im Wortlaut nicht eindeutig.
* **Teilbereiche (`schrittPositivErlaubt`):** § 8 Abs 5 sagt „nur dann positiv … wenn“: Das ist eine notwendige Bedingung. Ein negativer
  Teil schließt die positive Bewertung aus (`nein`); alle positiven Teile erlauben sie nur (`offen`), sie schreiben sie nicht vor.
* **Höchstfrist für die Mitteilung (`mitteilungInHoechstfrist`):** § 8 Abs 6 setzt eine Höchstfrist („längstens“) und verlangt
  „unverzüglich“. Gerechnet wird nur die Höchstfrist; „unverzüglich“ ist nicht gerechnet. Der Tag der Mitteilung liegt nach dem letzten
  Verfahrensschritt (Tatsache, nicht geprüft).
* **Aufnahmeempfehlung (`aufnahmeempfehlung`):** § 11 Abs 2 fragt nach „allen Bewerbern“. Eine Empfehlung fehlt nur, wenn der beste
  Durchschnitt schlechter als 3 ist. Ein Durchschnitt von genau 3,00 ist nicht „schlechter als die Note 3“ und gilt als Empfehlung.
  Durchschnittswerte sind in Hundertsteln angegeben; § 3 der Kärntner Objektivierungsverordnung verlangt zwei Dezimalstellen
  (‚Errechnete Durchschnittsnoten sind mit zwei Dezimalstellen zu ermitteln‘). § 11 Abs 1 (Empfehlung für den an erster
  Stelle Gereihten) ist nur über den Ausschluss in Abs 2 gerechnet.
* **„Mindestens 3“ bei Noten (`ueberpruefungBegehrbar`):** § 10 Abs 3 lässt offen, ob der Zahlenwert ab 3,00 oder mindestens die
  Note 3 gemeint ist. Sicher `ja` ist nur der Durchschnitt 3,00; andere Werte sind innerhalb der Frist `offen`.
* **Verfahrensschritte:** Ob das Verfahren die Verordnung nach § 6 Abs 5 eingehalten hat, ist keine Eingabe dieses Moduls.

## Nicht modelliert

* § 2 lit b (Landeslehrer, Leitungen an Pflichtschulen): nur als Tatsache `landeslehrer` in `geltungsbereich`.
* § 3 (KABEG): eigener Geltungsbereich, nicht geprüft.
* § 4 Abs 1 (Pflicht zur Ausschreibung vor jeder Begründung) als Rechtsfolge: nur die Befugnis des Abs 3 und die Ausnahmen des Abs 6 sind gerechnet.
* § 4 Abs 6, die übrigen Voraussetzungen der lit: als Eingabe `tatbestand` vorausgesetzt (etwa die besondere Eignung des Arbeitsplatzes bei f).
* § 5 Abs 1 (Inhalt der Ausschreibung).
* § 6 Abs 1a bis 1c (Wechsel ohne neues Verfahren nach sieben Jahren, Lehrverhältnis, Hemmung durch Präsenz- oder Zivildienst): rechenbar, nicht modelliert.
* § 6 Abs 2, 5 und 6 (Anforderungsprofil, Verfahrensschritte nach der Verordnung); § 6 Abs 4 Satz 2 (Gutachter beim Bewerbergespräch).
* § 7 (Gutachter), § 9 (begleitende Kontrolle), § 10 Abs 4, 5, 6 Satz 2, 7 und 8 (Gang und Folgen der Überprüfung).
* § 8 Abs 1 bis 3: Bewertung durch die Gutachter und Verordnung nach Abs 2.
* § 10 Abs 3 Eingaben „nicht in Betracht kommt“ und „Information begehrt“: als Tatsachen in `ueberpruefungBegehrbar`, nicht aus dem Verfahren abgeleitet.
* § 11 Abs 3 (Entscheidung gegen die Empfehlung, Quartalsbericht an den Landtag).
* § 12 bis § 24 (Leitungsfunktionen, KABEG), § 38 und § 39 (Übergangs- und Schlussbestimmungen der Novellen, außer den im Geltungsbeginn genannten).

-/

-- Modultabelle: §§ 2, 4, 5, 6, 8, 10, 11 Kärntner Objektivierungsgesetz (K-OG) | `geltungsbereich`, `ausschreibungEntfaellt`, `unterbleibenAbs3`, `unterbleibenAbs4`, `unterbleibenAbs5`, `bewerbungsfristMindestens`, `einbeziehung`, `vorauswahlNoetig`, `mitteilungInHoechstfrist`, `ueberpruefungBegehrbar`, `ueberpruefungMitgeteiltRechtzeitig`, `aufnahmeempfehlung`, `empfehlungsArt`

namespace AustrianLawLean.KtnOG.Objektivierung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Grundbausteine -/

/-- Die Fassung, die dieses Modell trägt: ab 1. Jänner 2022 (siehe Geltungsbeginn im Kopf). -/
def fassungBeginn : Datum := ⟨2022, 1, 1⟩

/-- Liegt der Stichtag in der modellierten Fassung? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Eine Frist von `tage` Kalendertagen ab `ereignis` ist für eine Handlung am `tag` gewahrt. Der Tag des Ereignisses zählt nicht. Offen ist, ob
    sich ein Ende an einem freien Tag verschiebt (§ 33 Abs 2 AVG): `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen
    `offen` (`Grundlagen.Fristende`). Ereignisse vor 2000 sind nicht gerechnet (`offen`). -/
def fristGewahrt (ereignis tag : Datum) (tage : Nat) : Wertung :=
  if ereignis.jahr < 2000 then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ereignis tage) tag

/-! ## § 2: Geltungsbereich -/

/-- § 2 lit a und b: Das Gesetz gilt nicht, wenn dienstrechtliche Bestimmungen gesonderte Aufnahmeverfahren enthalten (Wertung)
    oder für Landeslehrer und Leitungen an öffentlichen Pflichtschulen (Tatsache `landeslehrer`).
    @key 10000149/p2 -/
def geltungsbereich (gesonderteVerfahren : Wertung) (landeslehrer : Bool) : Wertung :=
  nicht (oder gesonderteVerfahren (ofBool landeslehrer))

/-! ## § 4 Abs 6: Ausschreibung hat zu unterbleiben -/

/-- Die Fälle des § 4 Abs 6 lit a bis i. Ihre Voraussetzungen (etwa die Befristung für die Dauer der Funktion bei lit b bis e, g)
    sind als Eingabe `voraussetzungen` in `ausschreibungEntfaellt` zu geben. -/
inductive Ausnahme6 where
  /-- lit a: Ferialpraktikanten. -/
  | ferialpraktikant
  /-- lit b: Mitarbeiter im Sekretariat eines Mitgliedes der Landesregierung, befristet für die Dauer der Funktion. -/
  | sekretariat
  /-- lit c: Mitarbeiter in den Klubs der im Landtag vertretenen Parteien, befristet für die Dauer der Funktion. -/
  | klubs
  /-- lit d: dem Präsidenten des Landtages beigestellter Kraftwagenlenker, befristet für die Dauer der Funktion. -/
  | kraftwagenlenker
  /-- lit e: befristet aufgenommene Mitarbeiter, für deren Arbeitsplatz das Arbeitsmarktservice Zuschüsse leistet. -/
  | ams
  /-- lit f: Arbeitsplatz, der für Behinderte besonders geeignet ist, besetzt mit positiver Entscheidung nach § 14 BEinstG. -/
  | behinderteneinstellung
  /-- lit g: Leiter des Landespressedienstes und des Protokolls, befristet für die laufende Gesetzgebungsperiode. -/
  | pressedienst
  /-- lit h: Personen in der Ausbildung zur Pflegeassistenz nach einem Auswahlverfahren, für die Dauer der Ausbildung. -/
  | pflegeassistenz
  /-- lit i: Personen, die im Fall einer Naturkatastrophe befristet zur Bewältigung des Einsatzes aufgenommen werden. -/
  | naturkatastrophe
  deriving DecidableEq, Repr

/-- Ab welchem Tag die Ausnahme im Gesetz steht: lit h seit 1. 9. 2022, lit i seit 1. 1. 2024, die übrigen seit 1. 1. 2022. -/
def Ausnahme6.ab : Ausnahme6 → Datum
  | .pflegeassistenz => ⟨2022, 9, 1⟩
  | .naturkatastrophe => ⟨2024, 1, 1⟩
  | _ => fassungBeginn

/-- Verlangt die lit eine befristete Aufnahme? lit a und f tun das nicht. -/
def Ausnahme6.befristungNoetig : Ausnahme6 → Bool
  | .ferialpraktikant => false
  | .behinderteneinstellung => false
  | _ => true

/-- § 4 Abs 6: Entfällt die Ausschreibung wegen der Ausnahme `g`? `tatbestand`: die Personengruppe der lit liegt vor; `befristet`: die Aufnahme ist
    befristet, wie es die lit verlangt. Die Ausnahme muss zum Stichtag im Gesetz stehen. `none` vor der modellierten Fassung.
    @key 10000149/p4/abs6 -/
def ausschreibungEntfaellt (g : Ausnahme6) (stichtag : Datum) (tatbestand befristet : Bool) : Option Bool :=
  if inFassung stichtag then some (tatbestand && (!g.befristungNoetig || befristet) && Datum.le g.ab stichtag) else none

/-! ## § 4 Abs 4 und 5: weitere Befugnisse zum Unterbleiben -/

/-- § 4 Abs 4: Eine weitere Ausschreibung darf unterbleiben, wenn besondere Qualifikationen dringend gebraucht werden, die ehestmögliche Begründung
    für einen geordneten Dienstbetrieb erforderlich ist und eine frühere Ausschreibung zu keiner Aufnahmeempfehlung geführt hat.
    @key 10000149/p4/abs4 -/
def unterbleibenAbs4 (stichtag : Datum) (dringenderBedarf ehestmoeglich : Wertung) (fruehereOhneEmpfehlung : Bool) : Option Wertung :=
  if inFassung stichtag then some (und (und dringenderBedarf ehestmoeglich) (ofBool fruehereOhneEmpfehlung)) else none

/-- „Längstens für die Dauer von einem halben Jahr“: `ja`, wenn das Ende vor dem gleichen Tag sechs Monate nach dem Beginn liegt, `offen` an diesem
    Tag selbst, sonst `nein`. -/
def hoechstensHalbesJahr (beginn ende : Datum) : Wertung :=
  if Datum.lt ende (beginn.plusMonate 6) then ja
  else if Datum.le ende (beginn.plusMonate 6) then offen
  else nein

/-- § 4 Abs 5: Die Ausschreibung darf unterbleiben bei einem projektbezogenen, befristeten Dienstverhältnis (lit a) oder wenn ein unvorhersehbarer,
    dringender Bedarf nicht nach Abs 3 gedeckt werden kann, das Dienstverhältnis längstens ein halbes Jahr dauert und währenddessen ausgeschrieben
    werden soll (lit b).
    @key 10000149/p4/abs5 -/
def unterbleibenAbs5 (stichtag : Datum) (projektbefristet : Bool) (unvorhersehbarDringend nichtNachAbs3 : Wertung) (beginn ende : Datum)
    (ausschreibungWaehrend : Wertung) : Option Wertung :=
  if inFassung stichtag then
    some (oder (ofBool projektbefristet)
      (und (und (und unvorhersehbarDringend nichtNachAbs3) (hoechstensHalbesJahr beginn ende)) ausschreibungWaehrend))
  else none

/-! ## § 4 Abs 3: Ausschreibung darf unterbleiben (Befugnis) -/

/-- Die Tatsachen und Wertungen des § 4 Abs 3 lit a bis c und der „wichtigen dienstlichen Gründe“. Keine Voreinstellungen. -/
structure Wiederverwendung where
  /-- lit a: Die Person hat sich aufgrund einer vorausgegangenen Ausschreibung dem Objektivierungsverfahren unterzogen. -/
  vorausgegangen : Bool
  /-- lit b: Tag des Objektivierungsverfahrens. -/
  verfahrenAm : Datum
  /-- lit b: Ende des auf dieses Verfahren begründeten Dienstverhältnisses; `none`, wenn keines begründet wurde. -/
  dienstverhaeltnisEnde : Option Datum
  /-- lit c: Die zu besetzende Planstelle ist der Planstelle vergleichbar, für die sich die Person beworben hat. Keine Voreinstellung. -/
  vergleichbar : Wertung
  /-- „aus wichtigen dienstlichen Gründen“, etwa dringender Personalbedarf. Keine Voreinstellung. -/
  wichtigeGruende : Wertung

/-- Der Begründungstag `tag` liegt nicht nach dem gleichen Tag zwei Jahre nach `ereignis` (Klemmregel des Datumsmoduls). -/
def innerhalbZweiJahre (ereignis tag : Datum) : Bool := Datum.le tag (Datum.plusJahre ereignis 2)

/-- Lit b („oder“): das Verfahren oder das Ende des Dienstverhältnisses liegt nicht länger als zwei Jahre zurück. -/
def zweiJahreFrist (w : Wiederverwendung) (begruendung : Datum) : Bool :=
  innerhalbZweiJahre w.verfahrenAm begruendung ||
    (match w.dienstverhaeltnisEnde with
     | some e => innerhalbZweiJahre e begruendung
     | none => false)

/-- § 4 Abs 3 lit a bis c und die wichtigen Gründe: Die Ausschreibung darf unterbleiben, wenn alle Voraussetzungen zutreffen
    (Befugnis, keine Pflicht). `none` vor der modellierten Fassung.
    @key 10000149/p4/abs3 -/
def unterbleibenAbs3 (w : Wiederverwendung) (stichtag : Datum) : Option Wertung :=
  if inFassung stichtag then
    some (und (und (und (ofBool w.vorausgegangen) (ofBool (zweiJahreFrist w stichtag))) w.vergleichbar) w.wichtigeGruende)
  else none

/-! ## § 5 Abs 2: Frist der Ausschreibung -/

/-- § 5 Abs 2: Die Bewerbungsfrist ist mit mindestens zwei Wochen festzusetzen. Gezählt werden Kalendertage ab der
    Ausschreibung; der Tag der Ausschreibung zählt nicht (Annahme). Der Wortlaut gilt seit 1992.
    @key 10000149/p5/abs2 -/
def bewerbungsfristMindestens (ausschreibung frist : Datum) : Bool :=
  Datum.le (Datum.plusTage ausschreibung 14) frist

/-! ## § 5 Abs 3: Ausscheiden von Bewerbern -/

/-- § 5 Abs 3: Wer eine Bedingung der Ausschreibung oder eine verpflichtende Voraussetzung nicht erfüllt oder eine erforderliche Unterlage nicht
    beibringt, ist nicht einzubeziehen (`nein`). Ist alles erfüllt, ordnet der Satz die Einbeziehung nicht an: `offen`.
    @key 10000149/p5/abs3 -/
def einbeziehung (bedingungen voraussetzungen unterlagen : Wertung) : Wertung :=
  if und (und bedingungen voraussetzungen) unterlagen = nein then nein else offen

/-! ## § 6 Abs 4: nur ein Bewerber -/

/-- § 6 Abs 4 Satz 1: Bei nur einem Bewerber besteht das Verfahren aus einem Verfahrensschritt (dem Bewerbergespräch). `none`: nicht dieser Fall
    oder vor der modellierten Fassung.
    @key 10000149/p6/abs4/satz1 -/
def schritteBeiEinemBewerber (stichtag : Datum) (bewerber : Nat) : Option Nat :=
  if inFassung stichtag && decide (bewerber = 1) then some 1 else none

/-! ## § 6 Abs 3: Vorauswahl -/

/-- Die Schwelle des § 6 Abs 3 ab 1. 1. 2022: mehr als zehn Bewerber, bei Sammelausschreibungen mehr als zwanzig. -/
def vorauswahlSchwelle (sammel : Bool) : Nat := if sammel then 20 else 10

/-- § 6 Abs 3 Satz 1: Mit mehr als einem Verfahrensschritt und mehr Bewerbern als die Schwelle werden zuerst einzelne Schritte mit
    allen Bewerbern durchgeführt. `none` vor der modellierten Fassung.
    @key 10000149/p6/abs3/satz1 -/
def vorauswahlNoetig (stichtag : Datum) (sammel : Bool) (bewerber : Nat) (mehrereSchritte : Bool) : Option Bool :=
  if inFassung stichtag then some (mehrereSchritte && decide (vorauswahlSchwelle sammel < bewerber)) else none

/-- § 6 Abs 3 Satz 2: Höchstzahl der besten Bewerber, die weiter beteiligt werden, ohne die Ausnahme der Note 5 gerechnet (mit ihr können
    es weniger sein; Gleichstand ist nicht gerechnet): zehn, bei Sammelausschreibungen die Zahl der Planstellen vermehrt um zehn.
    `none` vor der modellierten Fassung.
    @key 10000149/p6/abs3/satz2 -/
def weiterBeteiligte (stichtag : Datum) (sammel : Bool) (planstellen : Nat) : Option Nat :=
  if inFassung stichtag then some (if sammel then planstellen + 10 else 10) else none

/-! ## § 8: Teilbereiche und Mitteilung -/

/-- Wen § 8 Abs 4 vorzieht. -/
inductive Vorzug | erster | zweiter | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 4: Bei gleichem Durchschnittswert ist vorzuziehen, wer bei den besonders zu gewichtenden Kriterien die bessere Durchschnittsnote hat (die
    niedrigere Zahl). Gleiche Noten auch dort: `offen`. `none`, wenn die Durchschnittswerte verschieden sind (dann greift Abs 4 nicht).
    Alle Werte in Hundertsteln.
    @key 10000149/p8/abs4 -/
def vorzugBeiGleichstand (schnitt1 schnitt2 gewichtet1 gewichtet2 : Nat) : Option Vorzug :=
  if schnitt1 ≠ schnitt2 then none
  else if gewichtet1 < gewichtet2 then some .erster
  else if gewichtet2 < gewichtet1 then some .zweiter
  else some .offen

/-- § 8 Abs 5: Ein negativer Teilbereich schließt die positive Bewertung aus (`nein`). Alle positiven Teilbereiche erlauben sie nur
    (`offen`): der Satz ist eine notwendige Bedingung, keine Pflicht.
    @key 10000149/p8/abs5 -/
def schrittPositivErlaubt (teile : List Wertung) : Wertung :=
  if teile.any (fun w => w = nein) then nein else offen

/-- § 8 Abs 6 Satz 1: Höchstfrist für die Mitteilung, eine Woche (sieben Kalendertage) nach dem letzten Verfahrensschritt.
    „Unverzüglich“ ist nicht gerechnet.
    @key 10000149/p8/abs6/satz1 -/
def mitteilungInHoechstfrist (letzterSchritt mitteilung : Datum) : Wertung :=
  fristGewahrt letzterSchritt mitteilung 7

/-! ## § 10: Begehren -/

/-- § 10 Abs 1: Das Begehren um Information ist binnen drei Tagen nach Erhalt der Mitteilung (§ 8 Abs 6) zu stellen.
    @key 10000149/p10/abs1/satz1 -/
def informationsbegehrenRechtzeitig (erhalt begehren : Datum) : Wertung :=
  fristGewahrt erhalt begehren 3

/-- § 10 Abs 3: Die amtswegige Überprüfung kann begehrt werden, wenn der Bewerber nicht in Betracht kommt, Information nach Abs 1
    begehrt hat und der Durchschnittswert „mindestens 3“ ist, binnen drei Tagen nach der Antwort. Die Werte sind Noten: „mindestens 3“
    kann den Zahlenwert ab 3,00 oder mindestens die Note 3 (Zahlenwert bis 3,00) meinen. Nur bei genau 3,00 (300 Hundertstel) stimmen
    beide Lesarten überein; sonst ist das Ergebnis innerhalb der Frist `offen`. Ohne die beiden Tatsachen und nach der Frist `nein`.
    @key 10000149/p10/abs3 -/
def ueberpruefungBegehrbar (nichtInBetracht informationBegehrt : Bool) (durchschnittHundertstel : Nat)
    (antwort begehren : Datum) : Wertung :=
  if nichtInBetracht && informationBegehrt then
    if durchschnittHundertstel = 300 then fristGewahrt antwort begehren 3
    else und offen (fristGewahrt antwort begehren 3)
  else nein

/-- § 10 Abs 2: Die Fragen sind längstens innerhalb einer Woche nach ihrem Einlangen zu beantworten.
    @key 10000149/p10/abs2 -/
def beantwortungRechtzeitig (einlangen antwort : Datum) : Wertung :=
  fristGewahrt einlangen antwort 7

/-- § 10 Abs 6 Satz 1: Das Ergebnis der Überprüfung ist längstens binnen zwei Wochen mitzuteilen. Der Text nennt keinen Beginn: `ja` binnen zwei
    Wochen ab dem Begehren, `nein` erst mehr als zwei Wochen nach dem Ende der Überprüfung, sonst `offen`.
    @key 10000149/p10/abs6/satz1 -/
def ueberpruefungMitgeteiltRechtzeitig (begehren pruefungEnde mitteilung : Datum) : Wertung :=
  if fristGewahrt begehren mitteilung 14 = ja then ja
  else if fristGewahrt pruefungEnde mitteilung 14 = nein then nein
  else offen

/-! ## § 11 Abs 2: Aufnahmeempfehlung -/

/-- § 11 Abs 2: Das Ergebnis gilt nicht als Aufnahmeempfehlung, wenn für alle Bewerber eine Durchschnittsnote schlechter als 3
    ergeben hat; sonst gilt es als Empfehlung für den an erster Stelle Gereihten. Durchschnitte in Hundertsteln
    (3,00 ist 300, „schlechter als 3“ heißt mehr als 300). Ohne Bewerber `none`.
    @key 10000149/p11/abs2/satz1 -/
def aufnahmeempfehlung (durchschnitte : List Nat) : Option Wertung :=
  match durchschnitte with
  | [] => none
  | _ :: _ => some (if durchschnitte.all (fun d => 300 < d) then nein else ja)

/-- Was das Ergebnis des Verfahrens ist. -/
inductive Empfehlung | aufnahme | besetzung | keine
  deriving DecidableEq, Repr

/-- § 11 Abs 4: Ist die erstgereihte Person schon Landesbediensteter, gilt das Ergebnis als Empfehlung für die Besetzung der Planstelle; Abs 2 gilt
    sinngemäß. Sonst Aufnahmeempfehlung (Abs 1). `none` ohne Bewerber.
    @key 10000149/p11/abs4 -/
def empfehlungsArt (durchschnitte : List Nat) (ersterIstLandesbediensteter : Bool) : Option Empfehlung :=
  (aufnahmeempfehlung durchschnitte).map fun w =>
    if w = nein then .keine else if ersterIstLandesbediensteter then .besetzung else .aufnahme

/-! ## Beispiele und Sätze -/

example : geltungsbereich .offen true = nein := by decide
example : geltungsbereich .offen false = offen := by decide
example : geltungsbereich .ja false = nein := by decide

/-- Landeslehrer fallen immer aus dem Gesetz, gleichgültig wie die Wertung zu § 2 lit a ausfällt. -/
theorem geltungsbereich_landeslehrer (g : Wertung) : geltungsbereich g true = nein := by
  cases g <;> rfl

example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 8, 31⟩ true true = some false := by decide
example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 9, 1⟩ true true = some true := by decide
example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 9, 1⟩ false true = some false := by decide
example : ausschreibungEntfaellt .naturkatastrophe ⟨2023, 12, 31⟩ true true = some false := by decide
example : ausschreibungEntfaellt .naturkatastrophe ⟨2024, 1, 1⟩ true true = some true := by decide
example : ausschreibungEntfaellt .ferialpraktikant ⟨2021, 12, 31⟩ true true = none := by decide
example : ausschreibungEntfaellt .sekretariat ⟨2026, 1, 1⟩ true false = some false := by decide

/-- Bei lit a und f kommt es auf die Befristung nicht an. -/
theorem befristung_unerheblich_a_f (stichtag : Datum) (t b1 b2 : Bool) :
    ausschreibungEntfaellt .ferialpraktikant stichtag t b1 = ausschreibungEntfaellt .ferialpraktikant stichtag t b2 ∧
    ausschreibungEntfaellt .behinderteneinstellung stichtag t b1 = ausschreibungEntfaellt .behinderteneinstellung stichtag t b2 := by
  simp [ausschreibungEntfaellt, Ausnahme6.befristungNoetig]

example : unterbleibenAbs4 ⟨2026, 1, 1⟩ .ja .ja true = some ja := by decide
example : unterbleibenAbs4 ⟨2026, 1, 1⟩ .ja .offen true = some offen := by decide
example : unterbleibenAbs4 ⟨2026, 1, 1⟩ .ja .ja false = some nein := by decide
example : unterbleibenAbs4 ⟨2021, 12, 31⟩ .ja .ja true = none := by decide

example : unterbleibenAbs5 ⟨2026, 1, 1⟩ true .nein .nein ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .nein = some ja := by decide
example : unterbleibenAbs5 ⟨2026, 1, 1⟩ false .ja .ja ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ .ja = some ja := by decide
example : unterbleibenAbs5 ⟨2026, 1, 1⟩ false .ja .ja ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ .ja = some offen := by decide
example : unterbleibenAbs5 ⟨2026, 1, 1⟩ false .ja .ja ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ .ja = some nein := by decide
example : unterbleibenAbs5 ⟨2021, 12, 31⟩ true .ja .ja ⟨2021, 3, 1⟩ ⟨2021, 8, 1⟩ .ja = none := by decide

example : einbeziehung .ja .ja .nein = nein := by decide
example : einbeziehung .ja .ja .ja = offen := by decide
example : einbeziehung .offen .ja .ja = offen := by decide

example : schritteBeiEinemBewerber ⟨2026, 1, 1⟩ 1 = some 1 := by decide
example : schritteBeiEinemBewerber ⟨2026, 1, 1⟩ 2 = none := by decide
example : schritteBeiEinemBewerber ⟨2021, 12, 31⟩ 1 = none := by decide

example : vorzugBeiGleichstand 200 200 150 180 = some .erster := by decide
example : vorzugBeiGleichstand 200 200 180 150 = some .zweiter := by decide
example : vorzugBeiGleichstand 200 200 150 150 = some .offen := by decide
example : vorzugBeiGleichstand 200 201 150 180 = none := by decide

example : beantwortungRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 29⟩ = ja := by decide
example : beantwortungRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ = nein := by decide

example : ueberpruefungMitgeteiltRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 15⟩ = ja := by decide
example : ueberpruefungMitgeteiltRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 19⟩ = offen := by decide
example : ueberpruefungMitgeteiltRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 25⟩ = nein := by decide

example : empfehlungsArt [200] true = some .besetzung := by decide
example : empfehlungsArt [200] false = some .aufnahme := by decide
example : empfehlungsArt [301] true = some .keine := by decide
example : empfehlungsArt [] true = none := by decide

example : innerhalbZweiJahre ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = true := by decide
example : innerhalbZweiJahre ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = false := by decide
example : innerhalbZweiJahre ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ = true := by decide
example : innerhalbZweiJahre ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ = false := by decide

/-- Beispiel: Verfahren im Jänner 2025, Begründung im Juni 2026, keine Dienstverhältnisse, alle Gründe da: `ja`. -/
example : unterbleibenAbs3 ⟨true, ⟨2025, 1, 15⟩, none, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some ja := by decide
/-- Beispiel: Verfahren im Juni 2023, Dienstverhältnis bis März 2025: das Ende liegt innerhalb der Frist, also `ja`. -/
example : unterbleibenAbs3 ⟨true, ⟨2023, 6, 1⟩, some ⟨2025, 3, 1⟩, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some ja := by decide
/-- Beispiel: Verfahren im Mai 2023 ohne Dienstverhältnis, Begründung im Juni 2026: die Befugnis fehlt. -/
example : unterbleibenAbs3 ⟨true, ⟨2023, 5, 31⟩, none, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some nein := by decide
/-- Ohne lit a bleibt es bei `nein`, auch wenn die Zeit passt. -/
example : unterbleibenAbs3 ⟨false, ⟨2026, 5, 1⟩, none, .offen, .ja⟩ ⟨2026, 6, 1⟩ = some nein := by decide
/-- Die wichtigen Gründe sind eine offene Wertung: alles andere passt, also `offen`. -/
example : unterbleibenAbs3 ⟨true, ⟨2025, 1, 15⟩, none, .ja, .offen⟩ ⟨2026, 6, 1⟩ = some offen := by decide

/-- Eine Frist, die auf einen Werktag fällt, ist mit dem Ende gewahrt; einen Tag danach nicht. -/
example : fristGewahrt ⟨2026, 12, 22⟩ ⟨2026, 12, 29⟩ 7 = ja := by decide
example : fristGewahrt ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ 7 = nein := by decide
/-- Das rechnerische Ende ist der Dreikönigstag (Feiertag): bis zum nächsten Werktag `offen`, danach `nein`. -/
example : fristGewahrt ⟨2026, 12, 30⟩ ⟨2027, 1, 7⟩ 7 = offen := by decide
example : fristGewahrt ⟨2026, 12, 30⟩ ⟨2027, 1, 8⟩ 7 = nein := by decide
example : fristGewahrt ⟨2026, 12, 30⟩ ⟨2027, 1, 6⟩ 7 = ja := by decide
/-- Das Ende fällt auf Samstag, 26. Dezember 2026: Montag, 28. Dezember, ist die letzte Möglichkeit, danach `nein`. -/
example : fristGewahrt ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ 3 = offen := by decide
example : fristGewahrt ⟨2026, 12, 23⟩ ⟨2026, 12, 29⟩ 3 = nein := by decide
/-- Ende am 24. Dezember (unsicher): bis zum nächsten sicheren Werktag, Montag, 28. Dezember, `offen`, danach `nein`. -/
example : fristGewahrt ⟨2026, 12, 21⟩ ⟨2026, 12, 28⟩ 3 = offen := by decide
example : fristGewahrt ⟨2026, 12, 21⟩ ⟨2027, 3, 1⟩ 3 = nein := by decide

example : bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = false := by decide
example : bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true := by decide

example : vorauswahlNoetig ⟨2026, 1, 1⟩ false 11 true = some true := by decide
example : vorauswahlNoetig ⟨2026, 1, 1⟩ false 10 true = some false := by decide
example : vorauswahlNoetig ⟨2026, 1, 1⟩ true 20 true = some false := by decide
example : vorauswahlNoetig ⟨2026, 1, 1⟩ true 21 true = some true := by decide
example : vorauswahlNoetig ⟨2021, 12, 31⟩ false 11 true = none := by decide
example : weiterBeteiligte ⟨2026, 1, 1⟩ true 3 = some 13 := by decide
example : weiterBeteiligte ⟨2026, 1, 1⟩ false 3 = some 10 := by decide
example : weiterBeteiligte ⟨2021, 12, 31⟩ false 3 = none := by decide

example : schrittPositivErlaubt [ja, nein, offen] = nein := by decide
example : schrittPositivErlaubt [ja, offen] = offen := by decide
example : schrittPositivErlaubt [ja, ja] = offen := by decide

example : mitteilungInHoechstfrist ⟨2026, 12, 22⟩ ⟨2026, 12, 29⟩ = ja := by decide
example : mitteilungInHoechstfrist ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ = nein := by decide

example : informationsbegehrenRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 25⟩ = ja := by decide
example : ueberpruefungBegehrbar true true 299 ⟨2026, 12, 22⟩ ⟨2026, 12, 23⟩ = offen := by decide
example : ueberpruefungBegehrbar true true 450 ⟨2026, 12, 22⟩ ⟨2026, 12, 23⟩ = offen := by decide
example : ueberpruefungBegehrbar true true 450 ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ = nein := by decide
example : ueberpruefungBegehrbar true true 300 ⟨2026, 12, 22⟩ ⟨2026, 12, 23⟩ = ja := by decide
example : ueberpruefungBegehrbar false true 300 ⟨2026, 12, 22⟩ ⟨2026, 12, 23⟩ = nein := by decide

example : aufnahmeempfehlung [300] = some ja := by decide
example : aufnahmeempfehlung [301] = some nein := by decide
example : aufnahmeempfehlung [301, 290] = some ja := by decide
example : aufnahmeempfehlung [] = none := by decide

example : unterbleibenAbs5 ⟨2026, 1, 1⟩ false .nein .ja ⟨2026, 3, 1⟩ ⟨2026, 8, 1⟩ .ja = some nein := by decide
example : einbeziehung .nein .ja .ja = nein := by decide
example : ueberpruefungMitgeteiltRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 16⟩ = offen := by decide
example : ueberpruefungMitgeteiltRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 24⟩ = offen := by decide
example : fristGewahrt ⟨1999, 6, 1⟩ ⟨1999, 6, 2⟩ 3 = offen := by decide
example : fristGewahrt ⟨2000, 6, 6⟩ ⟨2000, 6, 7⟩ 3 = ja := by decide

end AustrianLawLean.KtnOG.Objektivierung
