import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AerzteG.Aerzteliste

/-!
# Ärztegesetz 1998: Verfahren zur Anerkennung von Berufsqualifikationen (§ 28)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 28 (`NOR40243886`); ergänzend § 27 Abs 6 (`NOR40279703`). Die Entscheidungsfristen beruhen auf der Richtlinie
2005/36/EG; sie wurde hier nicht gelesen.

Zitate:
* **§ 28 Abs 1** (Auszug): „Nachweise gemäß Z 3 und 4 dürfen bei ihrer Vorlage nicht älter als drei Monate sein.“
* **§ 28 Abs 4** (Auszug): „Die Österreichische Ärztekammer hat innerhalb eines Monats den Empfang der Unterlagen zu
  bestätigen und mitzuteilen, welche Unterlagen fehlen.“ Die Entscheidung ergeht „innerhalb von drei Monaten“
  (automatische Anerkennung) bzw „innerhalb von vier Monaten“ (sonst) „ab Einlangen der vollständigen erforderlichen
  Dokumente“; die Fristen werden durch ein Ersuchen nach § 27 Abs 6 „bis zu jenem Zeitpunkt gehemmt, in dem die
  Auskünfte der ersuchten ausländischen Stelle einlangen“, längstens drei Monate.
* **§ 28 Abs 4a** (Auszug): „Wenn das Verfahren länger als sechs Monate ausgesetzt und danach auf Antrag fortgesetzt
  worden ist, hat der Antragsteller die Nachweise der Vertrauenswürdigkeit und der gesundheitlichen Eignung erneut
  vorzulegen.“ Satz 5: „Unterbleibt ein Antrag auf Fortsetzung des Verfahrens, so darf die Österreichische
  Ärztekammer nach Ablauf eines Jahres ab dem Zeitpunkt der Aussetzung das Eintragungsverfahren“ formlos einstellen.

## Rechtsprechung

OGH (Rechtssätze): „ÄrzteG §28“ 0 Treffer (1. Jänner 2027). VwGH und VfGH zu § 28 nicht abgefragt.

## Annahmen

* Die Monatsfristen enden mit dem Tag gleicher Zahl (`Datum.plusMonate`); fällt er auf einen freien Tag, ist der
  folgende Werktag offen (`Grundlagen.Fristende`).
* Die Hemmung verlängert die Entscheidungsfrist um die Tage vom Ersuchen bis zur Fortsetzung; ein Ersuchen vor dem
  Einlangen der vollständigen Unterlagen wird nicht gerechnet.
* „Länger als sechs Monate ausgesetzt“: Die Fortsetzung liegt nach dem Tag sechs Monate nach der Aussetzung.

## Nicht modelliert

