import AustrianLawLean.FAGG.Ruecktrittsfrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# FAGG: Finanzdienstleistungen im Fernabsatz (§§ 18a bis 18d)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`): § 18a (`NOR40279257`), § 18b (`NOR40279258`), § 18c (`NOR40279259`), § 18d (`NOR40279260`), § 20 (`NOR40279262`).

Zitate:
* **§ 18b Abs 1 FAGG:** „… binnen 14 Tagen ohne Angabe von Gründen zurücktreten. Bei Fernabsatzverträgen über die Altersversorgung von Einzelpersonen verlängert sich diese Frist auf 30 Tage.“
* **§ 18b Abs 2 FAGG:** „Hat der Verbraucher die Vertragsbedingungen und die Informationen gemäß § 18a nicht erhalten, so endet die Rücktrittsfrist jedenfalls zwölf Monate und 14 Tage nach Abschluss des Fernabsatzvertrags. Dies gilt nicht, wenn der Verbraucher nicht über sein Rücktrittsrecht gemäß § 18a Abs. 1 Z 16 belehrt wurde.“
* **§ 18c Abs 2 FAGG:** „… spätestens aber binnen 30 Tagen nach Erhalt der Rücktrittserklärung …“ und „… spätestens aber innerhalb von 30 Tagen ab dem Tag des Rücktritts …“
* **§ 20 Abs 5 FAGG:** Die §§ 18a bis 18d „sind in dieser Fassung auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (RIS Justiz, Rechtssätze zu § 18b: 0 Treffer); §§ 18a, 18c, 18d nicht abgefragt. Die Bestimmungen gelten erst seit 1. Oktober 2026. Die Entscheidungstexte wurden nicht durchsucht.

## Spannungen

**Wortlaut.**
* § 18a Abs 3 erlaubt beim Ferngespräch, vorab nur fünf Angaben zu geben; § 18a Abs 6 letzter Satz verlangt, dass vor Abschluss alle Angaben des Abs 1 zur Verfügung stehen. Das Modell rechnet Abs 3.
* § 18b Abs 5 Z 2 nennt „Reise- und Gepäckversicherungen oder ähnliche kurzfristige Versicherungen mit einer Laufzeit von weniger als einem Monat“; ob die Laufzeit auch für die Reise- und Gepäckversicherung gilt, ist offen.

## Annahmen

* Die zwölf Monate und 14 Tage werden wie in `FAGG.Ruecktrittsfrist` in beiden Zählreihenfolgen gerechnet; freie Tage rücken nach der zivilrechtlichen Regel (Art 5 EuFrÜb). Das ‚Erhalten‘ der Unterlagen meint Vertragsbedingungen und alle Informationen nach § 18a.
* `belehrtBisFristende`: Wurde über das Rücktrittsrecht nach § 18a Abs 1 Z 16 belehrt, bevor die zwölf Monate und 14 Tage um waren? Eine spätere Belehrung verlängert nichts, was schon zu Ende ist, sie wird aber hier nicht gerechnet.
* ‚Zwischen einem und sieben Tagen‘ (§ 18a Abs 4): an den beiden Grenztagen offen.
* Verträge vor dem 1. Oktober 2026 werden nicht gerechnet.

## Nicht modelliert

Beweislast (§ 18a Abs 7, § 18d Abs 3) als Verfahrensregel, die Informationen nach Unionsrecht, die ein anderes Gesetz verlangt, und Grundvereinbarungen und Vorgangsreihen (§ 1a Abs 2 und 3). § 18a Abs 6 letzter Satz wiederholt die Pflicht aus Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18a bis 18d FAGG: Finanzdienstleistungen im Fernabsatz: Informationen, Rücktritt 14 oder 30 Tage, Rückabwicklung | `fagg_finanz_frist`, `fagg_finanz_ohne_belehrung_ohne_ende`, `fagg_finanz_vor_stichtag`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Finanzdienstleistungen

