import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Gesundheitsbezogene Maßnahmen bei Suchtgiftmissbrauch (§§ 11, 12, 13 SMG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Suchtmittelgesetz (Gesetzesnummer
10011040): § 11 (`NOR12141020`), § 12 (`NOR40203911`), § 13 (`NOR40244887`).

Gerechnet ist nur die heutige Rechtslage; die gerechneten Teile der §§ 11 bis 13 gelten so seit dem 1. Jänner 2016. Für frühere Tage gibt das Modul keine verlässliche Antwort.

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

* **„Auf Grund bestimmter Tatsachen anzunehmen“ ist eine Wertung (AP 209c, `vorgehen_wie_bisher`,
  `vorgehen_monoton_exakt`, `vorgehen_offen_beispiele`):** Ob für den Schulleiter auf Grund bestimmter Tatsachen anzunehmen ist,
  dass ein Schüler Suchtgift missbraucht (§ 13 Abs 1), ist eine Beurteilung des Gewichts der Tatsachen, kein Faktum. Sie steht im
  Modell auf `offen`, bis jemand sie entscheidet (früher `Bool := false`, also stillschweigend „kein Verdacht“, und damit
  `nichtGeregelt`). Bei offener Wertung ist das Ergebnis `Vorgehen.verdachtOffen`, nie `nichtGeregelt`: mit `ja` greift die
  Untersuchung oder die Verständigung, mit `nein` ordnet § 13 Abs 1 nichts an. Die Quellen `behoerde` und `kriminalpolizei`
  lesen die Wertung nicht (Abs 2a und 2b hängen am Anfangsverdacht auf Eigengebrauch, einer Tatsache des Anlasses).

**Annahmen:** Alle übrigen Wertungen (Bedarf, Notwendigkeit, Zumutbarkeit) sind Tatsachen-Parameter; das Modell nimmt keine
Begutachtung vor. Wer die Wertung „bestimmte Tatsachen für den Verdacht“ entscheidet (`ja` oder `nein`), nennt die Annahme dort, wo
er das Ergebnis liest (so `Faelle.JointAmSchulhof.jan_meldewege`).

## Nicht modelliert

* Wahl der Maßnahme und Kostenregel (§ 12 Abs 2 Satz 2 bis 4), Bestätigungen (§ 12 Abs 3),
  Datenschutz (§ 12 Abs 4), die Einrichtungen nach § 15, Zwangsmittel bei Weigerung.
* § 13 Abs 2 (Stellung, Bundesheer), § 13 Abs 3 und das Verfahren der Mitteilung nach § 24a, die
  Einleitung des Strafverfahrens, wenn mehr als Eigengebrauch vorliegt.
* Die Frage, ob nach der Meldung doch die Staatsanwaltschaft handelt: siehe `SMG.Ruecktritt`
  (§ 35 Abs 9 und § 38 Abs 1a sind nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 13 SMG | `eigengebrauch_keine_strafanzeige`, `schule_meldet_nur_bei_luecke`, `pflicht_braucht_alle_bedingungen`, `vorgehen_wie_bisher`, `vorgehen_exakt` (Missbrauchsverdacht als Wertung, Ausgang `verdachtOffen`)

namespace AustrianLawLean.SMG.Gesundheit

open AustrianLawLean.Grundlagen.Wertung (Wertung)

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
  /-- Schule: Verdacht auf Suchtgiftmissbrauch auf Grund bestimmter Tatsachen (§ 13 Abs 1). Eine Wertung (ob auf Grund bestimmter
      Tatsachen anzunehmen ist), kein Faktum; Voreinstellung offen. -/
  missbrauchVerdacht : Wertung := .offen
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
  /-- Schule: Ob auf Grund bestimmter Tatsachen anzunehmen ist, dass der Schüler Suchtgift missbraucht (§ 13 Abs 1), ist nicht
      entschieden (Wertung): Mit `ja` greift die Untersuchung oder die Verständigung, mit `nein` ordnet § 13 Abs 1 nichts an
      (`nichtGeregelt`). Weder „kein Verdacht“ noch „Untersuchung“. -/
  | verdachtOffen
  deriving DecidableEq, Repr

/-- § 13 Abs 1, 2a und 2b SMG. Schule: Bei verneintem Verdacht ordnet § 13 nichts an, bei offenem ist das Ergebnis `verdachtOffen`
    (nie `nichtGeregelt`), bei bejahtem entscheiden Sicherstellung und Verweigerung. -/
def vorgehen (a : Anlass) : Vorgehen :=
  match a.quelle with
  | .schule =>
      match a.missbrauchVerdacht with
      | .nein => .nichtGeregelt
      | .offen => .verdachtOffen
      | .ja =>
          if a.massnahmeNichtSichergestellt || a.verweigert then .mitteilungAnGesundheitsbehoerde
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
    (hv : a.missbrauchVerdacht = .ja)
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
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .ja }
      = .schulaerztlicheUntersuchung ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .ja,
               verweigert := true } = .mitteilungAnGesundheitsbehoerde ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .nein } = .nichtGeregelt ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false } = .verdachtOffen ∧
    vorgehen { quelle := .behoerde, eigengebrauchOhneVorteil := false } = .nichtGeregelt ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := false, minderjaehrig := true } = .personUndEltern ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := false, minderjaehrig := false } = .person ∧
    verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                   offenbarAussichtslos := true, minderjaehrig := false } = .niemand ∧
    Massnahme.psychosozial.ziffer = 5 := by
  decide

