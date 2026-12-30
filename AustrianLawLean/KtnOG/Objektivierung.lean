import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.AVG.Fristen

/-!
# Kärntner Objektivierungsgesetz (K-OG): Ausschreibung und Auswahl bei der Aufnahme in den Landesdienst (§§ 2, 4, 5, 6, 8, 10, 11)

Fassung: RIS, Landesrecht Kärnten, K-OG, Gesetzesnummer `10000149`, Stand 30. Dezember 2026 (Abruf 29. Dezember 2026).
Dokumentnummern: § 2 `LKT12002201` (1. 11. 1992), § 4 `LKT40018541` (1. 1. 2024), § 5 `LKT12002204` (1. 11. 1992),
§ 6 `LKT40018542` (1. 1. 2024), § 8 `LKT12002207` (1. 11. 1992), § 10 `LKT40012581` (1. 12. 2018), § 11 `LKT12002210`
(1. 11. 1992). Frühere Fassungen, gegen die geprüft wurde (RIS-Abruf mit Datum, ohne eigene Dokumentnummer im Modell): § 4 am 1. 6. 2021,
1. 3. 2022 und 1. 6. 2023; § 6 am 1. 6. 2021, 1. 3. 2022 und 1. 6. 2023; § 10 am 1. 6. 2018.