open Grundlagen (Datum)
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (tagNr)

/-- § 20 Abs 5: Gelten die §§ 18a bis 18d für den Vertrag? @key 20008847/p20/abs5 -/
def gilt (vertrag : Datum) : Bool := !vertrag.lt ⟨2026, 10, 1⟩

/-! ## § 18a: Informationen -/

/-- Die Angaben des § 18a Abs 1. -/
inductive Angabe where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z12 | z13 | z14 | z15 | z16 | z17 | z18 | z19 | z20 | z21 | z22 | z23
  deriving DecidableEq, Repr

/-- Die Ziffern, deren Bedingung im Fall zu prüfen ist (Register, Zulassung, Verzug, Personalisierung, Risiko, Befristung, Zusatzkosten, Nachhaltigkeit, Rücktrittsrecht, Dauerleistung, Klauseln, Beschwerdeverfahren, Garantiefonds). -/
def bedingt : Angabe → Bool
  | .z4 | .z5 | .z8 | .z9 | .z10 | .z12 | .z14 | .z15 | .z17 | .z19 | .z20 | .z22 | .z23 => true
  | _ => false

/-- § 18a Abs 1: Ist die Angabe rechtzeitig vor der Bindung zu erteilen? Bei bedingten Ziffern entscheidet `zutrifft`; unbekannt: offen.
    * @key 20008847/p18a/abs1/satz1
    * @key 20008847/p18a/abs1/z1
    * @key 20008847/p18a/abs1/z2
    * @key 20008847/p18a/abs1/z3
    * @key 20008847/p18a/abs1/z4
    * @key 20008847/p18a/abs1/z5
    * @key 20008847/p18a/abs1/z6
    * @key 20008847/p18a/abs1/z7
    * @key 20008847/p18a/abs1/z8
    * @key 20008847/p18a/abs1/z9
    * @key 20008847/p18a/abs1/z10
    * @key 20008847/p18a/abs1/z11
    * @key 20008847/p18a/abs1/z12
    * @key 20008847/p18a/abs1/z13
    * @key 20008847/p18a/abs1/z14
    * @key 20008847/p18a/abs1/z15
    * @key 20008847/p18a/abs1/z16
    * @key 20008847/p18a/abs1/z17
    * @key 20008847/p18a/abs1/z18
    * @key 20008847/p18a/abs1/z19
    * @key 20008847/p18a/abs1/z20
    * @key 20008847/p18a/abs1/z21
    * @key 20008847/p18a/abs1/z22
    * @key 20008847/p18a/abs1/z23 -/
def geschuldet (a : Angabe) (zutrifft : Option Bool) : Wertung :=
  if bedingt a then
    match zutrifft with
    | some b => Wertung.ofBool b
    | none => .offen
  else .ja

/-- Beim Ferngespräch mit ausdrücklicher Zustimmung nur diese Angaben vor der Bindung. -/
def kurzfassung : Angabe → Bool
  | .z1 | .z6 | .z7 | .z11 | .z16 => true
  | _ => false

/-- § 18a Abs 3: Muss die Angabe vor der Bindung vorliegen? Sonst ist sie (mit dem Hinweis auf Art und Verfügbarkeit) nach Abschluss unverzüglich auf dauerhaftem Datenträger nachzureichen.
    * @key 20008847/p18a/abs3/satz1
    * @key 20008847/p18a/abs3/satz2 -/
def vorBindungNoetig (ferngespraech ausdrueklicheZustimmung : Bool) (a : Angabe) : Bool :=
  if ferngespraech && ausdrueklicheZustimmung then kurzfassung a else true

/-- § 18a Abs 2: Beim Ferngespräch zu Beginn jedes Anrufs Identität (und bei Anruf des Unternehmers Zweck) offenlegen; bei Aufzeichnung darüber informieren.
    * @key 20008847/p18a/abs2/satz1
    * @key 20008847/p18a/abs2/satz2 -/