/-! ## Offene Wertung: Verdacht auf Grund bestimmter Tatsachen (§ 13 Abs 1) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `vorgehen` wie die frühere Bool-Fassung
    (`missbrauchVerdacht : Bool`, `ja` als `true`). -/
theorem vorgehen_wie_bisher (a : Anlass) (h : a.missbrauchVerdacht ≠ .offen) :
    vorgehen a =
      match a.quelle with
      | .schule =>
          if !decide (a.missbrauchVerdacht = .ja) then .nichtGeregelt
          else if a.massnahmeNichtSichergestellt || a.verweigert then .mitteilungAnGesundheitsbehoerde
          else .schulaerztlicheUntersuchung
      | .behoerde => if a.eigengebrauchOhneVorteil then .mitteilungAnGesundheitsbehoerde else .nichtGeregelt
      | .kriminalpolizei =>
          if a.eigengebrauchOhneVorteil then .mitteilungUndAbtretungsbericht else .nichtGeregelt := by
  unfold vorgehen
  cases hq : a.quelle <;> simp only
  cases hw : a.missbrauchVerdacht <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals simp

/-- **Satz (feststehend schlägt offen):** Die Quellen `behoerde` und `kriminalpolizei` lesen den Verdacht nicht: Ihr Vorgehen
    steht bei jeder Wertung fest, auch bei offener. -/
theorem vorgehen_andere_quellen_feststehend (a : Anlass) (w : Wertung) (h : a.quelle ≠ .schule) :
    vorgehen { a with missbrauchVerdacht := w } = vorgehen a := by
  unfold vorgehen
  cases hq : a.quelle <;> simp_all

/-- Der Anlass als Eingabe: `a'` verfeinert `a`, wenn es sich nur in der Wertung `missbrauchVerdacht` unterscheidet und diese
    verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Anlass :=
  ⟨fun a a' => ∃ w, a' = { a with missbrauchVerdacht := w } ∧ Wertung.Verfeinert a.missbrauchVerdacht w,
   fun a => a.missbrauchVerdacht ≠ .offen⟩

