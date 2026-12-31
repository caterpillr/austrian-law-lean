import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# AIDS-Gesetz 1993: Meldepflicht, Meldefrist, Untersuchung und Verbot (§§ 1 bis 4, 9 AIDSG)

Fassung: RIS, AIDS-Gesetz 1993 (Gesetzesnummer 10010768), geltende Fassung vom 28. Dezember 2026. Bundesgesetz BGBl. Nr. 728/1993
(WV), zuletzt geändert durch BGBl. I Nr. 61/2018. Dokumentnummern: § 1 `NOR12136723`, § 2 `NOR12136724`, § 3 `NOR12136725`, § 4 `NOR12136726` (alle ab 21. Oktober 1993),
§ 9 `NOR40021242` (ab 1. Januar 2002; Beträge in Euro). § 6 Abs 2 und 2a traten mit 7. Dezember 2003 außer Kraft (§ 12 Abs 2, `NOR12143579`).

Zitate (wörtlich, RIS):
* **§ 2 Abs 1 Z 1 AIDSG:** „jede gemäß § 1 manifeste Erkrankung an AIDS“ ist meldepflichtig.
* **§ 2 Abs 2 AIDSG:** „Zur Erstattung der Meldung gemäß Abs. 1 sind verpflichtet: 1. jeder freiberuflich tätige Arzt; 2. in
  Krankenanstalten der ärztliche Leiter der Krankenanstalt; 3. der Totenbeschauer oder der Prosektor.“
* **§ 3 Abs 1 AIDSG:** „Die Meldung ist innerhalb einer Woche nach Feststehen der Diagnose schriftlich an das Bundesministerium
  für Gesundheit, Sport und Konsumentenschutz zu erstatten.“
* **§ 4 Abs 1 AIDSG:** „Personen, bei denen eine Infektion mit einem HIV nachgewiesen wurde oder das Ergebnis einer Untersuchung
  gemäß Abs. 2 nicht eindeutig negativ ist, ist es verboten, gewerbsmäßig sexuelle Handlungen am eigenen Körper zu dulden oder
  solche Handlungen an anderen vorzunehmen.“
* **§ 4 Abs 2 AIDSG:** „[…] haben sich Personen vor der Aufnahme einer Tätigkeit im Sinne des Abs. 1 einer amtsärztlichen
  Untersuchung auf das Vorliegen einer HIV-Infektion zu unterziehen. Darüber hinaus haben sich Personen, die Tätigkeiten im Sinne
  des Abs. 1 ausüben, periodisch wiederkehrend, mindestens jedoch in Abständen von drei Monaten, einer amtsärztlichen
  Untersuchung auf das Vorliegen einer HIV-Infektion zu unterziehen.“
* **§ 9 Abs 1 AIDSG:** „[…] begeht eine Verwaltungsübertretung und ist hiefür mit Geldstrafe bis zu 7 260 Euro zu bestrafen, wer
  1. entgegen § 4 Abs. 1 gewerbsmäßig sexuelle Handlungen […] duldet oder solche Handlungen an anderen vornimmt; 2. […] ohne sich
  vor der Aufnahme dieser Tätigkeit oder regelmäßig wiederkehrend einer amtsärztlichen Untersuchung gemäß § 4 Abs. 2 zu unterziehen.“
* **§ 9 Abs 2 AIDSG:** „Wer eine der im Abs. 1 bezeichneten Verwaltungsübertretungen begeht, nachdem er innerhalb der letzten
  drei Jahre schon zweimal nach Abs. 1 bestraft worden ist, ist mit Freiheitsstrafe bis zu sechs Wochen oder mit Geldstrafe bis zu
  7 260 Euro zu bestrafen.“
* **§ 9 Abs 3 AIDSG:** „[…] mit Geldstrafe bis zu 2 180 Euro zu bestrafen, wer die im § 2 Abs. 1 vorgesehene Meldung nicht oder
  nicht rechtzeitig (§ 3 Abs. 1) erstattet.“

