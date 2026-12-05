import AustrianLawLean.SMG.Suchtgift

/-!
# Gesundheitsbezogene Maßnahmen bei Suchtgiftmissbrauch (§§ 11, 12, 13 SMG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Suchtmittelgesetz (Gesetzesnummer
10011040): § 11 (`NOR12141020`), § 12 (`NOR40203911`), § 13 (`NOR40244887`).

Zitate:
* **§ 11 Abs 1 SMG:** „Personen, die wegen Suchtgiftmißbrauchs oder der Gewöhnung an Suchtgift
  gesundheitsbezogener Maßnahmen gemäß Abs. 2 bedürfen, haben sich den notwendigen und zweckmäßigen,
  ihnen nach den Umständen möglichen und zumutbaren und nicht offenbar aussichtslosen
  gesundheitsbezogenen Maßnahmen zu unterziehen. Bei Minderjährigen haben die Eltern oder anderen
  Erziehungsberechtigten im Rahmen ihrer Pflicht zur Pflege und Erziehung dafür zu sorgen, daß sie
  sich solchen Maßnahmen unterziehen.“
* **§ 11 Abs 2 SMG:** „Gesundheitsbezogene Maßnahmen sind 1. die ärztliche Überwachung des
  Gesundheitszustands, 2. die ärztliche Behandlung einschließlich der Entzugs- und
  Substitutionsbehandlung, 3. die klinisch-psychologische Beratung und Betreuung, 4. die
  Psychotherapie sowie 5. die psychosoziale Beratung und Betreuung durch qualifizierte und mit Fragen
  des Suchtgiftmißbrauchs hinreichend vertraute Personen.“
* **§ 12 Abs 1 Satz 1 SMG:** „Ist auf Grund bestimmter Tatsachen anzunehmen, daß eine Person
  Suchtgift mißbraucht, so hat sie die Bezirksverwaltungsbehörde als Gesundheitsbehörde der
  Begutachtung durch einen mit Fragen des Suchtgiftmißbrauchs hinreichend vertrauten Arzt, der
  erforderlichenfalls mit zur selbständigen Berufsausübung berechtigten Angehörigen des
  klinisch-psychologischen oder psychotherapeutischen Berufes zusammenzuarbeiten hat, zuzuführen.“
* **§ 12 Abs 2 Satz 1 SMG:** „Ergibt die Begutachtung, daß eine gesundheitsbezogene Maßnahme gemäß
  § 11 Abs. 2 notwendig ist, so hat die Bezirksverwaltungsbehörde als Gesundheitsbehörde darauf
  hinzuwirken, daß sich die Person einer solchen zweckmäßigen, ihr nach den Umständen möglichen und
  zumutbaren und nicht offenbar aussichtslosen Maßnahme unterzieht.“
* **§ 13 Abs 1 Satz 1 bis 3 SMG:** „Ist auf Grund bestimmter Tatsachen anzunehmen, daß ein Schüler
  Suchtgift mißbraucht, so hat ihn der Leiter der Schule einer schulärztlichen Untersuchung
  zuzuführen. Der schulpsychologische Dienst ist erforderlichenfalls beizuziehen. Ergibt die
  Untersuchung, daß eine gesundheitsbezogene Maßnahme gemäß § 11 Abs. 2 notwendig ist und ist diese
  nicht sichergestellt, oder wird vom Schüler, den Eltern oder anderen Erziehungsberechtigten die
  schulärztliche Untersuchung oder die Konsultierung des schulpsychologischen Dienstes verweigert, so
  hat der Leiter der Schule anstelle einer Strafanzeige davon die Bezirksverwaltungsbehörde als
  Gesundheitsbehörde zu verständigen.“
* **§ 13 Abs 2a SMG:** „Wird einer Behörde oder öffentlichen Dienststelle der Anfangsverdacht (§ 1
  Abs. 3 der Strafprozessordnung 1975 – StPO, BGBl. Nr. 631/1975) bekannt, dass eine Person eine
  Straftat nach §§ 27 Abs. 1 und 2 ausschließlich für den eigenen persönlichen Gebrauch oder den
  persönlichen Gebrauch eines anderen begangen habe, ohne dass diese Person daraus einen Vorteil
  gezogen habe, so hat die Behörde oder öffentliche Dienststelle an Stelle einer Strafanzeige (§ 78
  StPO) diesen Umstand der Bezirksverwaltungsbehörde als Gesundheitsbehörde mitzuteilen.“