Die elektronische Einbringung, die Zuständigkeit im Verfahren und das Prüfungsentgelt.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p28/abs2/satz1: Möglichkeit der elektronischen Einbringung`
* `@nicht-modelliert 10011138/p28/abs3: Verweis auf das Verfahren über den einheitlichen Ansprechpartner (§ 6 DLG)`
* `@nicht-modelliert 10011138/p28/abs4/s1/satz4: Aufforderung zu beglaubigten Kopien zählt nicht als Nachforderung; ohne Folge für die hier gerechneten Fristen, die ab vollständigem Einlangen laufen`
* `@nicht-modelliert 10011138/p28/abs4a/satz2: Aussetzung von Amts wegen`
* `@nicht-modelliert 10011138/p28/abs4a/satz3: Fortsetzung auf Antrag`
* `@nicht-modelliert 10011138/p28/abs6/satz2: Gebühr nach § 13b`
* `@nicht-modelliert 10011138/p28/abs7/satz2: schriftliche Unterrichtung und Überprüfungsverfahren`
* `@nicht-modelliert 10011138/p28/abs7/satz3: Richtigstellung oder Zurückziehung einer rechtswidrigen Meldung`
-/

-- Modultabelle: § 28 ÄrzteG (Anerkennungsverfahren: Unterlagen, Fristen, Hemmung, Aussetzung) | `aerzteg_anerkennung_drei_oder_vier_monate`, `aerzteg_hemmung_hoechstens_drei_monate`, `aerzteg_einstellung_erst_nach_einem_jahr`

namespace AustrianLawLean.AerzteG.Anerkennungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Unterlagen nach § 28 Abs 1 Z 1 bis 6. -/
structure Unterlagen where
  /-- Z 1: Nachweis der Staatsangehörigkeit. -/
  staatsangehoerigkeit : Bool
  /-- Z 2: Qualifikationsnachweis, Berufsberechtigung im Herkunftsstaat, gegebenenfalls Berufserfahrung. -/
  qualifikation : Bool
  /-- Z 3: Nachweis der gesundheitlichen Eignung. -/
  gesundheit : Bool
  /-- Z 4: Nachweis der Vertrauenswürdigkeit. -/
  vertrauen : Bool
  /-- Z 5: Bescheinigung: keine Untersagung und keine Vorstrafen. -/
  keineUntersagung : Bool
  /-- Z 6: Nachweis einer Zustelladresse. -/
  zustelladresse : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p28/abs1/satz1, 10011138/p28/abs1/z1-6, 10011138/p28/abs1/s1/satz1
    § 28 Abs 1: Alle sechs Nachweise sind vorzulegen. -/
def unterlagenVollstaendig (u : Unterlagen) : Bool :=
  u.staatsangehoerigkeit && u.qualifikation && u.gesundheit && u.vertrauen && u.keineUntersagung && u.zustelladresse

/-- @key 10011138/p28/abs1/s1/satz2
    § 28 Abs 1: Die Nachweise nach Z 3 und 4 sind bei der Vorlage höchstens drei Monate alt. -/
def nachweisBeiVorlageGueltig (ausgestellt vorgelegt : Datum) : Wertung :=
  Aerzteliste.nachweisGueltig ausgestellt vorgelegt

/-- @key 10011138/p28/abs1/s1/satz3
    § 28 Abs 1: Eine Änderung der Zustelladresse ist umgehend zu melden (Wertung, ob das geschehen ist). -/
def adressaenderungGemeldet (geaendert : Bool) (umgehendGemeldet : Wertung) : Wertung :=
  if geaendert then umgehendGemeldet else .ja

/-- @key 10011138/p28/abs2/satz2
    § 28 Abs 2 Satz 2: Zusätzliche beglaubigte Kopien dürfen bei begründeten Zweifeln verlangt werden, soweit unbedingt
    geboten. -/
def beglaubigteKopienVerlangbar (begruendeteZweifel unbedingtGeboten : Bool) : Bool :=
  begruendeteZweifel && unbedingtGeboten

/-- @key 10011138/p28/abs4/satz1
    § 28 Abs 4 Satz 1: Die Empfangsbestätigung mit den fehlenden Unterlagen ergeht innerhalb eines Monats. -/
def bestaetigungRechtzeitig (einlangen bestaetigung : Datum) : Wertung :=
  if Datum.lt bestaetigung einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen 1) bestaetigung

/-- @key 10011138/p28/abs4/satz2, 10011138/p28/abs4/z1, 10011138/p28/abs4/z2
    § 28 Abs 4: Frist der Entscheidung in Monaten: drei bei automatischer Anerkennung (§ 5), vier sonst (§ 5a). -/
def entscheidungsfristMonate (automatischeAnerkennung : Bool) : Nat :=
  if automatischeAnerkennung then 3 else 4

/-- @key 10011138/p28/abs4/s1/satz2, 10011138/p28/abs4/s1/satz3
    § 28 Abs 4: Tag, an dem nach einem Ersuchen nach § 27 Abs 6 das Verfahren fortzusetzen ist: beim Einlangen der
    Auskünfte, spätestens drei Monate nach dem Ersuchen. -/
def fortsetzungsTag (ersuchen : Datum) (auskunft : Option Datum) : Datum :=
  let spaetestens := Datum.plusMonate ersuchen 3
  match auskunft with
  | some a => if Datum.lt a spaetestens then a else spaetestens
  | none => spaetestens

/-- @key 10011138/p28/abs4/s1/satz1
    § 28 Abs 4: Letzter Tag der Entscheidungsfrist ab Einlangen der vollständigen Unterlagen, verlängert um die
    Hemmung durch ein Ersuchen nach § 27 Abs 6. Ein Ersuchen vor dem Einlangen wird nicht gerechnet (offen); eines nach
    dem Ende der Frist verlängert sie nicht mehr. -/
def entscheidungEnde (automatisch : Bool) (vollstaendig : Datum) (ersuchen auskunft : Option Datum) : Option Datum :=
  let ende := Datum.plusMonate vollstaendig (entscheidungsfristMonate automatisch)
  match ersuchen with
  | none => some ende
  | some e =>
    if Datum.lt e vollstaendig then none
    else if Datum.lt ende e then some ende
    else some (ende.plusTage ((fortsetzungsTag e auskunft).toTag - e.toTag))

/-- @key 10011138/p28/abs4/s1/satz1
    § 28 Abs 4: Ist die Entscheidung am Tag `entschieden` noch in der Frist? -/
def entscheidungRechtzeitig (automatisch : Bool) (vollstaendig : Datum) (ersuchen auskunft : Option Datum)
    (entschieden : Datum) : Wertung :=
  if Datum.lt entschieden vollstaendig then .offen
  else match entscheidungEnde automatisch vollstaendig ersuchen auskunft with
    | some ende => rechtzeitigMitOderOhneVerschiebung ende entschieden
    | none => .offen

/-- @key 10011138/p28/abs4a/satz1
    § 28 Abs 4a Satz 1: Ist eine Eignungsprüfung oder ein Anpassungslehrgang zur Bedingung zu machen (§ 5a Abs 2), kann
    darüber ein Teilbescheid verlangt werden. -/
def teilbescheidVerlangbar (bedingungNach5a2 : Bool) (verlangt : Bool) : Bool :=
  bedingungNach5a2 && verlangt

/-- @key 10011138/p28/abs4a/satz4
    § 28 Abs 4a: Wurde länger als sechs Monate ausgesetzt und dann auf Antrag fortgesetzt, sind die Nachweise der
    Vertrauenswürdigkeit und Gesundheit erneut vorzulegen. -/
def neueNachweiseErforderlich (aussetzung fortsetzung : Datum) : Wertung :=
  if Datum.lt fortsetzung aussetzung then .offen
  else Wertung.ofBool (Datum.lt (Datum.plusMonate aussetzung 6) fortsetzung)

/-- @key 10011138/p28/abs4a/satz5
    § 28 Abs 4a Satz 5: Ohne Fortsetzungsantrag darf die Ärztekammer nach Ablauf eines Jahres ab der Aussetzung formlos
    einstellen. -/
def einstellungZulaessig (aussetzung heute : Datum) (fortsetzungBeantragt : Bool) : Wertung :=
  if Datum.lt heute aussetzung then .offen
  else Wertung.ofBool (!fortsetzungBeantragt && Datum.lt (Datum.plusJahre aussetzung 1) heute)

/-- @key 10011138/p28/abs5
    § 28 Abs 5: Bei berechtigten Zweifeln an einer Urkunde ist erforderlichenfalls eine Echtheitsbestätigung aus dem
    Herkunftsstaat zu verlangen. -/
def echtheitsbestaetigungZuVerlangen (berechtigteZweifel erforderlich : Bool) : Bool :=
  berechtigteZweifel && erforderlich

/-- @key 10011138/p28/abs6/satz1
    § 28 Abs 6: Auf Antrag wird bestätigt, dass die Berufsqualifikation anerkannt ist. -/
def anerkennungsbestaetigung (anerkannt antrag : Bool) : Bool :=
  anerkannt && antrag

/-- @key 10011138/p28/abs7/satz1
    § 28 Abs 7: Bei gefälschten Nachweisen informiert die Ärztekammer die anderen Staaten binnen drei Tagen nach
    Einlangen der rechtskräftigen Gerichtsentscheidung; letzter Tag. -/
def imiWarnungBis (entscheidungEingelangt : Datum) : Datum :=
  entscheidungEingelangt.plusTage 3

/-! ## Befunde -/

/-- Unterlagen vollständig am 2. März 2027: Bei automatischer Anerkennung ist bis 2. Juni zu entscheiden, sonst bis
    2. Juli. -/
theorem aerzteg_anerkennung_drei_oder_vier_monate :
    entscheidungRechtzeitig true ⟨2027, 3, 2⟩ none none ⟨2027, 6, 2⟩ = .ja ∧
    entscheidungRechtzeitig true ⟨2027, 3, 2⟩ none none ⟨2027, 6, 3⟩ = .nein ∧
    entscheidungRechtzeitig false ⟨2027, 3, 2⟩ none none ⟨2027, 7, 2⟩ = .ja ∧
    entscheidungRechtzeitig false ⟨2027, 3, 2⟩ none none ⟨2027, 7, 3⟩ = .nein ∧
    entscheidungRechtzeitig true ⟨2027, 4, 3⟩ none none ⟨2027, 7, 5⟩ = .offen ∧
    entscheidungRechtzeitig true ⟨2027, 3, 2⟩ none none ⟨2027, 3, 2⟩ = .ja ∧
    entscheidungRechtzeitig true ⟨2027, 3, 2⟩ none none ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

/-- Ein Ersuchen hemmt bis zu den Auskünften, höchstens drei Monate. -/
theorem aerzteg_hemmung_hoechstens_drei_monate :
    fortsetzungsTag ⟨2027, 3, 10⟩ none = ⟨2027, 6, 10⟩ ∧
    fortsetzungsTag ⟨2027, 3, 10⟩ (some ⟨2027, 4, 9⟩) = ⟨2027, 4, 9⟩ ∧
    fortsetzungsTag ⟨2027, 3, 10⟩ (some ⟨2027, 9, 1⟩) = ⟨2027, 6, 10⟩ ∧
    entscheidungEnde true ⟨2027, 3, 2⟩ (some ⟨2027, 3, 10⟩) (some ⟨2027, 4, 9⟩) = some ⟨2027, 7, 2⟩ ∧
    entscheidungEnde true ⟨2027, 3, 2⟩ (some ⟨2027, 3, 2⟩) (some ⟨2027, 3, 12⟩) = some ⟨2027, 6, 12⟩ ∧
    entscheidungEnde true ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) none = none ∧
    entscheidungEnde true ⟨2027, 3, 2⟩ (some ⟨2027, 6, 2⟩) (some ⟨2027, 6, 12⟩) = some ⟨2027, 6, 12⟩ ∧
    entscheidungEnde true ⟨2027, 3, 2⟩ (some ⟨2027, 6, 3⟩) (some ⟨2027, 6, 13⟩) = some ⟨2027, 6, 2⟩ ∧
    entscheidungRechtzeitig true ⟨2027, 3, 2⟩ (some ⟨2027, 3, 1⟩) none ⟨2027, 4, 1⟩ = .offen := by
  decide +kernel

/-- Aussetzung am 2. März 2027: Einstellen darf die Kammer erst ab 3. März 2028; neue Nachweise braucht, wer nach dem
    2. September 2027 fortsetzt. -/
theorem aerzteg_einstellung_erst_nach_einem_jahr :
    einstellungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ false = .nein ∧
    einstellungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ false = .ja ∧
    einstellungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ true = .nein ∧
    einstellungZulaessig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ false = .offen ∧
    neueNachweiseErforderlich ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ = .nein ∧
    neueNachweiseErforderlich ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ = .ja ∧
    neueNachweiseErforderlich ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

example :
    unterlagenVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧
    unterlagenVollstaendig ⟨false, true, true, true, true, true⟩ = false ∧
    unterlagenVollstaendig ⟨true, false, true, true, true, true⟩ = false ∧
    unterlagenVollstaendig ⟨true, true, false, true, true, true⟩ = false ∧
    unterlagenVollstaendig ⟨true, true, true, false, true, true⟩ = false ∧
    unterlagenVollstaendig ⟨true, true, true, true, false, true⟩ = false ∧
    unterlagenVollstaendig ⟨true, true, true, true, true, false⟩ = false ∧
    adressaenderungGemeldet false .nein = .ja ∧ adressaenderungGemeldet true .nein = .nein ∧
    adressaenderungGemeldet true .offen = .offen ∧
    beglaubigteKopienVerlangbar true true = true ∧ beglaubigteKopienVerlangbar true false = false ∧
    beglaubigteKopienVerlangbar false true = false ∧
    teilbescheidVerlangbar true true = true ∧ teilbescheidVerlangbar true false = false ∧
    teilbescheidVerlangbar false true = false ∧
    echtheitsbestaetigungZuVerlangen true true = true ∧ echtheitsbestaetigungZuVerlangen false true = false ∧
    echtheitsbestaetigungZuVerlangen true false = false ∧
    anerkennungsbestaetigung true true = true ∧ anerkennungsbestaetigung false true = false ∧
    anerkennungsbestaetigung true false = false := by
  decide

example :
    nachweisBeiVorlageGueltig ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ = .ja ∧ nachweisBeiVorlageGueltig ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = .nein ∧
    bestaetigungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 2⟩ = .ja ∧ bestaetigungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 3⟩ = .nein ∧
    bestaetigungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 4, 5⟩ = .offen ∧ bestaetigungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ bestaetigungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    imiWarnungBis ⟨2027, 3, 2⟩ = ⟨2027, 3, 5⟩ ∧
    neueNachweiseErforderlich ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .nein ∧
    einstellungZulaessig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.AerzteG.Anerkennungsverfahren