Rechtsprechung (Quelle, kein Rechtssatz): Das Landesgericht Feldkirch (8. 1. 2002, 2 R 382/01v,
ECLI:AT:LG00929:2002:00200R00382.01V.0108.000) sagt, nach § 2 AIDSG sei nur die manifeste
Erkrankung an AIDS meldepflichtig, nicht die HIV-Infektion; das ist der Wortlaut des § 2 Abs 1 Z 1. Der OGH (28. 11. 2023, 14 Os 106/23d,
ECLI:AT:OGH0002:2023:0140OS00106.23D.1128.000) verwirft eine Rechtsrüge, die für § 178 StGB eine meldepflichtige AIDS-Erkrankung verlangte.
Die Verordnungen nach § 1 Abs 2 und § 3 Abs 3
(Infektionsnachweis, Indikatorerkrankungen, Meldeformular) sind nicht gelesen.

Lesarten des Modells:
* **Feststehen der Diagnose** (§ 3 Abs 1) ist die Tatsache des Befunds (Eingabe).
* **Wochenfrist** (§ 3 Abs 1): sieben Kalendertage nach dem Tag des Feststehens. Ein Ende am Samstag, Sonntag oder Feiertag rückt
  auf den nächsten Werktag (Art 5 EuFrÜb, VwGH 95/18/0786 für materiellrechtliche Fristen des Verwaltungsrechts; die Anwendung
  auf § 3 ist eine Lesart).
* **Untersuchungsabstand** (§ 4 Abs 2, „in Abständen von drei Monaten“): als Höchstabstand gelesen, die nächste Untersuchung ist
  spätestens drei Kalendermonate nach der letzten fällig. Fällt dieser Tag auf einen freien Tag, sagt der Text nicht, ob der Höchstabstand
  bis zum nächsten Werktag (Art 5 EuFrÜb) reicht: Zwischen dem rechnerischen Tag und diesem Werktag ist das Ergebnis `offen`.
* **Vorstrafen** (§ 9 Abs 2): „zweimal … innerhalb der letzten drei Jahre“ wird als Zahl früherer rechtskräftiger Bestrafungen
  nach Abs 1 gezählt; die Eingabe ist diese Zahl, das Modell prüft die Rechtskraft nicht.
* **Gerichtszuständigkeit**: § 9 Abs 1 gilt „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet“; das Modell setzt keine gerichtliche Tat voraus und prüft das nicht.


## Geltungsbeginn

Das Gesetz gilt seit 21. Oktober 1993 (Stammfassung BGBl. Nr. 728/1993). § 9 mit den Euro-Beträgen gilt seit 1. Januar
2002 (`NOR40021242`); `strafrahmenAm` gibt für Taten davor `none`. § 12 (Inkrafttreten von § 6 Abs 2a, Außerkrafttreten von § 6
Abs 2 und 2a am 7. Dezember 2003) ist gelesen; § 6 selbst ist nicht modelliert.

## Befunde

* **Nur die manifeste Erkrankung ist meldepflichtig** (nach dem Wortlaut). HIV-Infektion ohne AIDS-Erkrankung ist nicht meldepflichtig
  (`hiv_ohne_aids_nicht_meldepflichtig`); der Todesfall zählt nur mit AIDS-Erkrankung im Zeitpunkt des Todes (`todesfall_ohne_aids`).
* **Der Spitalsarzt meldet nicht selbst.** Nach dem Wortlaut des § 2 Abs 2 Z 2 melden in Krankenanstalten nur der ärztliche Leiter,
  nicht die übrigen Ärzte; ein angestellter Arzt ist nicht verpflichtet (`angestellter_arzt_nicht_melder`). Totenbeschauer und
  Prosektor bleiben nach Z 3 verpflichtet (Rolle `totenbeschauer`, `prosektor`).
* **Ohne Verbotsgrund kein Verbot.** Ein HIV-Nachweis oder ein nicht eindeutig negatives Ergebnis verbieten die gewerbsmäßige
  Tätigkeit; ein eindeutig negatives Ergebnis oder keine Untersuchung tun es nach § 4 Abs 1 nicht (`verbot_nur_mit_grund`).
  Keine Untersuchung verletzt aber § 4 Abs 2 und ist nach § 9 Abs 1 Z 2 strafbar (Strafrahmen: `strafrahmenAbs1`).
* **Die Strafe steigt beim dritten Mal.** Ab zwei früheren Bestrafungen in drei Jahren droht Freiheitsstrafe (§ 9 Abs 2).

## Nicht modelliert

* **Begriff AIDS (§ 1)** und die Verordnung über Infektionsnachweis und Indikatorerkrankungen (§ 1 Abs 2): ein Befund ist Eingabe,
  nicht geprüft (`aidsVorliegend` nur als Konjunktion der beiden Eingaben).