* **§ 13 Abs 2b SMG:** „Ergeben Ermittlungen der Kriminalpolizei ausschließlich den in Abs. 2a
  umschriebenen Verdacht, so hat sie diesen auf dem in § 24a Abs. 1 vorgegebenen Weg der
  Bezirksverwaltungsbehörde als Gesundheitsbehörde mitzuteilen sowie der Staatsanwaltschaft darüber
  zu berichten (Abtretungsbericht).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "SMG §27"`, `"SMG §27 Abs2"` und `"SMG §35"` beim Justiz (OGH) für die
Kernbestimmungen des Pakets (siehe `SMG.Suchtgift`, `SMG.Ruecktritt`). Zu §§ 11 bis 13 SMG selbst
wurde keine eigene Abfrage gemacht und keine Rechtsprechung zitiert.

## Befunde

* **Eigengebrauch führt zuerst zum Gesundheitsweg, nicht zur Anzeige
  (`eigengebrauch_keine_strafanzeige`):** Erfahren Behörde oder Dienststelle (außer der
  Kriminalpolizei) vom Anfangsverdacht auf Eigengebrauch ohne Vorteil, teilen sie das der
  Bezirksverwaltungsbehörde mit, anstelle einer Strafanzeige (§ 13 Abs 2a). Die Kriminalpolizei meldet
  ebenso und berichtet zusätzlich der Staatsanwaltschaft (`kriminalpolizei_meldet_und_berichtet`).
* **Schule: erst Untersuchung, dann Verständigung (`schule_meldet_nur_bei_luecke`):** Der Leiter
  einer Schule führt den Schüler bei Verdacht auf Suchtgiftmissbrauch zuerst einer schulärztlichen
  Untersuchung zu; die Bezirksverwaltungsbehörde wird nur verständigt, wenn die notwendige Maßnahme
  nicht sichergestellt ist oder die Untersuchung verweigert wird. Der Wortlaut dieser
  Stelle (§ 13 Abs 1 Satz 3) nennt keine Strafanzeige; ob eine daneben zulässig bleibt, sagt das Modell nicht.
* **Auch Eltern sind in der Pflicht (`minderjaehrig_eltern_sorgen`):** Bei Minderjährigen sorgen die
  Erziehungsberechtigten dafür, dass sich das Kind der Maßnahme unterzieht (§ 11 Abs 1 Satz 2).
* **Die Pflicht nach § 11 Abs 1 hat vier Bedingungen (`pflicht_braucht_alle_bedingungen`):** Sie
  entfällt, wenn die Maßnahme nicht notwendig, nicht zweckmäßig, nicht möglich oder zumutbar oder
  offenbar aussichtslos ist.

**Annahmen:** Alle Wertungen (Bedarf, Notwendigkeit, Zumutbarkeit, bestimmte Tatsachen für den
Verdacht) sind Parameter; das Modell nimmt keine Begutachtung vor.

## Nicht modelliert

* Wahl der Maßnahme und Kostenregel (§ 12 Abs 2 Satz 2 bis 4), Bestätigungen (§ 12 Abs 3),
  Datenschutz (§ 12 Abs 4), die Einrichtungen nach § 15, Zwangsmittel bei Weigerung.
* § 13 Abs 2 (Stellung, Bundesheer), § 13 Abs 3 und das Verfahren der Mitteilung nach § 24a, die
  Einleitung des Strafverfahrens, wenn mehr als Eigengebrauch vorliegt.
* Die Frage, ob nach der Meldung doch die Staatsanwaltschaft handelt: siehe `SMG.Ruecktritt`
  (§ 35 Abs 9 und § 38 Abs 1a sind nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SMG.Gesundheit

/-- Gesundheitsbezogene Maßnahmen nach § 11 Abs 2 Z 1 bis 5 SMG. -/
inductive Massnahme where
  /-- Z 1: ärztliche Überwachung des Gesundheitszustands. -/
  | aerztlicheUeberwachung
  /-- Z 2: ärztliche Behandlung einschließlich Entzugs- und Substitutionsbehandlung. -/
  | aerztlicheBehandlung
  /-- Z 3: klinisch-psychologische Beratung und Betreuung. -/
  | klinischPsychologisch
  /-- Z 4: Psychotherapie. -/
  | psychotherapie
  /-- Z 5: psychosoziale Beratung und Betreuung. -/
  | psychosozial
  deriving DecidableEq, Repr

/-- Die Nummer der Ziffer in § 11 Abs 2. -/
def Massnahme.ziffer : Massnahme → Nat
  | .aerztlicheUeberwachung => 1
  | .aerztlicheBehandlung => 2
  | .klinischPsychologisch => 3
  | .psychotherapie => 4
  | .psychosozial => 5

/-- Lage einer Person für § 11 Abs 1. Wertungen sind Parameter. -/
structure Lage where
  /-- Die Person bedarf wegen Suchtgiftmissbrauchs oder Gewöhnung einer Maßnahme (Abs 2). -/
  bedarf : Bool
  /-- Die Maßnahme ist notwendig und zweckmäßig. -/
  notwendigZweckmaessig : Bool
  /-- Sie ist der Person nach den Umständen möglich und zumutbar. -/
  moeglichZumutbar : Bool
  /-- Sie ist offenbar aussichtslos. -/
  offenbarAussichtslos : Bool
  /-- Die Person ist minderjährig. -/
  minderjaehrig : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 1: Besteht die Pflicht, sich der Maßnahme zu unterziehen? `false` heißt nur, dass
    diese Pflicht nicht besteht, nicht dass etwas erlaubt wäre. -/
def pflicht (l : Lage) : Bool :=
  l.bedarf && l.notwendigZweckmaessig && l.moeglichZumutbar && !l.offenbarAussichtslos

/-- Wen trifft die Pflicht? -/
inductive Verpflichtet where
  /-- Die Person selbst. -/
  | person
  /-- Bei Minderjährigen sorgen die Eltern oder anderen Erziehungsberechtigten dafür (Satz 2);
      die Person selbst bleibt nach Satz 1 verpflichtet. -/
  | personUndEltern
  /-- Keine Pflicht nach § 11 Abs 1. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 11 Abs 1. -/
def verpflichtet (l : Lage) : Verpflichtet :=
  if !pflicht l then .niemand else if l.minderjaehrig then .personUndEltern else .person

/-- Wer erfährt vom Verdacht auf Eigengebrauch oder Missbrauch? -/
inductive Quelle where
  /-- Leiter einer Schule (§ 13 Abs 1). -/
  | schule
  /-- Sonstige Behörde oder öffentliche Dienststelle (§ 13 Abs 2a). -/
  | behoerde
  /-- Kriminalpolizei, nur Eigengebrauchsverdacht (§ 13 Abs 2b). -/
  | kriminalpolizei
  deriving DecidableEq, Repr

/-- Anlass einer Meldung. -/
structure Anlass where
  quelle : Quelle
  /-- Anfangsverdacht auf eine Straftat nach § 27 Abs 1 oder 2, ausschließlich für den
      persönlichen Gebrauch, ohne Vorteil (§ 13 Abs 2a). -/
  eigengebrauchOhneVorteil : Bool
  /-- Schule: Verdacht auf Suchtgiftmissbrauch auf Grund bestimmter Tatsachen (§ 13 Abs 1). -/
  missbrauchVerdacht : Bool := false
  /-- Schule: notwendige Maßnahme ist nicht sichergestellt (§ 13 Abs 1 Satz 3). -/
  massnahmeNichtSichergestellt : Bool := false
  /-- Schule: Untersuchung oder Konsultierung wird verweigert (§ 13 Abs 1 Satz 3). -/
  verweigert : Bool := false
  deriving DecidableEq, Repr

/-- Was die Stelle tut. -/
inductive Vorgehen where
  /-- Schulärztliche Untersuchung zuführen (§ 13 Abs 1 Satz 1), noch keine Verständigung. -/
  | schulaerztlicheUntersuchung
  /-- Mitteilung oder Verständigung der Bezirksverwaltungsbehörde als Gesundheitsbehörde „anstelle
      einer Strafanzeige“ (§ 13 Abs 1 Satz 3, Abs 2a). -/
  | mitteilungAnGesundheitsbehoerde
  /-- Mitteilung und zusätzlich Abtretungsbericht an die Staatsanwaltschaft (§ 13 Abs 2b). -/
  | mitteilungUndAbtretungsbericht
  /-- § 13 SMG ordnet für diesen Anlass nichts an; das Modell sagt nichts (insbesondere nicht, dass
      eine Strafanzeige zu unterbleiben hätte). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 13 Abs 1, 2a und 2b SMG. -/
def vorgehen (a : Anlass) : Vorgehen :=
  match a.quelle with
  | .schule =>
      if !a.missbrauchVerdacht then .nichtGeregelt
      else if a.massnahmeNichtSichergestellt || a.verweigert then .mitteilungAnGesundheitsbehoerde
      else .schulaerztlicheUntersuchung
  | .behoerde => if a.eigengebrauchOhneVorteil then .mitteilungAnGesundheitsbehoerde else .nichtGeregelt
  | .kriminalpolizei =>
      if a.eigengebrauchOhneVorteil then .mitteilungUndAbtretungsbericht else .nichtGeregelt

/-! ## Sätze -/

/-- Eigengebrauch ohne Vorteil: Eine Behörde meldet an die Gesundheitsbehörde statt Strafanzeige. -/
theorem eigengebrauch_keine_strafanzeige :
    vorgehen { quelle := .behoerde, eigengebrauchOhneVorteil := true }
      = .mitteilungAnGesundheitsbehoerde := by
  decide

/-- Die Kriminalpolizei meldet ebenso und berichtet der Staatsanwaltschaft zusätzlich. -/
theorem kriminalpolizei_meldet_und_berichtet :
    vorgehen { quelle := .kriminalpolizei, eigengebrauchOhneVorteil := true }
      = .mitteilungUndAbtretungsbericht := by
  decide

/-- Der Schulleiter verständigt die Gesundheitsbehörde nur, wenn die Maßnahme nicht sichergestellt
    ist oder die Untersuchung verweigert wird. -/
theorem schule_meldet_nur_bei_luecke (a : Anlass) (hq : a.quelle = .schule)
    (hv : a.missbrauchVerdacht = true)
    (h : vorgehen a = .mitteilungAnGesundheitsbehoerde) :
    a.massnahmeNichtSichergestellt = true ∨ a.verweigert = true := by
  unfold vorgehen at h
  simp [hq, hv] at h
  cases h1 : a.massnahmeNichtSichergestellt <;> cases h2 : a.verweigert <;> simp_all

/-- Bei Minderjährigen trifft die Pflicht auch die Eltern. -/
theorem minderjaehrig_eltern_sorgen (l : Lage) (h : pflicht l = true) (hm : l.minderjaehrig = true) :
    verpflichtet l = .personUndEltern := by
  unfold verpflichtet
  simp [h, hm]

/-- Die Pflicht besteht nur, wenn alle vier Bedingungen erfüllt sind. -/
theorem pflicht_braucht_alle_bedingungen (l : Lage) (h : pflicht l = true) :
    l.bedarf = true ∧ l.notwendigZweckmaessig = true ∧ l.moeglichZumutbar = true ∧
      l.offenbarAussichtslos = false := by
  unfold pflicht at h
  cases h1 : l.bedarf <;> cases h2 : l.notwendigZweckmaessig <;> cases h3 : l.moeglichZumutbar <;>
    cases h4 : l.offenbarAussichtslos <;> simp_all

/-! ## Beispiele -/

/-- Alle Ausgänge von `vorgehen`, `verpflichtet`. -/
theorem beispiele :
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := true }
      = .schulaerztlicheUntersuchung ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := true,
               verweigert := true } = .mitteilungAnGesundheitsbehoerde ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false } = .nichtGeregelt ∧
    vorgehen { quelle := .behoerde, eigengebrauchOhneVorteil := false } = .nichtGeregelt ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := false, minderjaehrig := true } = .personUndEltern ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := false, minderjaehrig := false } = .person ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := true, minderjaehrig := false } = .niemand ∧
    Massnahme.psychosozial.ziffer = 5 := by
  decide

end AustrianLawLean.SMG.Gesundheit
