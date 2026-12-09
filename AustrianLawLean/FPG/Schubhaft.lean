import AustrianLawLean.AVG.Fristen

/-!
# Schubhaft und gelinderes Mittel (§ 76, § 77 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 76 (`NOR40278254`) und § 77 (`NOR40278255`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen stammen aus dem Asyl- und
Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 76 Abs 1 FPG:** „Fremde können festgenommen und angehalten werden (Schubhaft), sofern der Zweck der Schubhaft nicht durch ein gelinderes Mittel (§ 77) erreicht werden kann.“
* **§ 76 Abs 1a FPG:** „Unmündige Minderjährige dürfen nicht in Schubhaft angehalten werden. Gegen mündige Minderjährige hat das Bundesamt gelindere Mittel (§ 77) anzuwenden, es sei denn, bestimmte Tatsachen rechtfertigen die Annahme, dass der Zweck der Schubhaft damit nicht erreicht werden kann, und sofern 1. sich im Fall begleiteter Minderjähriger ein Elternteil, ein Erziehungsberechtigter oder die primäre
  Betreuungsperson in Haft befindet, oder 2. dies zum Wohl des Kindes notwendig wäre, wie es im Bundesverfassungsgesetz über die Rechte von Kindern, BGBl. I Nr. 4/2011, vorgesehen ist.“
* **§ 76 Abs 2 FPG:** „Die Schubhaft darf nur angeordnet werden, wenn 1. dies zur Sicherung des Verfahrens über einen Antrag auf internationalen Schutz im Hinblick auf die Erlassung einer aufenthaltsbeendenden Maßnahme notwendig ist, sofern der Aufenthalt des Fremden die öffentliche Ordnung oder Sicherheit gemäß § 53 gefährdet, Fluchtgefahr vorliegt und die Schubhaft verhältnismäßig ist,
  2. dies zur Sicherung des Verfahrens zur Erlassung einer aufenthaltsbeendenden Maßnahme nach dem 8. Hauptstück oder der Abschiebung notwendig ist, sofern jeweils Fluchtgefahr vorliegt und die Schubhaft verhältnismäßig ist, oder 3. die Voraussetzungen des Art. 44 Abs. 2 der Asyl- und Migrationsmanagementverordnung vorliegen.“ Satz 4: „In den Fällen des § 40 Abs. 5 BFA-VG gilt Z 1 mit der Maßgabe,
  dass die Anordnung der Schubhaft eine vom Aufenthalt des Fremden ausgehende Gefährdung der öffentlichen Ordnung oder Sicherheit nicht voraussetzt.“
* **§ 76 Abs 3 FPG** (Satz 1, Einleitung des Satzes 2 und Z 1 gekürzt): „Eine Fluchtgefahr im Sinne des Abs. 2 Z 1 oder 2 […] liegt vor, wenn bestimmte Tatsachen die Annahme rechtfertigen, dass sich der Fremde dem Verfahren oder der Abschiebung entziehen wird oder dass der Fremde die Abschiebung wesentlich erschweren wird. Dabei ist insbesondere zu berücksichtigen, 1. ob der Fremde an dem Verfahren zur Erlassung einer
  aufenthaltsbeendenden Maßnahme mitwirkt oder die Rückkehr oder Abschiebung umgeht oder behindert; […] 9. der Grad der sozialen Verankerung in Österreich, insbesondere das Bestehen familiärer Beziehungen, das Ausüben einer legalen Erwerbstätigkeit beziehungsweise das Vorhandensein ausreichender Existenzmittel sowie die Existenz eines gesicherten Wohnsitzes.“