def anrufPflichtenErfuellt (identitaetUndZweckOffengelegt aufzeichnungMoeglich ueberAufzeichnungInformiert : Bool) : Bool :=
  identitaetUndZweckOffengelegt && (!aufzeichnungMoeglich || ueberAufzeichnungInformiert)

/-- § 18a Abs 4 Satz 1: Braucht es die Erinnerung an das Rücktrittsrecht? Wenn die Informationen weniger als einen Tag (24 Stunden) vor der Bindung da waren.
    @key 20008847/p18a/abs4/satz1 -/
def erinnerungNoetig (stundenVorBindung : Nat) : Bool := decide (stundenVorBindung < 24)

/-- § 18a Abs 4 Satz 2: Kam die Erinnerung auf dauerhaftem Datenträger rechtzeitig, gezählt in Tagen nach dem Abschluss? An den Grenztagen 1 und 7 offen.
    @key 20008847/p18a/abs4/satz2 -/
def erinnerungRechtzeitig (aufDatentraeger : Bool) (tageNachAbschluss : Nat) : Wertung :=
  if !aufDatentraeger || tageNachAbschluss < 1 || 7 < tageNachAbschluss then .nein
  else if tageNachAbschluss = 1 ∨ tageNachAbschluss = 7 then .offen
  else .ja

/-- § 18a Abs 5: dauerhafter Datenträger, leicht lesbar; bei Behinderung auf Verlangen ein barrierefreies Format.
    * @key 20008847/p18a/abs5/satz1
    * @key 20008847/p18a/abs5/satz2 -/
def formErfuellt (aufDatentraeger leichtLesbar behinderung verlangt barrierefrei : Bool) : Bool :=
  aufDatentraeger && leichtLesbar && (!(behinderung && verlangt) || barrierefrei)

/-- § 18a Abs 6: Darf eine Angabe elektronisch geschichtet werden? Z 1, 6, 7, 11, 16 nie; die anderen nur, wenn alles auch in einem Dokument einsehbar, speicherbar und druckbar ist.
    * @key 20008847/p18a/abs6/satz1
    * @key 20008847/p18a/abs6/satz2 -/
def schichtungZulaessig (a : Angabe) (einDokumentVerfuegbar : Bool) : Bool := !kurzfassung a && einDokumentVerfuegbar

/-! ## § 18a Abs 8, § 18b Abs 7, § 18d Abs 4: Vorrang besonderer Rechtsvorschriften -/

/-- § 18a Abs 8, § 18d Abs 4: Gelten die Absätze dieses Gesetzes? Nicht, wenn eine Vorschrift für diese Finanzdienstleistung auf Unionsgrundlage eigene Regeln hat, außer sie bestimmt anderes (dann offen).
    * @key 20008847/p18a/abs8/satz1
    * @key 20008847/p18d/abs4 -/
def faggRegelnGelten (besondereVorschrift bestimmtAnderes : Bool) : Wertung :=
  if !besondereVorschrift then .ja else if bestimmtAnderes then .offen else .nein

/-- § 18a Abs 8 Satz 2: Bleibt die Angabe zum Rücktrittsrecht (Z 16) trotz besonderer Vorschrift geschuldet? Wenn diese keine vorsieht.
    @key 20008847/p18a/abs8/satz2 -/
def ruecktrittsInfoTrotzSonderrecht (besondereVorschrift siehtRuecktrittsinfoVor : Bool) : Option Bool :=
  if besondereVorschrift && !siehtRuecktrittsinfoVor then some true else none

/-- § 18b Abs 7: Gelten die Rücktrittsregeln des § 18b Abs 1 bis 6? Nicht bei eigenem Rücktrittsrecht, Bedenkzeit oder Alternative in einer besonderen Vorschrift (außer sie bestimmt anderes) und nie, wenn § 25 VKrG 2026 oder § 12 HIKrG anwendbar ist.
    * @key 20008847/p18b/abs7/satz1
    * @key 20008847/p18b/abs7/satz2 -/
