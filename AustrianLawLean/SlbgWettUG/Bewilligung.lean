import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburg: Wettunternehmergesetz, Befähigung, Befristung, Betriebsleiter, Erlöschen und Entziehung (§§ 10 bis 14 und 32b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001086, geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 32b LSB40027234 (ab 1. Mai 2023), § 10 LSB40023839 (ab 1. Mai 2020), § 11 LSB40022695 (ab 2. August 2019), § 12 LSB40019371 (ab 1. Juni
2017), § 13 LSB40019372 (ab 1. Juni 2017), § 14 LSB40019373 (ab 1. Juni 2017).

Zitate (wörtlich, gekürzt mit …):
* **§ 10 Abs 1 Z 4** (LSB40023839): „Zeugnisse über die erfolgreich abgelegte Unternehmerprüfung gemäß § 23 GewO 1994 und eine
  mindestens einjährige Berufspraxis oder eine Qualifikation, die gemäß § 8 der Unternehmerprüfungsordnung zum Entfall der
  Unternehmerprüfung führt oder“
* **§ 10 Abs 2** (LSB40023839): „Die Berufspraxis muss in einem Wettunternehmen oder im Rahmen der Ausübung einer vergleichbaren
  Tätigkeit zurückgelegt worden sein.“
* **§ 11 Abs 1** (LSB40022695): „Die erforderliche Bewilligung gemäß § 4 ist erstmalig auf 2 Jahre zu befristen. Auf Antrag ist
  die Bewilligung um jeweils 5 Jahre zu verlängern.“
* **§ 11 Abs 2 Z 2** (LSB40022695): „die bzw der zum Zeitpunkt der Vorlage nicht älter als sechs Monate sein darf;“
* **§ 11 Abs 3** (LSB40022695): „Personen, die Staatsangehörige eines anderen Staates sind und die sich noch nicht mindestens seit
  fünf Jahren ununterbrochen und rechtmäßig in Österreich aufhalten, haben dem Antrag einen von der dort zuständigen Behörde
  ausgestellten entsprechenden, einer Strafregisterbescheinigung vergleichbaren Nachweis anzuschließen.“
* **§ 12 Abs 1** (LSB40019371): „Der Wettunternehmer hat der Landesregierung das Ausscheiden des Betriebsleiters oder den
  nachträglichen Wegfall einer der Voraussetzungen der §§ 5 Abs 2 Z 2 oder 6 Abs 2 Z 2 in der Person des Betriebsleiters binnen
  einer Woche mitzuteilen.“
* **§ 12 Abs 2** (LSB40019371): „ohne Betriebsleiter für höchstens weitere sechs Monate, gerechnet ab dem Zeitpunkt des Eintritts
  eines solchen Umstands, weiter ausgeübt werden“
* **§ 12 Abs 3** (LSB40019371): „Die Landesregierung hat diese Frist zu verkürzen, wenn eine ordnungsgemäße Ausübung der Tätigkeit
  ohne Betriebsleiter nicht gewährleistet ist oder in den vorangegangenen zwei Jahren vor dem Eintritt eines Umstandes gemäß Abs 1
  die Tätigkeit insgesamt länger als sechs Monate ohne Betriebsleiter ausgeübt wurde.“
* **§ 13 Abs 1** (LSB40019372): „Die Bewilligung erlischt:“
* **§ 13 Abs 2** (LSB40019372): „Ein Verzicht gemäß Abs 1 Z 2 ist schriftlich gegenüber der Landesregierung zu erklären und kann
  nicht widerrufen werden.“
* **§ 14 Abs 1 Z 2** (LSB40019373): „wenn sich nachträglich herausstellt, dass eine Bewilligungsvoraussetzung schon zum Zeitpunkt
  der Erteilung der Bewilligung nicht gegeben war und der Mangel zum Zeitpunkt der Entscheidung durch die Landesregierung noch
  andauert.“

* **§ 32b** (LSB40027234): „die über keine inländische Abgabestelle verfügen und die keinen inländischen Zustellbevollmächtigten
  haben“
* **§ 32b Z 1** (LSB40027234): „Ein übersandtes Dokument gilt zwei Wochen nach Übergabe an den Zustelldienst als zugestellt“
* **§ 32b Z 2** (LSB40027234): „wenn der Behörde eine Zustelladresse nicht bekannt ist. Die Zustellung gilt als bewirkt, wenn seit
  der Kundmachung an der Amtstafel der Behörde zwei Wochen verstrichen sind.“

## Lesarten

* **§ 10 Abs 1 Z 4, Berufspraxis bei einer befreienden Qualifikation.** Der Satz „eine mindestens einjährige Berufspraxis oder
  eine Qualifikation, die … zum Entfall der Unternehmerprüfung führt“ sagt nicht eindeutig, ob die Qualifikation die Praxis
  mit ersetzt oder nur die Prüfung. Ohne ein Jahr Praxis bleibt die Antwort darum `offen`.
* **§ 11 Abs 1, Ende der Befristung.** Die Dauer der Befristung gibt das Gesetz vor, den letzten Tag setzt der Bescheid. Das
  Modell rechnet den zweiten bzw. fünften Jahrestag des Beginns; an diesem Tag bleibt es `offen`, ob die Bewilligung noch gilt.
* **§ 11 Abs 2 Z 2, sechs Monate.** „nicht älter als sechs Monate“: Am Tag, der sechs Monate nach der Ausstellung liegt, ist der
  Nachweis noch aktuell, am Tag danach nicht mehr (bei fehlendem Tag im Zielmonat gilt dessen letzter Tag).
* **§ 12 Abs 1, Ende der Woche.** Die Mitteilung an die Landesregierung ist am siebten Tag nach dem Ereignis rechtzeitig. Fällt
  er auf einen Samstag, Sonntag oder Feiertag, lässt das Modell offen, ob § 33 Abs 2 AVG das Ende verschiebt.
* **§ 12 Abs 2, Ende der sechs Monate.** Bis einschließlich des Tages, der sechs Monate nach dem Ereignis liegt, darf die
  Tätigkeit weiter ausgeübt werden. Ist er ein Samstag, Sonntag oder Feiertag, bleibt die Zeit bis zum nächsten Werktag `offen`:
  Ob § 33 Abs 2 AVG auf diese Frist des Gesetzes (keine Verfahrenshandlung) anzuwenden ist, wurde nicht geklärt.
* **§ 32b Z 2, „zwei Wochen verstrichen“.** Am vierzehnten Tag nach der Kundmachung bleibt es `offen`, ab dem fünfzehnten gilt
  die Zustellung als bewirkt.
* **§ 32b Z 1, „zwei Wochen nach Übergabe“.** Hier gilt das Dokument schon am vierzehnten Tag nach der Übergabe als zugestellt:
  Z 1 nennt den Ablauf der Frist, Z 2 verlangt, dass sie „verstrichen“ ist.
* **§ 12 Abs 3, verkürzte Frist.** Die Behörde hat die Frist zu verkürzen; um wie viel, sagt der Text nicht. Liegt ein
  Verkürzungsgrund vor, ist die Antwort innerhalb der sechs Monate `offen`, sofern nicht der verkürzte Bescheid eingegeben ist.

## Geltungsbeginn

§§ 12 bis 14 gelten seit 1. Juni 2017, § 11 in dieser Fassung seit 2. August 2019, § 10 Abs 1 und 2 seit 1. Juni 2017
(die Änderung durch LGBl Nr 41/2020 betraf § 10 Abs 3). Die Funktionen mit einem `stichtag` geben vor dem 1. Juni 2017
`offen` aus (`fassungBeginn`); § 11 Abs 1, Abs 2 Z 2 und Abs 3 lauten in der Fassung davor
(LSB40019370, 1. Juni 2017 bis 1. August 2019) gleich.
Frühjahr 2020: Die Wochen- und Monatsfristen des § 12 sind materiellrechtliche Fristen, keine Fristen eines Verfahrens; die
Unterbrechung nach dem COVID-19-VwBG wird nicht angewandt.

## Befunde

* **Ohne Betriebsleiter höchstens sechs Monate** (§ 12 Abs 2); eine Genehmigung eines neuen Betriebsleiters erlaubt wieder die
  Ausübung.
* **Ein schriftlich erklärter Verzicht bringt die Bewilligung zum Erlöschen** (§ 13 Abs 1 Z 2); er kann nach § 13 Abs 2 nicht
  widerrufen werden.

## Rechtsprechung

Zu diesen Bestimmungen ist keine Entscheidung gefunden (RIS, VwGH und LVwG, Norm ‚WettunternehmerG Slbg‘, Abfragen vom
30. Dezember 2026). LVwG Salzburg 10. Jänner 2019, 405-10/531/1/13-2019, erwähnt die Bewilligung nach § 11 nur im Sachverhalt.

## Nicht modelliert

* § 10 Abs 3 (Anerkennung fremder Berufsqualifikationen nach dem BQ-AnerG).
* § 11 Abs 2 bis Abs 6, soweit nicht oben: Unterlagen, Bescheidinhalt, Auflagen, Mitteilungen.
* § 12 Abs 5 (Genehmigung des neuen Betriebsleiters: § 11 Abs 2, 3 und 6 sinngemäß).
* § 32b: ob die Behörde diese Art der Zustellung wählt (Ermessen) und wer Rechtserwerber oder Beteiligte ist (Eingabe).
* § 38: Übergangsrecht zum Inkrafttreten 2017 (Bewilligungen nach dem Buchmacher- und Totalisateurgesetz, Wettterminals,
  Wettvermittler, Anträge und anhängige Verfahren).
* @nicht-modelliert 20001086/p10/abs3: Anerkennung fremder Qualifikationen nach dem BQ-AnerG.
* @nicht-modelliert 20001086/p11/abs2/satz1-3: Inhalt des Antrags.
* @nicht-modelliert 20001086/p11/abs2/z1: Identitäts- und Staatsbürgerschaftsnachweis (Unterlage).
* @nicht-modelliert 20001086/p11/abs2/z2a: eidesstattliche Erklärung (Unterlage).
* @nicht-modelliert 20001086/p11/abs2/z3: Firmenbuchauszug (Unterlage).
* @nicht-modelliert 20001086/p11/abs2/z4: Unterlagen zu Wettterminals.
* @nicht-modelliert 20001086/p11/abs3/satz2: Ersatznachweise, wenn der Staat keine ausstellt.
* @nicht-modelliert 20001086/p11/abs4: Form und Inhalt des Bescheids.
* @nicht-modelliert 20001086/p11/abs5: nachträgliche Auflagen (Ermessen der Behörde).
* @nicht-modelliert 20001086/p11/abs6: Übermittlung des Bescheids.
* @nicht-modelliert 20001086/p12/abs5: Verfahren zur Genehmigung des neuen Betriebsleiters.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 14, 32b S.WuG | `slbg_betriebsleiter_sechs_monate`, `slbg_verzicht_genuegt`

namespace AustrianLawLean.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-- Geltungsbeginn des Gesetzes (§ 37 Abs 1). -/
def fassungBeginn : Datum := ⟨2017, 6, 1⟩

/-! ## § 10: fachliche Befähigung des Buchmachers -/

/-- Die fünf Nachweisarten des § 10 Abs 1; bei Z 4 ist die befreiende Qualifikation eigens genannt. -/
inductive Befaehigung where
  | studiumWirtschaftOderHak
  | lehreHandel
  | mittlereOderHoehereSchuleHandel
  | unternehmerpruefung
  | entfallDerUnternehmerpruefung
  | sonstigesStudiumOderSchule
  deriving DecidableEq, Repr

/-- Verlangte Berufspraxis in Monaten (§ 10 Abs 1 Z 1 bis 5); `none` bei der befreienden Qualifikation der Z 4. -/
def praxisMonate : Befaehigung → Option Nat
  | .studiumWirtschaftOderHak => some 0
  | .lehreHandel => some 12
  | .mittlereOderHoehereSchuleHandel => some 12
  | .unternehmerpruefung => some 12
  | .entfallDerUnternehmerpruefung => none
  | .sonstigesStudiumOderSchule => some 24

/-- @key 20001086/p10/abs1
    @key 20001086/p10/abs2
    § 10 Abs 1 und 2: Genügt der Abschluss mit `monate` Berufspraxis? `vergleichbar`: in einem Wettunternehmen oder einer
    vergleichbaren Tätigkeit zurückgelegt. -/
def befaehigungNachweis (b : Befaehigung) (monate : Nat) (vergleichbar : Wertung) : Wertung :=
  match praxisMonate b with
  | some 0 => .ja
  | some n => Wertung.und (Wertung.ofBool (decide (n ≤ monate))) vergleichbar
  | none => Wertung.oder (Wertung.und (Wertung.ofBool (decide (12 ≤ monate))) vergleichbar) .offen

/-- Ein Wirtschaftsstudium oder eine Handelsakademie braucht keine Praxis; eine Lehre zwölf Monate, nicht elf; die sonstigen
    Abschlüsse 24, nicht 23 (§ 10 Abs 1). -/
theorem slbg_befaehigung_praxisgrenzen :
    befaehigungNachweis .studiumWirtschaftOderHak 0 .nein = .ja ∧
    befaehigungNachweis .lehreHandel 11 .ja = .nein ∧ befaehigungNachweis .lehreHandel 12 .ja = .ja ∧
    befaehigungNachweis .sonstigesStudiumOderSchule 23 .ja = .nein ∧
    befaehigungNachweis .sonstigesStudiumOderSchule 24 .ja = .ja ∧
    befaehigungNachweis .entfallDerUnternehmerpruefung 0 .ja = .offen := by
  decide

/-- Praxis außerhalb eines Wettunternehmens oder einer vergleichbaren Tätigkeit zählt nie (§ 10 Abs 2): Für eine Lehre genügt
    auch beliebig lange Praxis dann nicht. -/
theorem slbg_befaehigung_praxis_muss_vergleichbar (n : Nat) : befaehigungNachweis .lehreHandel n .nein = .nein := by
  simp only [befaehigungNachweis, praxisMonate]
  cases Wertung.ofBool (decide (12 ≤ n)) <;> rfl

example : befaehigungNachweis .lehreHandel 120 .nein = .nein := slbg_befaehigung_praxis_muss_vergleichbar 120

/-! ## § 11: Befristung und Unterlagen -/

/-- @key 20001086/p11/abs1
    § 11 Abs 1: Rechnerischer Jahrestag, an dem die Bewilligung endet: beim ersten Mal nach zwei Jahren, nach jeder
    Verlängerung um fünf Jahre später. -/
def befristungJahrestag (beginn : Datum) (verlaengerungen : Nat) : Datum :=
  Datum.plusJahre beginn (2 + 5 * verlaengerungen)

/-- § 11 Abs 1 und § 13 Abs 1 Z 1: Ist die Bewilligung durch Zeitablauf erloschen? Am Jahrestag `offen`. -/
def durchZeitablaufErloschen (beginn : Datum) (verlaengerungen : Nat) (stichtag : Datum) : Wertung :=
  if Datum.lt beginn fassungBeginn then .offen
  else if Datum.lt stichtag (befristungJahrestag beginn verlaengerungen) then .nein
  else if Datum.lt (befristungJahrestag beginn verlaengerungen) stichtag then .ja
  else .offen

/-- Die erste Bewilligung gilt zwei Jahre, jede Verlängerung fünf weitere (§ 11 Abs 1). -/
theorem slbg_befristung_grenzen :
    durchZeitablaufErloschen ⟨2024, 3, 1⟩ 0 ⟨2026, 2, 28⟩ = .nein ∧
    durchZeitablaufErloschen ⟨2024, 3, 1⟩ 0 ⟨2026, 3, 1⟩ = .offen ∧
    durchZeitablaufErloschen ⟨2024, 3, 1⟩ 0 ⟨2026, 3, 2⟩ = .ja ∧
    befristungJahrestag ⟨2024, 3, 1⟩ 1 = ⟨2031, 3, 1⟩ ∧
    befristungJahrestag ⟨2024, 3, 1⟩ 2 = ⟨2036, 3, 1⟩ := by
  decide

/-- @key 20001086/p11/abs2/z2
    § 11 Abs 2 Z 2: Ist die Strafregisterbescheinigung bei der Vorlage nicht älter als sechs Monate? -/
def nachweisAktuell (ausgestellt vorgelegt : Datum) : Wertung :=
  if Datum.lt vorgelegt fassungBeginn then .offen
  else Wertung.ofBool (Datum.le vorgelegt (Datum.plusMonate ausgestellt 6))

/-- Sechs Monate genügen, ein Tag mehr nicht. -/
theorem slbg_strafregister_sechs_monate :
    nachweisAktuell ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧ nachweisAktuell ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .nein ∧
    nachweisAktuell ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .ja := by
  decide

/-- @key 20001086/p11/abs3/satz1
    § 11 Abs 3: Braucht die Person zusätzlich den ausländischen Strafregisternachweis? `seit` ist der Beginn des
    ununterbrochenen rechtmäßigen Aufenthalts, `none`, wenn sie sich nicht so aufhält. -/
def auslandsNachweisNoetig (andereStaatsangehoerigkeit : Bool) (seit : Option Datum) (antrag : Datum) : Wertung :=
  if Datum.lt antrag fassungBeginn then .offen
  else if andereStaatsangehoerigkeit then
    match seit with
    | none => .ja
    | some d => Wertung.ofBool (Datum.lt antrag (Datum.plusJahre d 5))
  else .nein

/-- Die fünf Jahre des § 11 Abs 3 sind am fünften Jahrestag erreicht; ohne eine andere Staatsangehörigkeit (`false`) braucht es ihn nicht. -/
theorem slbg_auslandsnachweis_grenze :
    auslandsNachweisNoetig true (some ⟨2021, 6, 1⟩) ⟨2026, 5, 31⟩ = .ja ∧
    auslandsNachweisNoetig true (some ⟨2021, 6, 1⟩) ⟨2026, 6, 1⟩ = .nein ∧
    auslandsNachweisNoetig false none ⟨2026, 6, 1⟩ = .nein := by
  decide

/-! ## § 12: Ruhen ohne Betriebsleiter -/

/-- @key 20001086/p12/abs1
    § 12 Abs 1: Ist die Mitteilung vom `mitteilung` rechtzeitig, wenn der Betriebsleiter am `ereignis` ausgeschieden ist? -/
def mitteilungRechtzeitig (ereignis mitteilung : Datum) : Wertung :=
  if Datum.lt ereignis fassungBeginn then .offen
  else if Datum.le mitteilung (Datum.plusTage ereignis 7) then .ja
  else if Datum.le mitteilung (fristendeAvg33 (Datum.plusTage ereignis 7)) then .offen
  else .nein

/-- Die Woche ab Montag, 5. Oktober 2026, endet am Montag, 12. Oktober; die ab Samstag, 3. Oktober 2026, endet rechnerisch am
    Samstag, 10. Oktober, und bleibt bis Montag offen. -/
theorem slbg_betriebsleiter_mitteilung_grenze :
    mitteilungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ = .ja ∧
    mitteilungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 13⟩ = .nein ∧
    mitteilungRechtzeitig ⟨2026, 10, 3⟩ ⟨2026, 10, 12⟩ = .offen ∧
    mitteilungRechtzeitig ⟨2026, 10, 3⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide

/-- Die Tatsachen nach § 12, der einen Betriebsleiter voraussetzt (juristische Personen und eingetragene Personengesellschaften,
    §§ 5 Abs 2 Z 2 und 6 Abs 2 Z 2). `verkuerzterTag` ist der im Bescheid gesetzte letzte Tag, wenn die Behörde die Frist verkürzt hat. -/
structure OhneBetriebsleiter where
  ereignis : Datum
  /-- Tag der rechtskräftigen Genehmigung eines neuen Betriebsleiters, `none`, wenn sie nicht erteilt ist. -/
  genehmigtAm : Option Datum
  /-- § 12 Abs 3: ordnungsgemäße Ausübung nicht gewährleistet, oder in den zwei Jahren davor länger als sechs Monate ohne
      Betriebsleiter. -/
  verkuerzungsgrund : Wertung
  verkuerzterTag : Option Datum

/-- @key 20001086/p12/abs2
    @key 20001086/p12/abs3
    @key 20001086/p12/abs4
    § 12 Abs 2 bis 4: Darf am `stichtag` weiter ausgeübt werden? Nur nach § 12; ein `ja` sagt nichts über die übrigen
    Voraussetzungen der Bewilligung. -/
def weiterAusueben (b : OhneBetriebsleiter) (stichtag : Datum) : Wertung :=
  if Datum.lt b.ereignis fassungBeginn then .offen
  else if (b.genehmigtAm.map (Datum.le · stichtag)).getD false then .ja
  else
    let ende := Datum.plusMonate b.ereignis 6
    let grenze : Wertung :=
      if Datum.le stichtag ende then .ja
      else if Datum.le stichtag (fristendeAvg33 ende) then .offen
      else .nein
    match b.verkuerzterTag with
    | some v =>
      if Datum.lt v stichtag then .nein else grenze
    | none => Wertung.und grenze (if b.verkuerzungsgrund = .nein then .ja else .offen)

/-- § 12 Abs 2: Ohne Genehmigung und ohne Verkürzungsgrund darf bis zum sechsten Monatstag weiter ausgeübt werden, danach nicht
    mehr. Fällt er auf einen Samstag (hier 11. Juli 2026), ist es bis Montag offen. -/
theorem slbg_betriebsleiter_sechs_monate :
    let b : OhneBetriebsleiter := ⟨⟨2026, 1, 15⟩, none, .nein, none⟩
    weiterAusueben b ⟨2026, 7, 15⟩ = .ja ∧ weiterAusueben b ⟨2026, 7, 16⟩ = .nein ∧
    weiterAusueben { b with ereignis := ⟨2026, 1, 11⟩ } ⟨2026, 7, 11⟩ = .ja ∧
    weiterAusueben { b with ereignis := ⟨2026, 1, 11⟩ } ⟨2026, 7, 13⟩ = .offen ∧
    weiterAusueben { b with ereignis := ⟨2026, 1, 11⟩ } ⟨2026, 7, 14⟩ = .nein ∧
    weiterAusueben { b with genehmigtAm := some ⟨2026, 9, 1⟩ } ⟨2026, 9, 1⟩ = .ja ∧
    weiterAusueben { b with verkuerzungsgrund := .ja } ⟨2026, 3, 1⟩ = .offen ∧
    weiterAusueben { b with verkuerzterTag := some ⟨2026, 3, 31⟩ } ⟨2026, 4, 1⟩ = .nein := by
  decide

/-- Nach der rechtskräftigen Genehmigung eines neuen Betriebsleiters steht § 12 der Ausübung nicht entgegen, auch wenn die sechs
    Monate längst abgelaufen sind (§ 12 Abs 4). -/
theorem slbg_betriebsleiter_genehmigung (b : OhneBetriebsleiter) (g stichtag : Datum)
    (hf : Datum.lt b.ereignis fassungBeginn = false) (hg : b.genehmigtAm = some g) (hle : Datum.le g stichtag = true) :
    weiterAusueben b stichtag = .ja := by
  simp only [weiterAusueben, hf, hg, Option.map_some, Option.getD_some, hle, Bool.false_eq_true, ite_false, ite_true]

example : weiterAusueben ⟨⟨2020, 1, 1⟩, some ⟨2025, 1, 1⟩, .ja, none⟩ ⟨2026, 1, 1⟩ = .ja :=
  slbg_betriebsleiter_genehmigung _ ⟨2025, 1, 1⟩ _ (by decide) rfl (by decide)

/-! ## §§ 13 und 14: Erlöschen und Entziehung -/

/-- Die Gründe des § 13 Abs 1. Der Verzicht zählt nur, wenn er schriftlich gegenüber der Landesregierung erklärt ist. -/
structure Erloeschensgruende where
  zeitablauf : Wertung
  verzichtSchriftlich : Wertung
  /-- Z 3: Tod, bei juristischen Personen und eingetragenen Personengesellschaften das Ende ihres Bestehens -/
  todOderEnde : Wertung
  kreditrahmenAbgelaufen : Wertung
  entzogen : Wertung

/-- § 13 Abs 1: Die Bewilligung erlischt, wenn einer der Gründe vorliegt. Ein Widerruf des Verzichts ist keine Eingabe, weil er
    nicht wirkt (§ 13 Abs 2). -/
def erloschen (g : Erloeschensgruende) : Wertung :=
  [g.zeitablauf, g.verzichtSchriftlich, g.todOderEnde, g.kreditrahmenAbgelaufen, g.entzogen].foldr Wertung.oder .nein

/-- Ein schriftlich erklärter Verzicht bringt die Bewilligung zum Erlöschen, gleichgültig, was sonst vorliegt (§ 13 Abs 1 Z 2). -/
theorem slbg_verzicht_genuegt (g : Erloeschensgruende) (h : g.verzichtSchriftlich = .ja) : erloschen g = .ja := by
  simp only [erloschen, List.foldr, h]
  generalize g.zeitablauf = a
  generalize g.todOderEnde = b
  generalize g.kreditrahmenAbgelaufen = c
  generalize g.entzogen = d
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

example : erloschen ⟨.nein, .ja, .nein, .nein, .nein⟩ = .ja := slbg_verzicht_genuegt _ rfl

/-- Ohne Grund erlischt nichts. -/
example : erloschen ⟨.nein, .nein, .nein, .nein, .nein⟩ = .nein := by decide

/-- § 14 Abs 1: Muss die Landesregierung entziehen? Weggefallene Voraussetzung (Z 1), oder eine schon bei Erteilung fehlende, die
    noch fehlt (Z 2). -/
def mussEntziehen (weggefallen fehlteBeiErteilung dauertAn : Wertung) : Wertung :=
  Wertung.oder weggefallen (Wertung.und fehlteBeiErteilung dauertAn)

/-- Ein Mangel schon bei der Erteilung, der inzwischen behoben ist, führt nicht zur Entziehung nach Z 2 (§ 14 Abs 1). -/
theorem slbg_entziehung_behobener_mangel :
    mussEntziehen .nein .ja .nein = .nein ∧ mussEntziehen .nein .ja .ja = .ja ∧ mussEntziehen .ja .nein .nein = .ja := by
  decide

/-! ## § 32b: Zustellung ohne inländische Abgabestelle -/

/-- Die zwei Arten der Zustellung nach § 32b. -/
inductive ZustellArt where
  | uebersendung
  | kundmachung
  deriving DecidableEq, Repr

/-- @key 20001086/p32b
    § 32b: Gilt das Dokument am `stichtag` kraft Fiktion als zugestellt? `ausgangstag` ist die Übergabe an den Zustelldienst (Z 1)
    bzw. die Kundmachung an der Amtstafel (Z 2). `erwerberOderBeteiligter`: die Person ist Rechtserwerber oder Beteiligte eines
    Verfahrens (nur an sie richtet sich § 32b). `nein` heißt nur, dass § 32b die Zustellung (noch) nicht bewirkt. Vor dem
    1. Mai 2023 `offen`. -/
def zustellungFingiert (art : ZustellArt) (erwerberOderBeteiligter keineInlandAbgabestelle keinInlandBevollmaechtigter adresseBekannt : Wertung)
    (ausgangstag stichtag : Datum) : Wertung :=
  if Datum.lt ausgangstag ⟨2023, 5, 1⟩ then .offen
  else
    let frist : Wertung :=
      match art with
      | .uebersendung =>
        Wertung.und adresseBekannt (Wertung.ofBool (Datum.le (Datum.plusTage ausgangstag 14) stichtag))
      | .kundmachung =>
        Wertung.und (Wertung.nicht adresseBekannt)
          (if Datum.lt stichtag (Datum.plusTage ausgangstag 14) then .nein
           else if Datum.le stichtag (Datum.plusTage ausgangstag 14) then .offen else .ja)
    Wertung.und erwerberOderBeteiligter (Wertung.und keineInlandAbgabestelle (Wertung.und keinInlandBevollmaechtigter frist))

/-- Übersendung: am vierzehnten Tag nach der Übergabe; Kundmachung: sicher erst am fünfzehnten; wer eine inländische
    Abgabestelle hat, fällt nicht unter § 32b. -/
theorem slbg_zustellfiktion_zwei_wochen :
    zustellungFingiert .uebersendung .ja .ja .ja .ja ⟨2026, 10, 1⟩ ⟨2026, 10, 14⟩ = .nein ∧
    zustellungFingiert .uebersendung .ja .ja .ja .ja ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ = .ja ∧
    zustellungFingiert .kundmachung .ja .ja .ja .nein ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ = .offen ∧
    zustellungFingiert .kundmachung .ja .ja .ja .nein ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ = .ja ∧
    zustellungFingiert .kundmachung .ja .ja .ja .ja ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ = .nein ∧
    zustellungFingiert .uebersendung .ja .nein .ja .ja ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ = .nein ∧
    zustellungFingiert .uebersendung .nein .ja .ja .ja ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ = .nein := by
  decide +kernel

/-- § 32b gilt ab dem 1. Mai 2023; am vierzehnten Tag nach der Kundmachung ist es offen. -/
example : zustellungFingiert .uebersendung .ja .ja .ja .ja ⟨2023, 5, 1⟩ ⟨2023, 5, 15⟩ = .ja ∧
    zustellungFingiert .uebersendung .ja .ja .ja .ja ⟨2023, 4, 30⟩ ⟨2023, 6, 1⟩ = .offen ∧
    zustellungFingiert .kundmachung .ja .ja .ja .nein ⟨2026, 10, 1⟩ ⟨2026, 10, 14⟩ = .nein ∧
    zustellungFingiert .kundmachung .ja .nein .ja .nein ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ = .nein ∧
    zustellungFingiert .kundmachung .ja .ja .nein .nein ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.SlbgWettUG