* **§ 4 Abs 3** (Ausweis durch die Bezirksverwaltungsbehörde nach § 2 der Verordnung BGBl. Nr. 314/1974): im Wortlaut gesehen
  (Tatbestände Z 1 bis 3), nicht gerechnet, weil die Verordnung nicht gelesen ist.
* **§ 4 Abs 4** (Belehrung durch den Amtsarzt) und **§§ 5 bis 8** (Aufklärung, Testverfahren, Forschung, Informationskonzept,
  Förderung): nicht modelliert; keine Rechtsfolge, die mit Eingaben gerechnet würde (§ 6 Abs 2 und 2a außer Kraft seit 7. Dezember 2003,
  nicht modelliert).
* **Verwaltungsstrafrecht** (VStG): Verfolgungsverjährung (§ 31 VStG, ein Jahr seit 1. Juli 2013) und Strafbemessung (§ 19 VStG)
  gelten daneben und sind nicht modelliert. Die Beträge (7 260 Euro, 2 180 Euro) sind die Höchststrafen im RIS-Text.
* **Zeitgrenzen**: § 9 gilt in der Fassung ab 1. Januar 2002 mit Euro-Beträgen (`NOR40021242`). Für Taten davor (Schilling-Beträge der
  früheren Fassung) ist das Modell nicht gedacht; die frühere Fassung ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 4, 9, 12 AIDS-G 1993 | `meldepflichtig`, `meldeberechtigtePflicht`, `gewerblichVerboten`, `strafrahmenAm`

namespace AustrianLawLean.AIDSG

open AustrianLawLean.Grundlagen

/-- § 1 Abs 1 AIDSG: AIDS liegt vor, wenn der Nachweis einer HIV-Infektion und mindestens eine Indikatorerkrankung vorliegen.
Beide Eingaben sind Tatsachen des Befunds; der Nachweis nach der Verordnung wird nicht geprüft. -/
def aidsVorliegend (hivNachweis indikatorErkrankung : Bool) : Bool :=
  hivNachweis && indikatorErkrankung

/-- Ein Fall, der dem § 2 Abs 1 AIDSG zugeordnet wird. -/
inductive Fall where
  /-- HIV-Infektion ohne manifeste AIDS-Erkrankung. -/
  | hivOhneAids
  /-- Manifeste AIDS-Erkrankung (§ 2 Abs 1 Z 1). -/
  | aidsManifest
  /-- Todesfall, bei dem im Zeitpunkt des Todes eine Erkrankung nach Z 1 bestand (§ 2 Abs 1 Z 2). -/
  | todesfallMitAids
  /-- Todesfall ohne eine Erkrankung nach Z 1 im Zeitpunkt des Todes. -/
  | todesfallOhneAids
  deriving DecidableEq, Repr

/-- § 2 Abs 1 AIDSG: meldepflichtig sind die manifeste Erkrankung an AIDS (Z 1) und der Todesfall mit einer Erkrankung nach Z 1 (Z 2). -/
def meldepflichtig : Fall → Bool
  | .hivOhneAids => false
  | .aidsManifest => true
  | .todesfallMitAids => true
  | .todesfallOhneAids => false

/-- Die Personen, die nach § 2 Abs 2 AIDSG zur Meldung verpflichtet sind. Der angestellte Krankenhausarzt fehlt im Wortlaut. -/
inductive Rolle where
  | freiberuflicherArzt
  | krankenanstaltAerztlicherLeiter
  | angestellterArzt
  | totenbeschauer
  | prosektor
  deriving DecidableEq, Repr

/-- § 2 Abs 2 AIDSG (Wortlaut): freiberuflicher Arzt, ärztlicher Leiter der Krankenanstalt, Totenbeschauer, Prosektor. -/
def meldeberechtigtePflicht : Rolle → Bool
  | .freiberuflicherArzt => true
  | .krankenanstaltAerztlicherLeiter => true
  | .angestellterArzt => false
  | .totenbeschauer => true
  | .prosektor => true