* **§ 76 Abs 4 FPG:** „Die Schubhaft ist schriftlich mit Bescheid anzuordnen; dieser ist gemäß § 57 AVG zu erlassen, es sei denn, der Fremde befände sich bei Einleitung des Verfahrens zu seiner Erlassung aus anderem Grund nicht bloß kurzfristig in Haft. Nicht vollstreckte Schubhaftbescheide gemäß § 57 AVG gelten 14 Tage nach ihrer Erlassung als widerrufen.“
* **§ 77 Abs 1 FPG:** „Das Bundesamt hat bei Vorliegen der in § 76 genannten Gründe gelindere Mittel anzuordnen, wenn es Grund zur Annahme hat, dass der Zweck der Schubhaft durch Anwendung des gelinderen Mittels erreicht werden kann.“
* **§ 77 Abs 2 FPG:** „Voraussetzung für die Anordnung gelinderer Mittel ist, dass der Fremde seiner erkennungsdienstlichen Behandlung zustimmt, es sei denn, diese wäre bereits aus dem Grunde des § 24 Abs. 1 Z 4 BFA-VG von Amts wegen erfolgt.“
* **§ 77 Abs 3 FPG:** „Gelindere Mittel sind insbesondere die Anordnung, 1. in vom Bundesamt bestimmten – […] – Räumen Unterkunft zu nehmen, 2. sich in periodischen Abständen bei einer Dienststelle einer Landespolizeidirektion zu melden oder 3. eine angemessene finanzielle Sicherheit beim Bundesamt zu hinterlegen.“
* **§ 77 Abs 4 FPG:** „Kommt der Fremde seinen Verpflichtungen nach Abs. 3 nicht nach oder leistet er ohne ausreichende Entschuldigung einer ihm zugegangenen Ladung zum Bundesamt, in der auf diese Konsequenz hingewiesen wurde, nicht Folge, ist die Schubhaft anzuordnen. Für die in der Unterkunft verbrachte Zeit gilt § 80 mit der Maßgabe, dass die Dauer der Zulässigkeit verdoppelt wird.“
* **§ 77 Abs 5 FPG** (Satz 2): „Soweit dies zur Abwicklung dieser Maßnahmen erforderlich ist, kann den Betroffenen aufgetragen werden, sich für insgesamt 72 Stunden nicht übersteigende Zeiträume an bestimmten Orten aufzuhalten.“
* **§ 77 Abs 6 FPG** (Satz 1): „Zur Erfüllung der Meldeverpflichtung gemäß Abs. 3 Z 2 hat sich der Fremde in periodischen, 24 Stunden nicht unterschreitenden Abständen bei einer zu bestimmenden Dienststelle einer Landespolizeidirektion zu melden.“
* **§ 77 Abs 8 FPG** (Satz 2): „Nicht vollstreckte Bescheide gemäß § 57 AVG gelten 14 Tage nach ihrer Erlassung als widerrufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §76" --gericht Vwgh --text` (die ersten zehn Rechtssätze).
* **VwGH Ra 2026/21/0026 (ECLI:AT:VWGH:2026:RA2026210026.L02, Stammrechtssatz):** „Die Frage, ob konkret von einem Sicherungsbedarf bzw. von Fluchtgefahr auszugehen ist, der nur durch Schubhaft und nicht auch durch gelindere Mittel begegnet werden könne, ist stets eine solche des Einzelfalles“. Das Modell: Fluchtgefahr, Sicherungsbedarf und die Erreichbarkeit des Zwecks sind Parameter.
* Mehrere Rechtssätze derselben Abfrage (etwa VwGH Ra 2025/21/0094 zu § 76 Abs 6 und § 40 Abs 5 BFA-VG) sprechen von Absätzen und Fällen, die der geltenden Fassung seit 12. Juni 2026 nicht ohne Weiteres entsprechen; sie werden hier nicht als Rechtssätze zur geltenden Fassung verwendet.

## Modellannahmen (Lesart)