/-- Das Vorgehen als flacher Ergebnistyp mit dem Offen-Ausgang `Vorgehen.verdachtOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Vorgehen :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Vorgehen.verdachtOffen

/-- Die Wertung, an der `vorgehen` hängt: der Verdacht bei der Schule (Kleene-`und` mit der Tatsache „Quelle ist die Schule“), bei
    anderen Quellen `nein`. -/
def verdachtW (a : Anlass) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (a.quelle = .schule))) a.missbrauchVerdacht

/-- Hilfssatz: Die Wertung `verdachtW` ist monoton und exakt (aus den Kombinatoren: `Exakt.ofBool_und`, `exakt_wertung`,
    `Exakt.zerlegt`). -/
private theorem verdacht_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton verdachtW ∧ Grundlagen.WertungSchnittstelle.Exakt verdachtW := by
  have hfix : ∀ a a' : Anlass, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a a' →
      (fun c => Wertung.und (Wertung.ofBool (decide (a'.quelle = .schule))) c) =
      (fun c => Wertung.und (Wertung.ofBool (decide (a.quelle = .schule))) c) := by
    rintro a _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (a : Anlass) (c : Wertung) => Wertung.und (Wertung.ofBool (decide (a.quelle = .schule))) c)
      (r := fun (a : Anlass) => a.missbrauchVerdacht)
      (fun a c c' h => Wertung.und_mono (Wertung.verfeinert_refl _) h) hfix
      (by rintro a _ ⟨w, rfl, hw⟩; exact hw),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (a : Anlass) (c : Wertung) => Wertung.und (Wertung.ofBool (decide (a.quelle = .schule))) c)
      (r := fun (a : Anlass) => a.missbrauchVerdacht)
      (fun a => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun a c h => ⟨{ a with missbrauchVerdacht := c }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `vorgehen`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das Ergebnis:
    `verdachtOffen` darf sich entscheiden, Entschiedenes bleibt. Und das Ergebnis ist genau dann `verdachtOffen`, wenn zwei
    Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): mit `ja` ist es eine Untersuchung
    oder Verständigung, mit `nein` nie. Der Beweis folgt aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem vorgehen_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton vorgehen ∧ Grundlagen.WertungSchnittstelle.Exakt vorgehen := by
  obtain ⟨hm, he⟩ := verdacht_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Vorgehen.verdachtOffen verdachtW
    (fun a => if a.massnahmeNichtSichergestellt || a.verweigert then .mitteilungAnGesundheitsbehoerde
      else .schulaerztlicheUntersuchung)
    (fun a => vorgehen { a with missbrauchVerdacht := .nein })
    (fun a => by
      unfold vorgehen verdachtW
      cases hq : a.quelle <;> cases hw : a.missbrauchVerdacht <;> simp_all [Wertung.und, Wertung.ofBool])
    hm he (by rintro a _ ⟨w, rfl, _⟩; rfl) (by rintro a _ ⟨w, rfl, _⟩; rfl)
    (fun a => by split <;> simp)
    (fun a => by unfold vorgehen; cases a.quelle <;> simp <;> split <;> simp)
    (fun a h => by
      unfold verdachtW at h
      unfold vorgehen
      cases hq : a.quelle <;> cases hw : a.missbrauchVerdacht <;> simp_all [Wertung.und, Wertung.ofBool] <;> split <;> simp)

/-- **Satz (Monotonie, `vorgehen`):** Aus `vorgehen_monoton_exakt`. -/
theorem vorgehen_monoton : Grundlagen.WertungSchnittstelle.Monoton vorgehen := vorgehen_monoton_exakt.1

/-- **Satz (Exaktheit, `vorgehen`):** Aus `vorgehen_monoton_exakt`. -/
theorem vorgehen_exakt : Grundlagen.WertungSchnittstelle.Exakt vorgehen := vorgehen_monoton_exakt.2

/-- **Satz (Vollständigkeit, `vorgehen`, Schnittstelle):** Ist die Wertung entschieden, ist das Ergebnis nie `verdachtOffen`. -/
theorem vorgehen_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig vorgehen :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro a _ ha ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw ha])
    vorgehen_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Anlass` (`vorgehen_vollstaendig`). -/
example :
    let a : Anlass := { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden a ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (vorgehen a) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .nein } : Anlass) := by
    intro h; cases h
  exact ⟨h, vorgehen_vollstaendig _ h⟩

/-- **Beispiel (offene Wertung, AP 209c):** Bei der Voreinstellung (Verdacht offen) ist das Vorgehen der Schule weder
    „keine Regelung“ noch „Untersuchung“ (`verdachtOffen`), auch wenn die Eltern die Untersuchung verweigern. Mit `ja` greift
    Abs 1, mit `nein` ordnet § 13 Abs 1 nichts an. Behörde und Kriminalpolizei lesen die Wertung nicht. -/
theorem vorgehen_offen_beispiele :
    ({ quelle := .schule, eigengebrauchOhneVorteil := false } : Anlass).missbrauchVerdacht = .offen ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false } = .verdachtOffen ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, verweigert := true } = .verdachtOffen ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, verweigert := true, missbrauchVerdacht := .ja }
      = .mitteilungAnGesundheitsbehoerde ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, missbrauchVerdacht := .ja } = .schulaerztlicheUntersuchung ∧
    vorgehen { quelle := .schule, eigengebrauchOhneVorteil := false, verweigert := true, missbrauchVerdacht := .nein }
      = .nichtGeregelt ∧
    vorgehen { quelle := .behoerde, eigengebrauchOhneVorteil := true } = .mitteilungAnGesundheitsbehoerde ∧
    vorgehen { quelle := .behoerde, eigengebrauchOhneVorteil := false } = .nichtGeregelt ∧
    vorgehen { quelle := .kriminalpolizei, eigengebrauchOhneVorteil := true } = .mitteilungUndAbtretungsbericht := by
  decide

end AustrianLawLean.SMG.Gesundheit