def ruecktrittNachFagg (besondereVorschriftMitRuecktrittOderBedenkzeit bestimmtAnderes vkrgOderHikrg : Bool) : Wertung :=
  if vkrgOderHikrg then .nein else faggRegelnGelten besondereVorschriftMitRuecktrittOderBedenkzeit bestimmtAnderes

/-! ## § 18b: Rücktritt -/

/-- § 18b Abs 1: 14 Tage; bei der Altersversorgung von Einzelpersonen 30 Tage.
    * @key 20008847/p18b/abs1/satz1
    * @key 20008847/p18b/abs1/satz2 -/
def fristTage (altersversorgung : Bool) : Nat := if altersversorgung then 30 else 14

/-- Wie weit die Frist läuft. -/
inductive Fristlauf where
  | bis (e : Ende)
  /-- Ohne Belehrung und ohne Unterlagen endet sie nicht von selbst. -/
  | ohneEnde
  /-- Vertrag vor dem 1. Oktober 2026: hier nicht gerechnet. -/
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- Das absolute Ende: zwölf Monate und 14 Tage nach Abschluss (beide Zählreihenfolgen). -/
def hoechstEnde (k : Fristkalender) (abschluss : Datum) : Ende :=
  let l := Ruecktrittsfrist.langesEnde abschluss
  Ende.aus (Regel.zivilrecht.ende k (min l.1 l.2)).frueh (Regel.zivilrecht.ende k (max l.1 l.2)).spaet

/-- § 18b Abs 2: Fristende. `erhalten` ist der Tag, an dem Vertragsbedingungen und Informationen nach § 18a da waren (`none`: nie). Beginn ist der Abschluss, oder der spätere Erhalt.
    Wer nie alles erhalten hat, für den endet die Frist nach zwölf Monaten und 14 Tagen, außer er wurde über das Rücktrittsrecht nicht belehrt. Kommt alles erst nach diesem Ende (und war belehrt), bleibt es beim Höchstende.
    * @key 20008847/p18b/abs2/satz1
    * @key 20008847/p18b/abs2/z1
    * @key 20008847/p18b/abs2/z2
    * @key 20008847/p18b/abs2/s1/satz1
    * @key 20008847/p18b/abs2/s1/satz2 -/
def fristlauf (k : Fristkalender) (abschluss : Datum) (altersversorgung : Bool) (erhalten : Option Datum) (belehrtBisFristende : Bool) : Fristlauf :=
  if !gilt abschluss then .nichtGerechnet
  else
    let h := hoechstEnde k abschluss
    match erhalten with
    | none => if belehrtBisFristende then .bis h else .ohneEnde
    | some d =>
      let beginn := max abschluss.toTag d.toTag
      let e := Regel.zivilrecht.ende k (beginn + fristTage altersversorgung)
      if belehrtBisFristende && decide (h.spaet < d.toTag) then .bis h
      else if belehrtBisFristende && decide (h.frueh < d.toTag) then .bis (Ende.aus h.frueh e.spaet)
      else .bis e

/-- § 18b Abs 3: Ist eine am Tag `absendung` abgesandte Mitteilung rechtzeitig (`none`: nicht gerechnet)?
    @key 20008847/p18b/abs3 -/
def rechtzeitig (f : Fristlauf) (absendung : Datum) : Option Wertung :=
  match f with
  | .bis e => some (e.rechtzeitig absendung.toTag)
  | .ohneEnde => some .ja
  | .nichtGerechnet => none

/-- § 18b Abs 4: Darf in der Frist mit der Erfüllung begonnen werden? Ohne Verlangen nicht; mit ihm sagt Abs 4 nichts (`none`).
    @key 20008847/p18b/abs4 -/