* **Fluchtgefahr, Gefährdung, Verhältnismäßigkeit und Erreichbarkeit des Zwecks sind Parameter.** Die Ziffern 1 bis 9 des Abs 3 sind „insbesondere zu berücksichtigen“, also Kriterien einer Gesamtbetrachtung („bestimmte Tatsachen rechtfertigen die Annahme“); das Modell rechnet sie nicht aus. Es rechnet nur, welche Anordnung (Schubhaft, gelinderes Mittel, keine) folgt.
* **Alter als Dreiteilung.** Unmündig, mündig minderjährig, volljährig (`Alter`); die Altersgrenzen selbst (ABGB) sind nicht modelliert.
* **Das gelindere Mittel ist nur anordenbar, wenn der Fremde der erkennungsdienstlichen Behandlung zustimmt oder sie schon erfolgt ist (§ 77 Abs 2).** Ist die Zustimmung nicht da, gilt der Zweck als durch das gelindere Mittel nicht erreichbar (`gelindereMoeglich`; Lesart).
* **Schubhaft nach § 77 Abs 4** („ist die Schubhaft anzuordnen“) setzt ihrerseits die Voraussetzungen des § 76 voraus; das Modell prüft dort nur den Anlass (`verstossGegenGelinderes`).
* **Die 14 Tage des Abs 4 und des § 77 Abs 8** zählt das Modell ab dem Tag nach der Erlassung (Tag der Erlassung nicht mitgerechnet, § 32 Abs 1 AVG; Lesart); der Bescheid gilt mit Ablauf des 14. Tages als widerrufen (`vollstreckbarBis`).
* **Stunden.** 24 und 72 Stunden sind Zahlen (`meldeabstandZulaessig`, `aufenthaltspflichtZulaessig`), keine Zeitberechnung nach Tagen.

## Befunde

* **Unmündige Minderjährige kommen nie in Schubhaft (`unmuendig_nie_schubhaft`).** Mündige Minderjährige nur bei erfüllter Ausnahme (`muendig_nur_mit_ausnahme`).
* **Schubhaft braucht eine Grundlage und ist subsidiär (`schubhaft_braucht_grundlage`, `gelinderes_mittel_vor_schubhaft`):** Reicht das gelindere Mittel und kann es angeordnet werden, kommt es.
* **Ohne Fluchtgefahr keine Schubhaft außer nach Art 44 Abs 2 der Asyl- und Migrationsmanagementverordnung (`schubhaft_braucht_fluchtgefahr_oder_art44`).** Beim Verfahren über einen Antrag auf internationalen Schutz verlangt Z 1 zusätzlich eine Gefährdung nach § 53, außer in den Fällen des § 40 Abs 5 BFA-VG (`z1_braucht_gefaehrdung`).
* **Meldeabstand 24 Stunden, Aufenthaltsauftrag 72 Stunden (`meldeabstand_24`, `aufenthaltspflicht_72`).**
* **14 Tage (`bescheid_14_tage`):** Erlassen am 1. Dezember 2026, ist der nicht vollstreckte Bescheid bis zum 15. Dezember 2026 vollstreckbar.

## Nicht modelliert

* Der Katalog des Abs 3 Z 1 bis 9 im Einzelnen, Abs 2 Satz 2 (liegt schon eine aufrechte rechtskräftige Rückkehrentscheidung vor, § 59 Abs 3, steht das der Anwendung der Z 1 nicht entgegen; das Modell kennt keinen Parameter dafür, die Z 1 bleibt anwendbar), Abs 2a (Verhältnismäßigkeit und strafrechtliches Fehlverhalten), Abs 5 (Umwandlung in Schubhaft zur Sicherung der Abschiebung), Abs 6 (Antrag auf internationalen Schutz in Schubhaft), die Art 44 der Asyl- und Migrationsmanagementverordnung, die Bescheidform (Abs 4 Satz 1), die Hinterlegung der finanziellen Sicherheit (§ 77 Abs 3 Z 3, 7),
  die Befehls- und Zwangsgewalt (§ 77 Abs 5 Satz 1), die Haftbedingungen und die Anhaltung in der Unterkunft; die Höchstdauer siehe `FPG.SchubhaftDauer`, die gerichtliche Kontrolle `BFAVG.Schubhaftkontrolle`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Schubhaft

open AustrianLawLean.AVG.Fristen