/-- § 3 Abs 1 AIDSG: Meldung innerhalb einer Woche nach Feststehen der Diagnose (`diagnose`), Eingang am Tag `eingang`.
Das Ende ist der siebte Tag nach der Diagnose; ein freier letzter Tag rückt nach Art 5 EuFrÜb (Lesart, siehe Kopf). -/
def meldungRechtzeitig (diagnose eingang : Datum) : Wertung.Wertung :=
  if diagnose.jahr < 2000 then .offen  -- Tageszählung erst ab 2000
  else ((Fristende.Fristfunktion.handlung .art5).ende Fristende.argKalender (Datum.plusTage diagnose 7).toTag).rechtzeitig eingang.toTag

/-- Das Untersuchungsergebnis nach § 4 Abs 2 AIDSG. -/
inductive Untersuchungsergebnis where
  | eindeutigNegativ
  | nichtEindeutig
  | keineUntersuchung
  deriving DecidableEq, Repr

/-- § 4 Abs 1 AIDSG: gewerbsmäßige sexuelle Handlungen sind verboten, wenn eine HIV-Infektion nachgewiesen wurde oder das Ergebnis
der Untersuchung nicht eindeutig negativ ist. Keine Untersuchung reicht für dieses Verbot nicht; erlaubt ist die Tätigkeit damit nicht:
ohne die Untersuchung nach § 4 Abs 2 ist sie nach § 9 Abs 1 Z 2 strafbar. -/
def gewerblichVerboten (hivNachgewiesen : Bool) (u : Untersuchungsergebnis) : Bool :=
  hivNachgewiesen || (u == .nichtEindeutig)

/-- § 4 Abs 2 AIDSG (Lesart): die nächste Untersuchung ist spätestens drei Kalendermonate nach der letzten fällig (Höchstabstand). Fällt
der Tag auf einen freien Tag, ist es bis zum nächsten Werktag nach Art 5 EuFrÜb `offen`, danach `nein`. -/
def untersuchungRechtzeitig (letzte heute : Datum) : Wertung.Wertung :=
  if letzte.jahr < 2000 then .offen  -- Tageszählung erst ab 2000
  else
    let rechnerisch := (Datum.plusMonate letzte 3).toTag
    (Fristende.Ende.aus rechnerisch
      ((Fristende.Fristfunktion.handlung .art5).ende Fristende.argKalender rechnerisch).spaet).rechtzeitig heute.toTag

/-- Der Strafrahmen einer Verwaltungsübertretung nach § 9 AIDSG. -/
inductive Strafrahmen where
  /-- Geldstrafe bis zu dem Betrag in Cent. -/
  | geld (cent : Nat)
  /-- Freiheitsstrafe bis zu den Wochen oder Geldstrafe bis zu dem Betrag in Cent. -/
  | freiheitOderGeld (wochen : Nat) (cent : Nat)
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2 AIDSG: 7 260 Euro; ab zwei Bestrafungen nach Abs 1 in den letzten drei Jahren Freiheitsstrafe bis sechs Wochen
oder Geldstrafe bis 7 260 Euro. `vorstrafen` ist die Zahl der früheren Bestrafungen nach Abs 1 (Eingabe). -/
def strafrahmenAbs1 (vorstrafen : Nat) : Strafrahmen :=
  if 2 ≤ vorstrafen then .freiheitOderGeld 6 726000 else .geld 726000

/-- Ab wann die Euro-Beträge des § 9 gelten (`NOR40021242`). -/
def geltungsbeginnStrafe : Datum := ⟨2002, 1, 1⟩

/-- Der Strafrahmen für eine Tat am Tag `tat`: vor dem 1. Januar 2002 `none` (frühere Fassung nicht gelesen). -/
def strafrahmenAm (tat : Datum) (vorstrafen : Nat) : Option Strafrahmen :=
  if Datum.le geltungsbeginnStrafe tat then some (strafrahmenAbs1 vorstrafen) else none

/-- § 9 Abs 3 AIDSG: Geldstrafe bis zu 2 180 Euro für die Meldung, die nicht oder nicht rechtzeitig erstattet wird. -/
def strafrahmenMeldung : Strafrahmen := .geld 218000

/-- § 9 Abs 3 für eine Tat am Tag `tat`: vor dem 1. Januar 2002 `none` (frühere Fassung nicht gelesen). -/
def strafrahmenMeldungAm (tat : Datum) : Option Strafrahmen :=
  if Datum.le geltungsbeginnStrafe tat then some strafrahmenMeldung else none