@nicht-modelliert 10000149/p4/abs1: Ausschreibungspflicht und Sammelausschreibung; Grundsatz ohne Rechenregel.
@nicht-modelliert 10000149/p4/abs2: Ort der Veröffentlichung.
@nicht-modelliert 10000149/p4/abs4: Dringender Bedarf an besonderen Qualifikationen; nicht gerechnet.
@nicht-modelliert 10000149/p4/abs5: Unterbleiben bei befristeten Dienstverhältnissen; nicht gerechnet.
@nicht-modelliert 10000149/p5/abs1: Inhalt der Ausschreibung.
@nicht-modelliert 10000149/p5/abs3: Ausscheiden verspäteter oder unvollständiger Bewerbungen; nicht gerechnet.
@nicht-modelliert 10000149/p5/abs4: Staatsbürgerschaft als Voraussetzung.
@nicht-modelliert 10000149/p6/abs1: Grundsatz des objektivierten Verfahrens.
@nicht-modelliert 10000149/p6/abs1a: Weiterbeschäftigung von Mitarbeitern ohne Ausschreibung; nicht gerechnet.
@nicht-modelliert 10000149/p6/abs1b: Weiterbeschäftigung; nicht gerechnet.
@nicht-modelliert 10000149/p6/abs1c: Fristhemmung zu Abs 1b.
@nicht-modelliert 10000149/p6/abs2: Anforderungsprofil.
@nicht-modelliert 10000149/p6/abs3/satz3: Mitteilung an die Bewerber.
@nicht-modelliert 10000149/p6/abs3/satz4: Keine Parteistellung.
@nicht-modelliert 10000149/p6/abs4: Verfahren bei nur einem Bewerber; nicht gerechnet.
@nicht-modelliert 10000149/p6/abs5: Verordnungsermächtigung.
@nicht-modelliert 10000149/p6/abs5a: Verordnungsermächtigung.
@nicht-modelliert 10000149/p6/abs6: Zusätzliche Verfahrensschritte.
@nicht-modelliert 10000149/p8/abs1: Beurteilung durch Gutachter.
@nicht-modelliert 10000149/p8/abs2: Verordnung über die Bewertung.
@nicht-modelliert 10000149/p8/abs3: Durchschnittsbildung; der Durchschnitt ist Eingabe.
@nicht-modelliert 10000149/p8/abs4: Reihung bei Gleichstand; nicht gerechnet.
@nicht-modelliert 10000149/p8/abs6/satz2: Mitteilung an nicht in Betracht kommende Bewerber.
@nicht-modelliert 10000149/p8/abs6/satz3: Sinngemäße Anwendung bei Sammelausschreibungen.
@nicht-modelliert 10000149/p8/abs7: Keine Parteistellung.
@nicht-modelliert 10000149/p10/abs1/lita: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs1/litb: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs1/litc: Inhalt der Information.
@nicht-modelliert 10000149/p10/abs2: Frist der Behörde für die Auskunft; nicht gerechnet.
@nicht-modelliert 10000149/p10/abs4: Gang der Überprüfung.
@nicht-modelliert 10000149/p10/abs5: Folgen der Überprüfung.
@nicht-modelliert 10000149/p10/abs6: Mitteilung des Ergebnisses.
@nicht-modelliert 10000149/p10/abs7: Verweis auf § 9.
@nicht-modelliert 10000149/p10/abs8: Keine Parteistellung.
@nicht-modelliert 10000149/p11/abs1: Ergebnis gilt als Aufnahmeempfehlung; nur über die Ausnahme in Abs 2 gerechnet.
@nicht-modelliert 10000149/p11/abs2/satz2: Kenntnisnahme durch die Landesregierung.
@nicht-modelliert 10000149/p11/abs3: Begründungspflicht bei Abweichen.
@nicht-modelliert 10000149/p11/abs4: Vorzug von Landesbediensteten; nicht gerechnet.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Funktionen zu geänderten Vorschriften antworten vor dem 1. Jänner 2022 mit `none` („nicht modelliert“), nie mit „nein“:
`ausschreibungEntfaellt`, `unterbleibenAbs3` (§ 4 Abs 3 lit d, der Vergleich mit dem Mitbewerber, galt bis 31. 12. 2021),
`vorauswahlNoetig` und `weiterBeteiligte` (§ 6 Abs 3: vor 2022 die Schwellen fünf und zehn). Die Ausnahme § 4 Abs 6 lit h
(Pflegeassistenz) steht seit 1. September 2022, lit i (Naturkatastrophe) seit 1. Jänner 2024.
Die übrigen Funktionen (§§ 5, 8, 10, 11) rechnen mit dem Wortlaut seit 1992 bzw. seit 1. 12. 2018 (§ 10: nur das Wort „fernmündlich“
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

* **Ausschreibung entfällt nicht von selbst (`unterbleibenAbs3`):** § 4 Abs 3 sagt „darf unterbleiben“ und nennt ‚wichtige dienstliche Gründe‘ als Voraussetzung. Das Modell fragt die Gründe als Wertung ab (keine Voreinstellung). Ob die Befugnis ausgeübt wird, bleibt eine
  Entscheidung der Landesregierung; das Modell beantwortet nur, ob die Voraussetzungen zutreffen. Die übrigen Ausnahmen (Abs 4 bis 6) sind
  nicht gerechnet: wer nicht unter Abs 3 fällt, kann dennoch unter Abs 6 lit a bis i fallen.
* **Zwei-Jahres-Frist, „oder“ (`zweiJahreFrist`):** lit b verbindet das Verfahren und das Ende des Dienstverhältnisses mit „oder“.
  Gelesen wird: einer der beiden Zeitpunkte liegt nicht länger als zwei Jahre zurück. Die Gegenlesart (nur das Verfahren) würde den
  zweiten Halbsatz streichen und ist darum nicht gewählt. Die Zählung: der Begründungstag liegt nicht nach dem gleichen Tag zwei Jahre
  später (Annahme). Für den 29. Februar gilt die Klemmregel des Datumsmoduls (28. Februar).
* **Frist „binnen drei Tagen“ und „innerhalb einer Woche“ (`fristGewahrt`):** Der Tag des Ereignisses zählt nicht. Eine Handlung am
  Endtag oder davor ist rechtzeitig. Ist das Ende ein Werktag, ist eine spätere Handlung `nein`. Ist es Samstag, Sonntag oder ein Feiertag
  nach ARG § 7 (ohne Karfreitag und 24. Dezember), ist eine Handlung bis zum nächsten Werktag `offen` (die Verschiebung ist nicht gelesen)
  und danach `nein`, denn jede Verschiebung reicht höchstens bis zum nächsten Werktag. Karfreitag und 24. Dezember sind als unsicher
  behandelt: auch hier `offen` nur bis zum nächsten sicheren Werktag. Landesfeiertage sind nicht geprüft. Die Tageszählung ist für Ereignisse ab 2000 geprüft; davor ist das Ergebnis `offen`.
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
* § 4 Abs 4 (dringender Bedarf, frühere Ausschreibung ohne Empfehlung) und Abs 5 (projektbezogene oder befristete Dienstverhältnisse,
  lit b: höchstens ein halbes Jahr): nicht modelliert; Abs 5 lit b ist rechenbar.
* § 4 Abs 6, die Voraussetzungen der lit b bis g und i: als Eingabe `voraussetzungen` vorausgesetzt, nicht im Einzelnen geprüft (Befristung
  für die Dauer der Funktion bei b, c, d, e, g; besondere Eignung des Arbeitsplatzes bei f; Dauer der Ausbildung bei h).
* § 5 Abs 1 und 3 (Inhalt der Ausschreibung, Ausschluss von Bewerbern, die die Bedingungen nicht erfüllen).
* § 6 Abs 1a bis 1c (Wechsel ohne neues Verfahren nach sieben Jahren, Lehrverhältnis, Hemmung durch Präsenz- oder Zivildienst): rechenbar, nicht modelliert.
* § 6 Abs 2, 4, 5 und 6 (Anforderungsprofil, Verfahrensschritte nach der Verordnung).
* § 7 (Gutachter), § 9 (begleitende Kontrolle), § 10 Abs 2 und 4 bis 8 (Beantwortung in einer Woche, Überprüfung, Mitteilung in zwei Wochen).
* § 8 Abs 1 bis 4: Bewertung durch die Gutachter, Verordnung nach Abs 2, und der Vorzug bei gleichem Durchschnitt (Abs 4) nach den gewichteten
  Kriterien des Anforderungsprofils; nicht gerechnet.
* § 10 Abs 3 Eingaben „nicht in Betracht kommt“ und „Information begehrt“: als Tatsachen in `ueberpruefungBegehrbar`, nicht aus dem Verfahren abgeleitet.
* § 11 Abs 3 und 4 (Entscheidung gegen die Empfehlung, Quartalsbericht an den Landtag, Landesbedienstete).
* § 12 bis § 24 (Leitungsfunktionen, KABEG), § 38 und § 39 (Übergangs- und Schlussbestimmungen der Novellen, außer den im Geltungsbeginn genannten).

-/

-- Modultabelle: §§ 2, 4, 5, 6, 8, 10, 11 Kärntner Objektivierungsgesetz (K-OG) | `geltungsbereich`, `ausschreibungEntfaellt`, `unterbleibenAbs3`, `bewerbungsfristMindestens`, `vorauswahlNoetig`, `mitteilungInHoechstfrist`, `ueberpruefungBegehrbar`, `aufnahmeempfehlung`

namespace AustrianLawLean.KtnOG.Objektivierung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Grundbausteine -/

/-- Die Fassung, die dieses Modell trägt: ab 1. Jänner 2022 (siehe Geltungsbeginn im Kopf). -/
def fassungBeginn : Datum := ⟨2022, 1, 1⟩

/-- Liegt der Stichtag in der modellierten Fassung? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Samstag, Sonntag oder Feiertag nach ARG § 7 (Liste im Modul `ARG.Feiertage`). -/
def wochenendeOderFeiertag (d : Datum) : Bool :=
  decide (2000 ≤ d.jahr) && (decide (AustrianLawLean.AVG.Fristen.wtNr d.toTag = 5) || decide (AustrianLawLean.AVG.Fristen.wtNr d.toTag = 6)
    || AustrianLawLean.ARG.Feiertage.istFeiertag d)

/-- Karfreitag und 24. Dezember: ob sie Werktag sind, ist nicht geprüft. Gilt für Tage ab 2000 (Tageszählung des Datumsmoduls). -/
def unsicherTag (d : Datum) : Bool :=
  decide (2000 ≤ d.jahr) && (decide (d.toTag + 2 = AustrianLawLean.ARG.Feiertage.osterTag d.jahr) || (d.monat == 12 && d.tag == 24))

/-- Werktagsstatus eines Tages: `nein` an Wochenenden und Feiertagen, `offen` an unsicheren Tagen, sonst `ja`. -/
def werktagStatus (d : Datum) : Wertung :=
  if d.jahr < 2000 then offen
  else if wochenendeOderFeiertag d then nein
  else if unsicherTag d then offen
  else ja

/-- Der erste sichere Werktag nach `d` innerhalb von `k` Tagen; unsichere Tage werden übergangen, `none`, wenn keiner kommt. -/
def naechsterWerktag (d : Datum) : Nat → Option Datum
  | 0 => none
  | k + 1 =>
    let e := Datum.plusTage d 1
    match werktagStatus e with
    | ja => some e
    | nein => naechsterWerktag e k
    | offen => naechsterWerktag e k

/-- Eine Frist von `tage` Kalendertagen ab `ereignis` ist für eine Handlung am `tag` gewahrt. Der Tag des Ereignisses zählt nicht.
    Liegt `tag` am oder vor dem rechnerischen Ende, ist es `ja`. Ist das Ende ein Werktag, ist eine spätere Handlung `nein`. Ist es
    kein oder ein unsicherer Werktag, reicht eine Verschiebung höchstens bis zum nächsten sicheren Werktag: bis dahin `offen`, danach `nein`.
    Ereignisse vor 2000 sind nicht gerechnet (`offen`). -/
def fristGewahrt (ereignis tag : Datum) (tage : Nat) : Wertung :=
  let ende := Datum.plusTage ereignis tage
  if ereignis.jahr < 2000 then offen
  else if Datum.le tag ende then ja
  else match werktagStatus ende with
    | ja => nein
    | _ =>
      match naechsterWerktag ende 14 with
      | some nw => if Datum.le tag nw then offen else nein
      | none => offen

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

/-- § 4 Abs 6: Entfällt die Ausschreibung wegen der Ausnahme `g`? Gilt, wenn die Voraussetzungen der lit erfüllt sind (Eingabe)
    und die Ausnahme zum Stichtag im Gesetz steht. `none` vor der modellierten Fassung.
    @key 10000149/p4/abs6 -/
def ausschreibungEntfaellt (g : Ausnahme6) (stichtag : Datum) (voraussetzungen : Bool) : Option Bool :=
  if inFassung stichtag then some (voraussetzungen && Datum.le g.ab stichtag) else none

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

/-! ## § 11 Abs 2: Aufnahmeempfehlung -/

/-- § 11 Abs 2: Das Ergebnis gilt nicht als Aufnahmeempfehlung, wenn für alle Bewerber eine Durchschnittsnote schlechter als 3
    ergeben hat; sonst gilt es als Empfehlung für den an erster Stelle Gereihten. Durchschnitte in Hundertsteln
    (3,00 ist 300, „schlechter als 3“ heißt mehr als 300). Ohne Bewerber `none`.
    @key 10000149/p11/abs2/satz1 -/
def aufnahmeempfehlung (durchschnitte : List Nat) : Option Wertung :=
  match durchschnitte with
  | [] => none
  | _ :: _ => some (if durchschnitte.all (fun d => 300 < d) then nein else ja)

/-! ## Beispiele und Sätze -/

example : geltungsbereich .offen true = nein := by decide
example : geltungsbereich .offen false = offen := by decide
example : geltungsbereich .ja false = nein := by decide

/-- Landeslehrer fallen immer aus dem Gesetz, gleichgültig wie die Wertung zu § 2 lit a ausfällt. -/
theorem geltungsbereich_landeslehrer (g : Wertung) : geltungsbereich g true = nein := by
  cases g <;> rfl

example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 8, 31⟩ true = some false := by decide
example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 9, 1⟩ true = some true := by decide
example : ausschreibungEntfaellt .pflegeassistenz ⟨2022, 9, 1⟩ false = some false := by decide
example : ausschreibungEntfaellt .naturkatastrophe ⟨2023, 12, 31⟩ true = some false := by decide
example : ausschreibungEntfaellt .naturkatastrophe ⟨2024, 1, 1⟩ true = some true := by decide
example : ausschreibungEntfaellt .ferialpraktikant ⟨2021, 12, 31⟩ true = none := by decide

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

end AustrianLawLean.KtnOG.Objektivierung
