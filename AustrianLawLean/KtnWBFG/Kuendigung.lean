import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Wohnbauförderungsgesetz 2017: Kündigung und Fälligstellung des Förderungskredits (§§ 12, 13, 50 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 24. Dezember 2026: § 12 (`LKT40011832`) und
§ 13 (`LKT40011833`), beide seit 1. Jänner 2018 unverändert; § 50 (`LKT40019637`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 12 Abs 1:** „Im Kreditvertrag ist vorzusehen, dass der Förderungskredit unter Einhaltung einer Frist von mindestens sechs Monaten gekündigt
  wird, wenn der Kreditnehmer“ eine der Lagen der Z 1 bis 5 verwirklicht; Z 5 (Änderungen): „Nicht wesentlich sind Änderungen, die zu keiner
  Überschreitung der gesetzlich zulässigen Nutzfläche führen.“
* **§ 12 Abs 2 Z 1:** Kündigung, wenn die Räumlichkeiten „weder von dieser noch von nahestehenden Personen oder von Dienstnehmern zur
  Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig benützt werden und kein Antrag auf Vermietung gemäß § 33 gestellt und bewilligt
  wurde, es sei denn, dass die Nichtbenützung auf vorübergehende Abwesenheit infolge Krankheit oder Kur oder für maximal drei Jahre auf zwingende
  berufliche Gründe oder Unterrichtszwecke oder auf ein behördlich verfügtes Verbot der Nutzung der Räumlichkeiten zurückzuführen ist“.
* **§ 12 Abs 4:** Von der Kündigung nach Abs 2 Z 1 kann abgesehen werden, wenn (Z 1) die Wohnung „innerhalb der sechsmonatigen Kündigungsfrist
  an eine von der Gemeinde, in der das betreffende Wohnobjekt liegt, vorgeschlagene“ begünstigte Person „auf mindestens drei Jahre“ zu höchstens
  dem Kategoriemietzins A vermietet wird, oder (Z 2) sie „spätestens mit Ablauf der sechsmonatigen Kündigungsfrist selbst wieder nutzen“.
* **§ 13:** „Der Förderungskredit kann ohne vorangehende Kündigung sofort fällig gestellt werden, wenn über das Vermögen des Kreditnehmers ein
  Insolvenzverfahren eröffnet oder die Eröffnung eines solchen Verfahrens mangels Vermögen abgewiesen wird.“
* **§ 50 Abs 6 (Auszug):** das Gesetz ist „nur auf jene Vorhaben anzuwenden, deren Förderung nach dem in Abs. 1 genannten Zeitpunkt beantragt wurde“
  (Zeitpunkt nach Abs 1: 1. Jänner 2018).
* **§ 50 Abs 7 (Auszug):** Für den III. Abschnitt ist das Gesetz auf alle Bauvorhaben anzuwenden, „die im Wohnbauprogramm 2018 der Landesregierung
  und in den Wohnbauprogrammen der Landesregierung der Folgejahre ausgewiesen sind“; für Vorhaben aus früheren Programmen mit Antrag nach dem
  Zeitpunkt gelten die früheren Bestimmungen.

## Geltungsbeginn

Welches Recht gilt, hängt am Vorhaben (`Vorhaben`): Im III. Abschnitt (mehrgeschoßiger Wohnbau) entscheidet das Wohnbauprogramm (§ 50 Abs 7: ab dem
Programm 2018 dieses Gesetz, unabhängig vom Antragstag), sonst der Antragstag (§ 50 Abs 6). Sonst antwortet das Modell `none`. Der 1. Jänner 2018 selbst
ist Lesart (der Text sagt „nach“ dem Zeitpunkt, zu dem das Gesetz in Kraft tritt). Vorhaben nach dem IV. Abschnitt des K-WBFG 1997 mit Zusage der
Förderungsbereitschaft vor 2018 bleiben nach § 50 Abs 5 im alten Recht; als Antrag vor 2018 erfasst. `fristZulaessig` und `absehenZulaessig` nehmen kein Vorhaben und geben nur dieses Gesetz wieder.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` ‚Kärntner Wohnbauförderungsgesetz Kündigung Förderungskredit‘ (Justiz, Rechtssätze: kein
Treffer). Keine Entscheidung zu §§ 12 und 13 gefunden.

## Lesarten

* **Die Paragraphen regeln, was der Kreditvertrag vorsehen muss** („ist vorzusehen“); § 13 gibt eine Befugnis.
* **„für maximal drei Jahre“** (Abs 2 Z 1) steht nach dem Wort „oder“ vor „zwingende berufliche Gründe oder Unterrichtszwecke“; Krankheit und Kur
  haben keine Höchstdauer, die Abwesenheit muss aber „vorübergehende“ sein; berufliche Gründe und Unterricht zählen höchstens drei Jahre. Ob die drei Jahre auch das behördliche Nutzungsverbot begrenzen,
  lässt der Satzbau offen. Gegenlesart: „vorübergehende“ gilt für alle genannten Gründe; das Modell verlangt es nur bei Krankheit und Kur.
* **„Räumlichkeiten weder … noch … benützt“:** die Nutzung durch Eigentümer, Nahestehende oder Dienstnehmer genügt.

## Befunde

* **Die Abwendung ist ein Ermessen des Landes, keine Pflicht** (`ktn_absehen_ist_ermessen`): Auch bei rechtzeitiger Vermietung an einen von der Gemeinde
  Vorgeschlagenen „kann“ nur abgesehen werden.
* **Eine auf Dauer angelegte Abwesenheit ist auch bei Krankheit nicht entschuldigt; beruflich bedingte zählt höchstens drei Jahre** (`krankheit_nur_voruebergehend`, `beruf_drei_jahre`).

## Nicht modelliert

* § 12 Abs 3 und 5 (Verzinsung und Stundung; Höhe nach Richtlinien), die Verletzung des § 21 Abs 3 WFG 1984 über die Tatsache hinaus.
* Was „triftige Gründe“ und „wesentliche Änderungen“ über die Nutzflächen-Regel hinaus sind (Wertungen).
* Der Eigenmittelersatzkredit (§ 23 Abs 3: § 12 sinngemäß, zusätzliche Gründe der sofortigen Fälligstellung) und wer „nahestehend“ ist (§ 5).
* Das Recht der Vorhaben vor 2018 (K-WBFG 1997 und früher).
* @nicht-modelliert 20000312/p12/abs3: Verzinsung und Stundung bei Kündigung; Zinssätze nach Richtlinien.
* @nicht-modelliert 20000312/p12/abs5: Zinsen bei Absehen von der Kündigung; Höhe nach Richtlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 50 Abs 6 und 7 K-WBFG 2017 | `kuendigungsKlausel`, `krankheit_nur_voruebergehend`, `beruf_drei_jahre`

namespace AustrianLawLean.KtnWBFG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Antragstag gilt das Gesetz (§ 50 Abs 1 und 6). -/
def beginn : Datum := ⟨2018, 1, 1⟩

/-- Das Vorhaben, soweit es für die Anwendbarkeit des Gesetzes zählt (§ 50 Abs 6 und 7). -/
inductive Vorhaben where
  /-- III. Abschnitt: im Wohnbauprogramm dieses Jahres ausgewiesen (Abs 7). -/
  | abschnitt3 (wohnbauprogramm : Nat)
  /-- Alle anderen Vorhaben: Tag des Förderungsantrags (Abs 6). -/
  | andere (beantragtAm : Datum)
  deriving DecidableEq, Repr

/-- § 50 Abs 6 und 7: Gilt das K-WBFG 2017? -/
def anwendbar : Vorhaben → Bool
  | .abschnitt3 jahr => decide (2018 ≤ jahr)
  | .andere beantragtAm => !(Datum.lt beantragtAm beginn)

/-- Ergebnis: Muss der Vertrag die Kündigung (mindestens sechs Monate) vorsehen? -/
inductive Ergebnis where
  | kuendigung
  | absehenMoeglich
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- Warum die Räumlichkeiten nicht benützt werden. -/
inductive Abwesenheit where
  /-- Krankheit oder Kur; `voruebergehend` wie im Text. -/
  | krankheitOderKur (voruebergehend : Wertung)
  /-- Zwingende berufliche Gründe oder Unterrichtszwecke, seit so vielen angefangenen Monaten (36 Monate und ein Tag sind 37). -/
  | berufOderUnterricht (dauerMonate : Nat)
  /-- Behördlich verfügtes Nutzungsverbot, seit so vielen Monaten. -/
  | verbot (dauerMonate : Nat)
  /-- Kein genannter Grund. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Gründe des § 12 Abs 1 und 2. -/
inductive Grund where
  /-- Abs 1 Z 1: trotz schriftlicher Mahnung und Nachfrist nicht gezahlt, ohne triftige Gründe. -/
  | zahlung (schriftlichGemahnt nachfrist : Bool) (triftigeGruende : Wertung)
  /-- Abs 1 Z 2: Sicherstellung oder Bedingungen der Zusicherung nicht erfüllt. -/
  | auflagen
  /-- Abs 1 Z 3: nicht bestimmungsgemäß verwendet. -/
  | zweckwidrig
  /-- Abs 1 Z 4: Erhaltung unterlassen. -/
  | erhaltung
  /-- Abs 1 Z 5: ohne Zustimmung geändert; `widersprichtVertrag` oder wesentliche Änderung; unwesentlich, wenn die zulässige Nutzfläche nicht
      überschritten wird. -/
  | aenderung (zustimmung widersprichtVertrag : Bool) (wesentlich : Wertung) (nutzflaecheUeberschritten : Bool)
  /-- Abs 2 Z 1: keine regelmäßige Benützung zur Deckung des Wohnbedürfnisses. -/
  | nichtbenuetzung (benuetztVonBerechtigten : Bool) (vermietungBewilligt : Bool) (abwesenheit : Abwesenheit)
  /-- Abs 2 Z 2: § 21 Abs 3 WFG 1984 verletzt. -/
  | wfg1984Verletzung
  /-- Abs 2 Z 3: Kredit durch falsche oder unvollständige Angaben erschlichen. -/
  | erschlichen

/-- Wann ein Abwesenheitsgrund die Kündigung ausschließt: `ja`, `nein`, oder offen (Verbot über drei Jahre). -/
def entschuldigt : Abwesenheit → Wertung
  | .krankheitOderKur v => v
  | .berufOderUnterricht m => Wertung.ofBool (decide (m ≤ 36))
  | .verbot m => if m ≤ 36 then .ja else .offen
  | .keiner => .nein

private def ausWertung : Wertung → Ergebnis
  | .ja => .kuendigung
  | .nein => .keinGrund
  | .offen => .offen

/-- Die Tatbestände ohne Stichtag. -/
def tatbestand : Grund → Ergebnis
  | .zahlung m n triftig => ausWertung (Wertung.und (Wertung.ofBool (m && n)) (Wertung.nicht triftig))
  | .auflagen => .kuendigung
  | .zweckwidrig => .kuendigung
  | .erhaltung => .kuendigung
  | .aenderung zustimmung widerspricht wesentlich ueber =>
      ausWertung (Wertung.und (Wertung.ofBool (!zustimmung))
        (Wertung.oder (Wertung.ofBool widerspricht) (Wertung.und (Wertung.ofBool ueber) wesentlich)))
  | .nichtbenuetzung benuetzt vermietet abw =>
      ausWertung (Wertung.und (Wertung.ofBool (!benuetzt && !vermietet)) (Wertung.nicht (entschuldigt abw)))
  | .wfg1984Verletzung => .kuendigung
  | .erschlichen => .kuendigung

/-- § 12 Abs 1 und 2: Muss der Kreditvertrag für die Lage die Kündigung vorsehen? `none`, wenn das Gesetz für das Vorhaben nicht gilt.
    @key 20000312/p12/abs1
    @key 20000312/p12/abs2 -/
def kuendigungsKlausel (v : Vorhaben) (g : Grund) : Option Ergebnis :=
  if anwendbar v then some (tatbestand g) else none

/-- § 12 Abs 1 und 2: Ist eine vereinbarte Kündigungsfrist (Monate) zulässig? „mindestens sechs“.
    @key 20000312/p12/abs1/satz1 -/
def fristZulaessig (monate : Nat) : Bool := decide (6 ≤ monate)

/-- Die Tatsachen zu § 12 Abs 4. -/
structure Abwendung where
  /-- Z 1 erfasst nur „die Eigentumswohnung oder das Eigenheim“. -/
  eigentumswohnungOderEigenheim : Bool
  /-- Z 1: innerhalb der Kündigungsfrist an eine von der Gemeinde Vorgeschlagene vermietet. -/
  vermietetAnVorgeschlagene : Bool
  /-- Z 1: Mietdauer in Jahren. -/
  mietdauerJahre : Nat
  /-- Z 1: Mietpreis höchstens Kategoriemietzins A. -/
  preisBisKategorieA : Bool
  /-- Z 2: Eigennutzung (selbst oder Nahestehende) spätestens mit Ablauf der sechsmonatigen Frist. -/
  eigennutzungRechtzeitig : Bool

/-- § 12 Abs 4: Darf von der Kündigung nach Abs 2 Z 1 abgesehen werden?
    @key 20000312/p12/abs4 -/
def absehenZulaessig (a : Abwendung) : Bool :=
  (a.eigentumswohnungOderEigenheim && a.vermietetAnVorgeschlagene && decide (3 ≤ a.mietdauerJahre) && a.preisBisKategorieA) || a.eigennutzungRechtzeitig

/-- § 12 Abs 2 Z 1 mit Abs 4: Ergebnis nach dem Abwenden. -/
def nachAbwendung (v : Vorhaben) (abw : Abwesenheit) (a : Abwendung) : Option Ergebnis :=
  match kuendigungsKlausel v (.nichtbenuetzung false false abw) with
  | some .kuendigung => some (if absehenZulaessig a then .absehenMoeglich else .kuendigung)
  | e => e

/-- § 13: Darf sofort fällig gestellt werden? `none`, wenn das Gesetz für das Vorhaben nicht gilt.
    @key 20000312/p13 -/
def faelligstellungMoeglich (v : Vorhaben) (insolvenzEroeffnet mangelsVermoegenAbgewiesen : Bool) : Option Bool :=
  if anwendbar v then some (insolvenzEroeffnet || mangelsVermoegenAbgewiesen) else none

/-! ## Beispiele und Sätze -/

def antrag2020 : Vorhaben := .andere ⟨2020, 3, 2⟩

theorem krankheit_nur_voruebergehend :
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.krankheitOderKur .ja)) = some .keinGrund ∧
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.krankheitOderKur .nein)) = some .kuendigung := by decide

theorem beruf_drei_jahre :
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.berufOderUnterricht 36)) = some .keinGrund ∧
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.berufOderUnterricht 37)) = some .kuendigung ∧
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.verbot 36)) = some .keinGrund ∧
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false (.verbot 37)) = some .offen ∧
    kuendigungsKlausel antrag2020 (.nichtbenuetzung false false .keiner) = some .kuendigung := by decide

/-- Wer selbst oder durch Nahestehende oder Dienstnehmer nutzt oder bewilligt vermietet, verwirklicht Z 1 nicht. -/
theorem benuetzt_oder_vermietet (b v : Bool) (abw : Abwesenheit) (h : b = true ∨ v = true) :
    kuendigungsKlausel antrag2020 (.nichtbenuetzung b v abw) = some .keinGrund := by
  have h0 : anwendbar antrag2020 = true := by decide
  rcases h with h | h <;> subst h <;> simp [kuendigungsKlausel, h0, tatbestand, ausWertung, Wertung.ofBool, Wertung.und]

example : kuendigungsKlausel antrag2020 (.nichtbenuetzung false true .keiner) = some .keinGrund :=
  benuetzt_oder_vermietet false true .keiner (Or.inr rfl)

/-- Änderungen: innerhalb der zulässigen Nutzfläche sind sie nicht wesentlich; ohne Zustimmung vorgenommene, dem Vertrag widersprechende Änderungen zählen ohne Rücksicht auf die Wesentlichkeit. -/
theorem aenderungen :
    kuendigungsKlausel antrag2020 (.aenderung false false .ja false) = some .keinGrund ∧
    kuendigungsKlausel antrag2020 (.aenderung false false .ja true) = some .kuendigung ∧
    kuendigungsKlausel antrag2020 (.aenderung false false .offen true) = some .offen ∧
    kuendigungsKlausel antrag2020 (.aenderung false true .nein false) = some .kuendigung ∧
    kuendigungsKlausel antrag2020 (.aenderung true true .ja true) = some .keinGrund := by decide

theorem zahlung :
    kuendigungsKlausel antrag2020 (.zahlung true true .nein) = some .kuendigung ∧
    kuendigungsKlausel antrag2020 (.zahlung true true .ja) = some .keinGrund ∧
    kuendigungsKlausel antrag2020 (.zahlung true false .nein) = some .keinGrund := by decide

theorem frist_mindestens_sechs : fristZulaessig 6 = true ∧ fristZulaessig 5 = false := by decide

/-- Vermietung an die Vorgeschlagene: drei Jahre und Preisgrenze sind nötig; Eigennutzung genügt allein. -/
theorem ktn_absehen_ist_ermessen :
    nachAbwendung antrag2020 .keiner ⟨true, true, 3, true, false⟩ = some .absehenMoeglich ∧
    nachAbwendung antrag2020 .keiner ⟨true, true, 2, true, false⟩ = some .kuendigung ∧
    nachAbwendung antrag2020 .keiner ⟨true, true, 3, false, false⟩ = some .kuendigung ∧
    nachAbwendung antrag2020 .keiner ⟨false, false, 0, false, true⟩ = some .absehenMoeglich ∧
    nachAbwendung antrag2020 (.krankheitOderKur .ja) ⟨false, false, 0, false, false⟩ = some .keinGrund ∧
    nachAbwendung antrag2020 .keiner ⟨false, true, 3, true, false⟩ = some .kuendigung := by decide

theorem ktn_fassungsgrenze :
    kuendigungsKlausel (.andere ⟨2017, 12, 31⟩) .erschlichen = none ∧
    kuendigungsKlausel (.andere ⟨2018, 1, 1⟩) .erschlichen = some .kuendigung ∧
    kuendigungsKlausel (.abschnitt3 2017) .erschlichen = none ∧ kuendigungsKlausel (.abschnitt3 2018) .erschlichen = some .kuendigung ∧
    faelligstellungMoeglich (.andere ⟨2017, 12, 31⟩) true false = none ∧ faelligstellungMoeglich antrag2020 false true = some true ∧
    faelligstellungMoeglich antrag2020 false false = some false := by decide

end AustrianLawLean.KtnWBFG.Kuendigung