def beginnInFristErlaubt (verlangtVomVerbraucher : Bool) : Option Bool := if verlangtVomVerbraucher then none else some false

/-- Die Gründe, die das Rücktrittsrecht ausschließen (§ 18b Abs 5). -/
inductive Ausschluss where
  /-- Z 1: Preis schwankt am Finanzmarkt, ohne Einfluss des Unternehmers, mögliche Schwankung in der Frist. Die Liste lit a bis h (Devisen bis Optionen) ist beispielhaft. -/
  | preisschwankung (schwankt ohneEinfluss inFristMoeglich : Bool)
  /-- Z 2: Reise- oder Gepäckversicherung. -/
  | reiseOderGepaeck (unterEinemMonat : Bool)
  /-- Z 2: ähnliche kurzfristige Versicherung. -/
  | aehnlicheKurzfristige (unterEinemMonat : Bool)
  /-- Z 3: auf ausdrückliches Verlangen beiderseits voll erfüllt, bevor zurückgetreten wird. -/
  | beiderseitsErfuellt (aufVerlangen vollErfuelltVorRuecktritt : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- § 18b Abs 5: Besteht wegen dieses Grundes kein Rücktrittsrecht?
    * @key 20008847/p18b/abs5/satz1
    * @key 20008847/p18b/abs5/z1/satz1
    * @key 20008847/p18b/abs5/z1/lita
    * @key 20008847/p18b/abs5/z1/litb
    * @key 20008847/p18b/abs5/z1/litc
    * @key 20008847/p18b/abs5/z1/litd
    * @key 20008847/p18b/abs5/z1/lite
    * @key 20008847/p18b/abs5/z1/litf
    * @key 20008847/p18b/abs5/z1/litg
    * @key 20008847/p18b/abs5/z1/lith
    * @key 20008847/p18b/abs5/z2
    * @key 20008847/p18b/abs5/z3 -/
def ausgeschlossen : Ausschluss → Wertung
  | .preisschwankung a b c => Wertung.ofBool (a && b && c)
  | .reiseOderGepaeck kurz => if kurz then .ja else .offen
  | .aehnlicheKurzfristige kurz => Wertung.ofBool kurz
  | .beiderseitsErfuellt v e => Wertung.ofBool (v && e)
  | .keiner => .nein

/-- § 18b Abs 6: Der Rücktritt gilt kostenfrei auch für eine Nebenleistung des Unternehmers oder eines Dritten mit Vereinbarung.
    @key 20008847/p18b/abs6 -/
def nebenleistungEndet (zurueckgetreten vomUnternehmer vomDrittenMitVereinbarung : Bool) : Option Bool :=
  if zurueckgetreten && (vomUnternehmer || vomDrittenMitVereinbarung) then some true else none

/-! ## § 18c: Zahlungen nach dem Rücktritt -/

/-- § 18c Abs 1 Satz 1 und 3: Darf der Unternehmer ein Entgelt für die schon erbrachte Dienstleistung verlangen? Nur bei erfüllter Information nach § 18a Abs 1 Z 16 und Erfüllungsverlangen vor Fristende.
    * @key 20008847/p18c/abs1/satz1
    * @key 20008847/p18c/abs1/satz3 -/
def entgeltVerlangbar (informiertZ16 erfuellungVerlangt : Bool) : Bool := informiertZ16 && erfuellungVerlangt

/-- § 18c Abs 1 Satz 2: Höchstbetrag: Anteil der erbrachten Dienstleistungen am Gesamtumfang (`none` bei unmöglichem Anteil).
    @key 20008847/p18c/abs1/satz2 -/
def entgeltHoechstensCent (gesamtentgeltCent erbracht gesamtumfang : Nat) : Option Rat :=
  if gesamtumfang = 0 ∨ gesamtumfang < erbracht then none
  else some (((gesamtentgeltCent * erbracht : Nat) : Rat) / (gesamtumfang : Rat))

/-- § 18c Abs 2: letzter Tag für die Rückzahlung: 30 Tage nach Erhalt der Erklärung (Unternehmer) bzw. 30 Tage ab Rücktritt (Verbraucher). Freie Tage nicht verschoben.
    * @key 20008847/p18c/abs2/satz1
    * @key 20008847/p18c/abs2/z1
    * @key 20008847/p18c/abs2/z2 -/
def rueckzahlungBis (tag : Nat) : Nat := tag + 30

/-- § 18c Abs 2 Z 1: Was der Unternehmer zurückzahlt: das Erhaltene minus das Entgelt nach Abs 1 (`none`: Entgelt höher als das Erhaltene).
    @key 20008847/p18c/abs2/z1 -/
def erstattungUnternehmerCent (erhaltenCent entgeltCent : Nat) : Option Nat :=
  if entgeltCent ≤ erhaltenCent then some (erhaltenCent - entgeltCent) else none

/-! ## § 18d: Erläuterungen -/

/-- § 18d Abs 1: vor Abschluss, kostenlos, mit den vorvertraglichen Informationen, den Hauptmerkmalen und den besonderen Folgen.
    * @key 20008847/p18d/abs1/satz1
    * @key 20008847/p18d/abs1/satz2
    * @key 20008847/p18d/abs1/satz3
    * @key 20008847/p18d/abs1/z1
    * @key 20008847/p18d/abs1/z2
    * @key 20008847/p18d/abs1/z3 -/
def erlaeuterungenErfuellt (vorAbschluss kostenlos informationen hauptmerkmale folgen : Bool) : Bool :=
  vorAbschluss && kostenlos && informationen && hauptmerkmale && folgen

/-- § 18d Abs 2: Recht auf menschliches Eingreifen bei Online-Tools: vor dem Vertrag immer, danach in begründeten Fällen.
    @key 20008847/p18d/abs2 -/
def menschlichesEingreifen (onlineTools vorVertrag begruendet : Bool) : Bool := onlineTools && (vorVertrag || begruendet)

/-! @nicht-modelliert 20008847/p18a/abs6/satz3: Wiederholt die Pflicht, alle Angaben des Abs 1 vor Abschluss bereitzustellen.
    @nicht-modelliert 20008847/p18a/abs7: Beweislastregel des Verfahrens.
    @nicht-modelliert 20008847/p18d/abs3: Beweislastregel des Verfahrens. -/

/-- Belehrt und ohne Unterlagen: Höchstende; ohne Belehrung und ohne Unterlagen: kein Ende. Mit Unterlagen 14 bzw. 30 Tage ab dem späteren Tag. Vertrag 1. Februar 2027 (Montag); der 17. Mai 2027 ist Pfingstmontag. -/
theorem fagg_finanz_frist :
    fristlauf argKalender ⟨2027, 2, 1⟩ false (some ⟨2027, 2, 1⟩) true = .bis (.am (tagNr 2027 2 15)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ true (some ⟨2027, 2, 1⟩) true = .bis (.am (tagNr 2027 3 3)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ false (some ⟨2027, 5, 3⟩) true = .bis (.am (tagNr 2027 5 18)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ false (some ⟨2027, 1, 20⟩) true = .bis (.am (tagNr 2027 2 15)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ false none true = .bis (.am (tagNr 2028 2 15)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ false (some ⟨2028, 3, 1⟩) true = .bis (.am (tagNr 2028 2 15)) ∧
    fristlauf argKalender ⟨2027, 2, 1⟩ false (some ⟨2028, 3, 1⟩) false = .bis (.am (tagNr 2028 3 15)) := by
  decide +kernel

/-- Ohne Belehrung und ohne Unterlagen endet die Frist nie; Erklärungen sind auch Jahre später rechtzeitig. -/
theorem fagg_finanz_ohne_belehrung_ohne_ende :
    fristlauf argKalender ⟨2027, 2, 1⟩ false none false = .ohneEnde ∧ rechtzeitig .ohneEnde ⟨2035, 1, 1⟩ = some .ja := by
  decide +kernel

/-- Vor dem 1. Oktober 2026 wird nicht gerechnet. -/
theorem fagg_finanz_vor_stichtag :
    fristlauf argKalender ⟨2026, 9, 30⟩ false none true = .nichtGerechnet ∧ rechtzeitig .nichtGerechnet ⟨2026, 10, 1⟩ = none ∧
    fristlauf argKalender ⟨2026, 10, 1⟩ false (some ⟨2026, 10, 1⟩) true = .bis (.am (tagNr 2026 10 15)) ∧
    gilt ⟨2026, 9, 30⟩ = false ∧ gilt ⟨2026, 10, 1⟩ = true := by
  decide +kernel

/-- § 18b Abs 3 am Grenztag. -/
theorem fagg_finanz_absendung :
    rechtzeitig (.bis (.am (tagNr 2027 2 15))) ⟨2027, 2, 15⟩ = some .ja ∧ rechtzeitig (.bis (.am (tagNr 2027 2 15))) ⟨2027, 2, 16⟩ = some .nein ∧
    beginnInFristErlaubt false = some false ∧ beginnInFristErlaubt true = none := by
  decide +kernel

/-- Informationen beim Anruf, Erinnerung und Form: je beide Seiten. -/
theorem fagg_finanz_informationen :
    geschuldet .z1 none = .ja ∧ geschuldet .z16 (some false) = .ja ∧ geschuldet .z4 none = .offen ∧ geschuldet .z4 (some false) = .nein ∧ geschuldet .z23 (some true) = .ja ∧
    geschuldet .z19 (some false) = .nein ∧ geschuldet .z15 (some false) = .nein ∧ geschuldet .z21 (some false) = .ja ∧
    vorBindungNoetig true true .z16 = true ∧ vorBindungNoetig true true .z2 = false ∧ vorBindungNoetig true false .z2 = true ∧ vorBindungNoetig false true .z2 = true ∧
    vorBindungNoetig true true .z1 = true ∧ vorBindungNoetig true true .z6 = true ∧ vorBindungNoetig true true .z7 = true ∧ vorBindungNoetig true true .z11 = true ∧
    anrufPflichtenErfuellt true false false = true ∧ anrufPflichtenErfuellt true true false = false ∧ anrufPflichtenErfuellt true true true = true ∧ anrufPflichtenErfuellt false false true = false ∧
    erinnerungNoetig 23 = true ∧ erinnerungNoetig 24 = false ∧
    erinnerungRechtzeitig true 0 = .nein ∧ erinnerungRechtzeitig true 1 = .offen ∧ erinnerungRechtzeitig true 2 = .ja ∧ erinnerungRechtzeitig true 6 = .ja ∧ erinnerungRechtzeitig true 7 = .offen ∧ erinnerungRechtzeitig true 8 = .nein ∧ erinnerungRechtzeitig false 3 = .nein ∧
    formErfuellt true true false false false = true ∧ formErfuellt true true true true false = false ∧ formErfuellt true true true true true = true ∧ formErfuellt true true true false false = true ∧ formErfuellt false true false false false = false ∧ formErfuellt true false false false false = false ∧
    schichtungZulaessig .z2 true = true ∧ schichtungZulaessig .z2 false = false ∧ schichtungZulaessig .z7 true = false := by
  decide

/-- Vorrang, Ausschlüsse, Entgelt und Erläuterungen: je beide Seiten. -/
theorem fagg_finanz_beispiele :
    faggRegelnGelten false false = .ja ∧ faggRegelnGelten true false = .nein ∧ faggRegelnGelten true true = .offen ∧
    ruecktrittsInfoTrotzSonderrecht true false = some true ∧ ruecktrittsInfoTrotzSonderrecht true true = none ∧ ruecktrittsInfoTrotzSonderrecht false false = none ∧
    ruecktrittNachFagg false false true = .nein ∧ ruecktrittNachFagg false false false = .ja ∧ ruecktrittNachFagg true false false = .nein ∧ ruecktrittNachFagg true true false = .offen ∧
    fristTage false = 14 ∧ fristTage true = 30 ∧
    ausgeschlossen (.preisschwankung true true true) = .ja ∧ ausgeschlossen (.preisschwankung false true true) = .nein ∧ ausgeschlossen (.preisschwankung true false true) = .nein ∧ ausgeschlossen (.preisschwankung true true false) = .nein ∧
    ausgeschlossen (.reiseOderGepaeck true) = .ja ∧ ausgeschlossen (.reiseOderGepaeck false) = .offen ∧ ausgeschlossen (.aehnlicheKurzfristige true) = .ja ∧ ausgeschlossen (.aehnlicheKurzfristige false) = .nein ∧
    ausgeschlossen (.beiderseitsErfuellt true true) = .ja ∧ ausgeschlossen (.beiderseitsErfuellt false true) = .nein ∧ ausgeschlossen (.beiderseitsErfuellt true false) = .nein ∧ ausgeschlossen .keiner = .nein ∧
    nebenleistungEndet true true false = some true ∧ nebenleistungEndet true false true = some true ∧ nebenleistungEndet false true true = none ∧ nebenleistungEndet true false false = none ∧
    entgeltVerlangbar true true = true ∧ entgeltVerlangbar false true = false ∧ entgeltVerlangbar true false = false ∧
    entgeltHoechstensCent 12000 1 12 = some 1000 ∧ entgeltHoechstensCent 12000 13 12 = none ∧ entgeltHoechstensCent 12000 0 0 = none ∧
    rueckzahlungBis 100 = 130 ∧ erstattungUnternehmerCent 5000 1000 = some 4000 ∧ erstattungUnternehmerCent 1000 5000 = none ∧ erstattungUnternehmerCent 1000 1000 = some 0 ∧
    erlaeuterungenErfuellt true true true true true = true ∧ erlaeuterungenErfuellt false true true true true = false ∧ erlaeuterungenErfuellt true false true true true = false ∧
    erlaeuterungenErfuellt true true false true true = false ∧ erlaeuterungenErfuellt true true true false true = false ∧ erlaeuterungenErfuellt true true true true false = false ∧
    menschlichesEingreifen true true false = true ∧ menschlichesEingreifen true false true = true ∧ menschlichesEingreifen true false false = false ∧ menschlichesEingreifen false true true = false := by
  decide +kernel

/-- Höchstende, wenn beide Zählreihenfolgen auseinanderfallen (Abschluss 15. Februar 2027: 29. Februar oder 1. März 2028), samt Erhalt an beiden Tagen; voller und anteiliger Höchstbetrag. -/
theorem fagg_finanz_grenztage :
    fristlauf argKalender ⟨2027, 2, 15⟩ false none true = .bis (Ende.aus (tagNr 2028 2 29) (tagNr 2028 3 1)) ∧
    fristlauf argKalender ⟨2027, 2, 15⟩ false (some ⟨2028, 2, 29⟩) true = .bis (.am (tagNr 2028 3 14)) ∧
    fristlauf argKalender ⟨2027, 2, 15⟩ false (some ⟨2028, 3, 1⟩) true = .bis (Ende.aus (tagNr 2028 2 29) (tagNr 2028 3 15)) ∧
    entgeltHoechstensCent 120000 3 12 = some 30000 ∧ entgeltHoechstensCent 120000 12 12 = some 120000 ∧ entgeltHoechstensCent 120000 13 12 = none := by
  decide +kernel

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): keine Überlebenden nach `fagg_finanz_grenztage`. -/

end AustrianLawLean.FAGG.Finanzdienstleistungen