/-- § 9 Abs 3: ab dem 1. Januar 2002 der Euro-Betrag, davor nicht beantwortet. -/
theorem strafrahmenMeldung_grenze :
    strafrahmenMeldungAm ⟨2002, 1, 1⟩ = some (.geld 218000) ∧ strafrahmenMeldungAm ⟨2001, 12, 31⟩ = none := by
  decide

/-! ## Sätze -/

/-- § 1 Abs 1: AIDS braucht beides, den HIV-Nachweis und eine Indikatorerkrankung (Beispiel). -/
theorem aids_nur_mit_beiden : aidsVorliegend true false = false ∧ aidsVorliegend true true = true := by
  decide

/-- § 2 Abs 1 Z 1: eine HIV-Infektion ohne manifeste Erkrankung ist nicht meldepflichtig (Beispiel). -/
theorem hiv_ohne_aids_nicht_meldepflichtig : meldepflichtig .hivOhneAids = false := rfl

/-- § 2 Abs 1 Z 2: der Todesfall ohne Erkrankung nach Z 1 ist nicht meldepflichtig; mit ihr ist er es (Gegenbeispiel). -/
theorem todesfall_ohne_aids : meldepflichtig .todesfallOhneAids = false ∧ meldepflichtig .todesfallMitAids = true := by
  decide

/-- § 2 Abs 1: Meldepflicht nur für Erkrankungen nach Z 1 und Todesfälle mit einer solchen Erkrankung. -/
theorem meldepflicht_nur_aids :
    ∀ f : Fall, meldepflichtig f = true → f = .aidsManifest ∨ f = .todesfallMitAids := by
  intro f h
  cases f <;> simp_all [meldepflichtig]

/-- § 2 Abs 2 (Wortlaut): der angestellte Arzt in einer Krankenanstalt ist nicht zur Meldung verpflichtet (Beispiel). -/
theorem angestellter_arzt_nicht_melder : meldeberechtigtePflicht .angestellterArzt = false := rfl

/-- § 4 Abs 1: ein Verbot nur mit einem Grund (HIV-Nachweis oder nicht eindeutig negatives Ergebnis). -/
theorem verbot_nur_mit_grund :
    gewerblichVerboten false .eindeutigNegativ = false ∧
    gewerblichVerboten false .keineUntersuchung = false ∧
    gewerblichVerboten false .nichtEindeutig = true ∧
    gewerblichVerboten true .eindeutigNegativ = true := by
  decide

/-- § 3 Abs 1: Diagnose am Montag, 1. Juni 2026; der siebte Tag danach ist der Montag, 8. Juni. Bis dahin ist die Meldung rechtzeitig
(`ja`); ein Ende an einem Montag wird nicht verschoben. -/
theorem wochenfrist_grenze : meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = .ja := by decide

/-- § 3 Abs 1: am Tag nach der Wochenfrist (9. Juni 2026) ist die Meldung nicht mehr rechtzeitig (Beispiel). -/
theorem wochenfrist_verspaetet : meldungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = .nein := by decide

/-- § 4 Abs 2: letzte Untersuchung am 1. Mai 2026; der Tag drei Monate später ist Samstag, der 1. August. Bis dahin `ja`, am Montag,
3. August, `offen`, ab dem 4. August `nein`. -/
theorem untersuchung_samstag_offen :
    untersuchungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 1⟩ = .ja ∧ untersuchungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 3⟩ = .offen ∧
    untersuchungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 4⟩ = .nein := by decide +kernel

/-- § 9 Abs 2: die erste Bestrafung nach Abs 1 bleibt beim Geldstrafrahmen; ab zwei früheren Bestrafungen in drei Jahren droht Freiheit. -/
theorem dritte_tat_freiheitsstrafe :
    strafrahmenAbs1 1 = .geld 726000 ∧ strafrahmenAbs1 2 = .freiheitOderGeld 6 726000 := by
  decide

/-- Vor dem 1. Januar 2002 gibt es für § 9 keinen Strafrahmen im Modell (`none`), ab dem Tag den Rahmen nach Abs 1 und 2. -/
theorem strafrahmen_fassung_grenze :
    strafrahmenAm ⟨2001, 12, 31⟩ 0 = none ∧ strafrahmenAm ⟨2002, 1, 1⟩ 0 = some (.geld 726000) := by
  decide

end AustrianLawLean.AIDSG