/-- Das Alter im Sinn des § 76 Abs 1a. -/
inductive Alter where
  | unmuendig
  | muendigMinderjaehrig
  | volljaehrig
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Die Wertungen sind Parameter. -/
structure Sachverhalt where
  alter : Alter
  /-- Abs 2 Z 1: notwendig zur Sicherung des Verfahrens über einen Antrag auf internationalen Schutz im Hinblick auf eine aufenthaltsbeendende Maßnahme. -/
  sicherungAsylverfahren : Bool
  /-- Abs 2 Z 1: Der Aufenthalt gefährdet die öffentliche Ordnung oder Sicherheit gemäß § 53. -/
  gefaehrdung53 : Bool
  /-- Abs 2 Satz 4: ein Fall des § 40 Abs 5 BFA-VG (die Gefährdung ist keine Voraussetzung). -/
  fall40Abs5 : Bool
  /-- Abs 2 Z 2: notwendig zur Sicherung des Verfahrens zur Erlassung einer aufenthaltsbeendenden Maßnahme (8. Hauptstück) oder der Abschiebung. -/
  sicherungMassnahmeOderAbschiebung : Bool
  /-- Abs 2 Z 3: die Voraussetzungen des Art 44 Abs 2 der Asyl- und Migrationsmanagementverordnung. -/
  art44Abs2 : Bool
  /-- Abs 3: Fluchtgefahr (bestimmte Tatsachen rechtfertigen die Annahme; Prognose). -/
  fluchtgefahr : Bool
  /-- Abs 2: Die Schubhaft ist verhältnismäßig. -/
  verhaeltnismaessig : Bool
  /-- Abs 1 und § 77 Abs 1: Das Bundesamt hat Grund zur Annahme, dass der Zweck durch ein gelinderes Mittel erreicht werden kann. -/
  gelindereMittelReichen : Bool
  /-- § 77 Abs 2: Der Fremde stimmt der erkennungsdienstlichen Behandlung zu oder sie ist schon erfolgt. -/
  edBehandlung : Bool
  /-- Abs 1a Z 1 bei mündigen Minderjährigen: ein Elternteil, Erziehungsberechtigter oder die primäre Betreuungsperson ist in Haft (begleitete Minderjährige). -/
  elternInHaft : Bool
  /-- Abs 1a Z 2: Die Schubhaft ist zum Wohl des Kindes notwendig. -/
  kindeswohlNotwendig : Bool
  /-- Abs 1a: Bestimmte Tatsachen rechtfertigen die Annahme, dass der Zweck der Schubhaft mit gelinderen Mitteln nicht erreicht werden kann. -/
  zweckNurMitSchubhaft : Bool

/-- Warum nicht angeordnet wird. -/
inductive Hindernis where
  /-- Abs 1a Satz 1. -/
  | unmuendig
  /-- Abs 2: keine der Grundlagen der Z 1 bis 3. -/
  | keineGrundlage
  /-- Abs 1a Satz 2 und 3: mündiger Minderjähriger ohne erfüllte Ausnahme. -/
  | muendigOhneAusnahme
  deriving DecidableEq, Repr

/-- Die Anordnung. -/
inductive Ergebnis where
  | unzulaessig (grund : Hindernis)
  | gelindereMittel
  | schubhaft
  deriving DecidableEq, Repr

/-- Abs 2 Z 1 mit Satz 4: Sicherung des Asylverfahrens; Gefährdung nach § 53 außer in den Fällen des § 40 Abs 5 BFA-VG. -/
def z1 (s : Sachverhalt) : Bool :=
  s.sicherungAsylverfahren && (s.gefaehrdung53 || s.fall40Abs5) && s.fluchtgefahr && s.verhaeltnismaessig

/-- Abs 2 Z 2. -/
def z2 (s : Sachverhalt) : Bool := s.sicherungMassnahmeOderAbschiebung && s.fluchtgefahr && s.verhaeltnismaessig

/-- Abs 2 Z 3. -/
def z3 (s : Sachverhalt) : Bool := s.art44Abs2

/-- Eine Grundlage der Z 1 bis 3 liegt vor. -/
def grundlage (s : Sachverhalt) : Bool := z1 s || z2 s || z3 s

/-- § 77 Abs 1 und 2: Das gelindere Mittel reicht und ist anordenbar. -/
def gelindereMoeglich (s : Sachverhalt) : Bool := s.gelindereMittelReichen && s.edBehandlung

/-- Abs 1a: Ausnahme beim mündigen Minderjährigen: Zweck nur mit Schubhaft, und Elternteil in Haft oder Kindeswohl. -/
def ausnahmeMuendig (s : Sachverhalt) : Bool := s.zweckNurMitSchubhaft && (s.elternInHaft || s.kindeswohlNotwendig)

/-- Abs 1, Abs 1a, Abs 2 und § 77 Abs 1 zusammen. -/
def ergebnis (s : Sachverhalt) : Ergebnis :=
  if s.alter = .unmuendig then .unzulaessig .unmuendig
  else if grundlage s = false then .unzulaessig .keineGrundlage
  else if gelindereMoeglich s then .gelindereMittel
  else if s.alter = .muendigMinderjaehrig && !ausnahmeMuendig s then .unzulaessig .muendigOhneAusnahme
  else .schubhaft

/-- § 76 Abs 1a Satz 1: Unmündige kommen nie in Schubhaft. -/
theorem unmuendig_nie_schubhaft (s : Sachverhalt) (h : s.alter = .unmuendig) : ergebnis s ≠ .schubhaft := by
  simp [ergebnis, h]

/-- Abs 1a Satz 2 und 3: Ein mündiger Minderjähriger kommt nur in Schubhaft, wenn die Ausnahme erfüllt ist. -/
theorem muendig_nur_mit_ausnahme (s : Sachverhalt) (h : s.alter = .muendigMinderjaehrig) (hs : ergebnis s = .schubhaft) :
    ausnahmeMuendig s = true := by
  unfold ergebnis at hs
  simp only [h] at hs
  (repeat' split at hs) <;> simp_all

/-- Abs 2: Schubhaft braucht eine Grundlage. -/
theorem schubhaft_braucht_grundlage (s : Sachverhalt) (h : ergebnis s = .schubhaft) : grundlage s = true := by
  unfold ergebnis at h
  (repeat' split at h) <;> simp_all

/-- Abs 2 Z 1 und 2: Ohne Fluchtgefahr keine Schubhaft, außer nach Art 44 Abs 2 der Asyl- und Migrationsmanagementverordnung. -/
theorem schubhaft_braucht_fluchtgefahr_oder_art44 (s : Sachverhalt) (h : ergebnis s = .schubhaft) :
    s.fluchtgefahr = true ∨ s.art44Abs2 = true := by
  have hg := schubhaft_braucht_grundlage s h
  unfold grundlage z1 z2 z3 at hg
  cases a : s.fluchtgefahr <;> cases b : s.art44Abs2 <;> simp_all

/-- Abs 2 Z 1 und Satz 4: Zur Sicherung des Asylverfahrens braucht die Schubhaft die Gefährdung nach § 53, außer in den Fällen des § 40 Abs 5 BFA-VG. -/
theorem z1_braucht_gefaehrdung (s : Sachverhalt) (h : z1 s = true) : s.gefaehrdung53 = true ∨ s.fall40Abs5 = true := by
  unfold z1 at h
  cases a : s.gefaehrdung53 <;> cases b : s.fall40Abs5 <;> simp_all

/-- Subsidiarität: Reicht ein gelinderes Mittel und kann es angeordnet werden, wird es angeordnet (außer unmündig oder ohne Grundlage). -/
theorem gelinderes_mittel_vor_schubhaft (s : Sachverhalt) (hg : grundlage s = true) (hm : gelindereMoeglich s = true)
    (ha : s.alter ≠ .unmuendig) : ergebnis s = .gelindereMittel := by
  simp [ergebnis, hg, hm, ha]

/-- Ohne die Zustimmung zur erkennungsdienstlichen Behandlung kann das gelindere Mittel nicht angeordnet werden (§ 77 Abs 2). -/
theorem ohne_ed_kein_gelinderes (s : Sachverhalt) (h : s.edBehandlung = false) : ergebnis s ≠ .gelindereMittel := by
  intro he
  unfold ergebnis at he
  (repeat' split at he) <;> simp_all [gelindereMoeglich]

/-! ## § 77 Abs 4: Verstoß gegen das gelindere Mittel -/

/-- § 77 Abs 4: Schubhaft ist anzuordnen, wenn eine Verpflichtung nach Abs 3 nicht erfüllt wird oder eine Ladung ohne ausreichende Entschuldigung nicht befolgt wird, in der auf diese Konsequenz hingewiesen wurde. -/
def verstossGegenGelinderes (verpflichtungNichtErfuellt ladungNichtBefolgt entschuldigt hinweisAufFolge : Bool) : Bool :=
  verpflichtungNichtErfuellt || (ladungNichtBefolgt && !entschuldigt && hinweisAufFolge)

/-- Ohne Hinweis auf die Folge reicht das Nichtbefolgen der Ladung nicht. -/
theorem ladung_ohne_hinweis_kein_verstoss : verstossGegenGelinderes false true false false = false := by decide

/-- Die Nichterfüllung einer Verpflichtung nach Abs 3 genügt immer. -/
theorem verpflichtung_genuegt (l e h : Bool) : verstossGegenGelinderes true l e h = true := by
  simp [verstossGegenGelinderes]

/-! ## Zahlen: Meldeabstand, Aufenthaltsauftrag, Bescheid -/

/-- § 77 Abs 6: Meldeabstände von nicht weniger als 24 Stunden. -/
def meldeabstandZulaessig (stunden : Nat) : Bool := decide (24 ≤ stunden)

/-- § 77 Abs 5: Aufenthaltsaufträge für insgesamt höchstens 72 Stunden. -/
def aufenthaltspflichtZulaessig (stundenGesamt : Nat) : Bool := decide (stundenGesamt ≤ 72)

theorem meldeabstand_24 : meldeabstandZulaessig 23 = false ∧ meldeabstandZulaessig 24 = true := by decide

theorem aufenthaltspflicht_72 : aufenthaltspflichtZulaessig 72 = true ∧ aufenthaltspflichtZulaessig 73 = false := by decide

/-- § 76 Abs 4 und § 77 Abs 8: Ein nicht vollstreckter Bescheid nach § 57 AVG gilt 14 Tage nach der Erlassung als widerrufen: Er ist bis zum Ablauf des 14. Tages nach dem Erlassungstag vollstreckbar (Lesart, Erlassungstag nicht mitgezählt). -/
def vollstreckbarBis (erlassung : Tag) : Tag := erlassung + 14

theorem bescheid_14_tage : vollstreckbarBis (tagNr 2026 12 1) = tagNr 2026 12 15 := by decide

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

def leer : Sachverhalt :=
  ⟨.volljaehrig, false, false, false, true, false, true, true, false, false, false, false, false⟩

example : ergebnis leer = .schubhaft := by decide
example : ergebnis { leer with gelindereMittelReichen := true, edBehandlung := true } = .gelindereMittel := by decide
example : ergebnis { leer with gelindereMittelReichen := true, edBehandlung := false } = .schubhaft := by decide
example : ergebnis { leer with alter := .unmuendig } = .unzulaessig .unmuendig := by decide
example : ergebnis { leer with fluchtgefahr := false } = .unzulaessig .keineGrundlage := by decide
example : ergebnis { leer with alter := .muendigMinderjaehrig } = .unzulaessig .muendigOhneAusnahme := by decide
example : ergebnis { leer with alter := .muendigMinderjaehrig, zweckNurMitSchubhaft := true, kindeswohlNotwendig := true } = .schubhaft := by decide
/-- Art 44 Abs 2 trägt die Schubhaft auch ohne Fluchtgefahr. -/
example : ergebnis { leer with fluchtgefahr := false, art44Abs2 := true } = .schubhaft := by decide
/-- Z 1 ohne Gefährdung, außer in den Fällen des § 40 Abs 5 BFA-VG. -/
example : ergebnis { leer with sicherungMassnahmeOderAbschiebung := false, sicherungAsylverfahren := true } = .unzulaessig .keineGrundlage := by decide
example : ergebnis { leer with sicherungMassnahmeOderAbschiebung := false, sicherungAsylverfahren := true, fall40Abs5 := true } = .schubhaft := by decide

end AustrianLawLean.FPG.Schubhaft
