import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Dienstzeit, Höchstgrenzen, Ruhepausen und Mehrdienstleistung (§§ 48, 48a, 48b, 49, 50 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 48 (`NOR40274164`), § 48a (`NOR40145313`), § 48b (`NOR12112452`), § 49 (`NOR40250341`), § 50 (`NOR12112458`). Alle fünf lauten in der
Fassung vom 2. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Die Abgeltung nach „besoldungsrechtlichen
Vorschriften“ (GehG 1956) wird nicht gerechnet (AP 133).

Zitate:
* **§ 48 Abs 2 BDG:** „Die regelmäßige Wochendienstzeit des Beamten beträgt 40 Stunden. Sie kann in den einzelnen Wochen über- oder
  unterschritten werden, hat aber im Kalenderjahr im Durchschnitt 40 Stunden je Woche zu betragen.“
* **§ 48a Abs 1 BDG:** „Die Tagesdienstzeit darf 13 Stunden nicht überschreiten.“
* **§ 48a Abs 2 BDG:** „Von der Höchstgrenze gemäß Abs. 1 kann bei Tätigkeiten abgewichen werden, 1. die an außerhalb des Dienstortes
  gelegenen Orten zu verrichten sind oder 2. die notwendig sind, um die Kontinuität des Dienstes oder der Produktion zu
  gewährleisten, insbesondere a) zur Betreuung oder Beaufsichtigung von Personen in Heimen oder Justizanstalten, […] oder 3. im
  Falle eines vorhersehbaren übermäßigen Arbeitsanfalles in land- und forstwirtschaftlichen Betrieben des Bundes, wenn dem
  betroffenen Beamten innerhalb der nächsten 14 Kalendertage eine Ruhezeit verlängert wird. Die Ruhezeit ist um das Ausmaß zu
  verlängern, um das der verlängerte Dienst 13 Stunden überstiegen hat.“
* **§ 48a Abs 3 BDG:** „Die Wochendienstzeit darf innerhalb eines Durchrechnungszeitraumes von 17 Wochen im Durchschnitt 48 Stunden
  nicht überschreiten. Bei der Ermittlung der zulässigen Wochendienstzeit bleiben Zeiten, in denen der Beamte vom Dienst befreit,
  enthoben oder gerechtfertigt vom Dienst abwesend ist, außer Betracht.“
* **§ 48a Abs 4 Satz 1 und 2 BDG:** „Über die Höchstgrenze gemäß Abs. 3 hinaus sind längere Dienstzeiten nur mit Zustimmung des
  Beamten zulässig. Dem Beamten, der nicht bereit ist, längere Dienste zu leisten, dürfen daraus keine Nachteile entstehen.“
* **§ 48a Abs 5 BDG:** „Bei Eintritt außergewöhnlicher Ereignisse oder nicht vorhersehbarer Umstände sind von Abs. 1 abweichende
  Anordnungen soweit zulässig, als dies im Interesse des Schutzes der Gesundheit und des Lebens von Menschen, der Aufrechterhaltung
  der öffentlichen Ordnung und Sicherheit oder zur Abwehr eines unverhältnismäßigen wirtschaftlichen Schadens geboten erscheint, um
  die Gefährdung abzuwenden oder zu beseitigen.“
* **§ 48b BDG:** „Beträgt die Gesamtdauer der Tagesdienstzeit mehr als sechs Stunden, so ist eine Ruhepause von einer halben Stunde
  einzuräumen. Wenn es im Interesse der Bediensteten der Dienststelle gelegen oder dienstlich notwendig ist, können anstelle einer
  halbstündigen Ruhepause zwei Ruhepausen von je einer Viertelstunde oder drei Ruhepausen von je zehn Minuten eingeräumt werden.“
* **§ 49 Abs 1 BDG:** „Der Beamte hat auf Anordnung über die im Dienstplan vorgeschriebenen Dienststunden hinaus Dienst zu versehen
  (Mehrdienstleistung). Den auf Anordnung erbrachten Mehrdienstleistungen sind Mehrdienstleistungen gleichzuhalten, wenn 1. der
  Beamte einen zur Anordnung der Mehrdienstleistung Befugten nicht erreichen konnte, 2. die Mehrdienstleistung zur Abwehr eines
  Schadens unverzüglich notwendig war, 3. die Notwendigkeit der Mehrdienstleistung nicht auf Umstände zurückgeht, die von dem
  Beamten, der die Mehrdienstleistung erbracht hat, hätten vermieden werden können, und 4. der Beamte diese Mehrdienstleistung
  spätestens innerhalb einer Woche nach der Erbringung schriftlich meldet; ist der Beamte durch ein unvorhergesehenes oder
  unabwendbares Ereignis ohne sein Verschulden verhindert, diese Frist einzuhalten, so verlängert sie sich um die Dauer der
  Verhinderung.“
* **§ 49 Abs 2 BDG:** „An Werktagen erbrachte Mehrdienstleistungen (ausgenommen jene nach § 47a Z 2 lit. b) sind nach Möglichkeit im
  selben Kalendervierteljahr im Verhältnis 1 : 1 in Freizeit auszugleichen. […] Mehrdienstleistungen an Sonn- und Feiertagen sind
  nicht durch Freizeit auszugleichen.“
* **§ 49 Abs 3 BDG:** „Mehrdienstleistungen an Werktagen, die im betreffenden Kalendervierteljahr nicht durch Freizeit ausgeglichen
  sind, gelten mit Ablauf des Kalendervierteljahres als Überstunden. Mehrdienstleistungen an Sonn- und Feiertagen gelten in jedem
  Fall als Überstunden und sind nach besoldungsrechtlichen Vorschriften abzugelten.“
* **§ 49 Abs 4 BDG:** „Werktagsüberstunden sind je nach Anordnung 1. im Verhältnis 1 : 1,5 in Freizeit auszugleichen oder 2. nach
  besoldungsrechtlichen Vorschriften abzugelten oder 3. im Verhältnis 1 : 1 in Freizeit auszugleichen und zusätzlich nach
  besoldungsrechtlichen Vorschriften abzugelten.“
* **§ 49 Abs 6 BDG:** „Dem Beamten ist bis zum Ende des auf das Kalendervierteljahr folgenden Kalendermonats mitzuteilen, auf welche
  Werktagsüberstunden welche Abgeltungsart des Abs. 4 angewendet wird.“
* **§ 49 Abs 8 BDG:** „Ein Freizeitausgleich für Werktagsüberstunden ist bis zum Ende des sechsten auf das Kalendervierteljahr der
  Leistung folgenden Monats zulässig.“
* **§ 49 Abs 9 BDG:** „Folgende Zeiten gelten jedenfalls nicht als Überstunden: 1. Zeiten einer vom Beamten angestrebten
  Einarbeitung von Dienstzeit (zB im Fall eines Diensttausches oder einer sonstigen angestrebten Verlegung der Zeit der
  Dienstleistung) und 2. Zeitguthaben aus der gleitenden Dienstzeit, soweit sie die im Gleitzeitdienstplan festgelegte Obergrenze
  für jeweils in den Folgezeitraum übertragbare Zeitguthaben nicht übersteigen. Diese Zeiten sind, soweit dies nicht bereits
  erfolgt ist, ausschließlich im Verhältnis 1 : 1 in Freizeit abzugelten.“
* **§ 50 Abs 3 Satz 2 BDG:** „Rufbereitschaft gilt nicht als Dienstzeit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §49" --gericht Vwgh --text` (176 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2025/12/0101 (ECLI:AT:VWGH:2026:RA2025120101.L02, Stammrechtssatz):** Der Gesetzgeber ist bei nicht ausdrücklich
  angeordneten Mehrdienstleistungen „äußerst restriktiv“. Selbst Mehrdienstleistungen, die zur Abwehr eines Schadens unverzüglich
  notwendig waren, sind nicht als schlüssig angeordnet anzusehen, sondern begründen nur bei kumulativem Vorliegen der Z 1, 3 und 4
  einen Anspruch. Das Modell verlangt für die Gleichhaltung alle vier Ziffern zugleich (`gleichhaltung_alle_vier`).
* **VwGH Ra 2025/12/0101 (ECLI:AT:VWGH:2026:RA2025120101.L01):** Zu § 44 Stmk. DBR 2003 (dort als Entsprechung von § 49 Abs 1 BDG bezeichnet): Eine Anordnung von Überstunden kann auch konkludent erfolgen, wenn sie auf
  Arbeiten eines bestimmten Ausmaßes in einem bestimmten Zeitraum gerichtet war und von vornherein feststand, dass die Erfüllung
  Überstunden unumgänglich macht; es gilt ein strenger Maßstab. Im Modell ist `angeordnet` ein Parameter, die Auslegung
  bleibt beim Aufrufer.
* **VwGH Ra 2023/12/0056 (ECLI:AT:VWGH:2025:RA2023120056.L06):** Gesetzlich zwingende Rechtspositionen können durch eine
  Betriebsvereinbarung nicht verschlechtert werden. Das Modell kennt nur die gesetzlichen Werte.

## Befunde

* **Gleichhaltung nur mit allen vier Merkmalen (`gleichhaltung_alle_vier`):** Eine nicht angeordnete Mehrdienstleistung ist der angeordneten nur
  dann gleichzuhalten, wenn alle vier Voraussetzungen des Abs 1 zusammen vorliegen, einschließlich der schriftlichen Meldung innerhalb
  einer Woche (verlängert um die Dauer einer unverschuldeten Verhinderung).
* **Quartalsende (`werktag_nicht_ausgeglichen_wird_ueberstunde`):** Eine Werktags-Mehrdienstleistung, die im Quartal nicht in Freizeit
  ausgeglichen wurde, wird mit Ablauf des Quartals zur Überstunde; an Sonn- und Feiertagen ist sie es sofort (`sonntag_immer_ueberstunde`).
* **Ausgleich 1 : 1,5 (`freizeit_mindestens_anderthalbfach`):** Bei Freizeitausgleich nach Abs 4 Z 1 sind es 1,5 Minuten je Minute; bei
  ungerader Minutenzahl wird aufgerundet (Lesart, siehe unten).
* **Höchstgrenzen (`tagesdienstzeit_ueber_13_ohne_ausnahme_unzulaessig`):** Über 13 Stunden täglich nur im Rahmen der Ausnahmen des Abs 2 oder Abs 5 (bei Abs 2 nur,
  wenn eine Ruhezeit binnen 14 Tagen verlängert wird); im Schnitt über 48 Stunden
  in 17 Wochen nur mit Zustimmung des Beamten (`mehr_als_48_nur_mit_zustimmung`).
* **Ruhepause (`ruhepause_ab_sechs_stunden`):** Bei mehr als sechs Stunden Tagesdienstzeit ist eine Ruhepause nötig; genau sechs Stunden genügen nicht.
* **Rufbereitschaft (`rufbereitschaft_keine_dienstzeit`):** Rufbereitschaft zählt nicht als Dienstzeit. Für die übrigen Bereitschaftsformen sagt § 50 das nicht.

**Annahmen und Lesarten:**
* Zeiten in Minuten. Der Durchschnitt über die 17 Wochen wird exakt verglichen (Gesamtminuten gegen 2880 je berücksichtigter Woche), ohne
  Rundung. Wochen mit Befreiung, Enthebung oder gerechtfertigter Abwesenheit scheiden nach Abs 3 Satz 2 aus; das Modell bekommt nur die
  verbleibende Wochenzahl. Offen ist, ob eine nur teilweise abwesende Woche ganz oder anteilig außer Betracht bleibt. **Issue-Kandidat.**
* „Innerhalb einer Woche nach der Erbringung“ (Abs 1 Z 4) wird als 7 Tage nach dem Tag der Erbringung gerechnet, verlängert um die Tage der
  Verhinderung. Anlehnung an die Fristberechnung des AVG ist nicht ausdrücklich geregelt. **Issue-Kandidat.**
* Beim Ausgleich 1 : 1,5 wird bei ungeraden Minuten aufgerundet; das Gesetz sagt nichts zur Rundung. **Issue-Kandidat.**
* Mitteilungsfrist (Abs 6) und Ausgleichsfrist (Abs 8) enden mit dem letzten Tag des jeweiligen Kalendermonats.
* Die Beschränkung „nach Möglichkeit“ im selben Quartal (Abs 2) ist Verwaltungsermessen. Die Reihenfolge, Mehrdienstleistungen außerhalb der
  Nachtzeit vor denen in der Nachtzeit auszugleichen (Abs 2 Satz 2), ist ein Gebot, aber nicht modelliert (die Minuten sind nicht nach Tageszeit unterteilt).
* Fristen enden nach dem Modell auch an Samstagen, Sonntagen und Feiertagen; die Verschiebung nach § 33 Abs 2 AVG wird nicht angewendet.

## Nicht modelliert

* Die Gestaltung der Dienstpläne (Normaldienstplan, Gleitzeitrahmen, Blockzeit) und der Inhalt der Verordnung zum verlängerten Dienstplan.
* Die Abgeltung der Überstunden nach GehG 1956 (AP 133).
* Die Tätigkeiten des § 48a Abs 2 Z 2 lit a bis e im Einzelnen (das Modell kennt `taetigkeitAbs2` als einen Parameter).
* Ob die Höchstgrenzen für eine Person überhaupt gelten, entscheidet § 48f (Modul `Ruhezeit`).

@nicht-modelliert p48/abs2/satz3: Vorgabe an den Dienstplan (Ausmaß der Über- und Unterschreitung); die Zahl steht im Dienstplan
@nicht-modelliert p48/abs2a/satz1: Gestaltungsvorgabe für den Dienstplan (möglichst gleichmäßig) mit Abwägung; keine Zahl
@nicht-modelliert p48/abs2a/satz2: Ermessen zur unregelmäßigen Verteilung unter Vorbehalt öffentlicher Interessen
@nicht-modelliert p48/abs3/satz1: Pflicht zur Einführung der Gleitzeit unter Vorbehalt wichtiger Interessen; Organisationsakt ohne Anspruch der einzelnen Person
@nicht-modelliert p48/abs3/satz2: Begriffsbestimmung der gleitenden Dienstzeit; Beginn und Ende im Gleitzeitrahmen bestimmt die Person selbst
@nicht-modelliert p48/abs3/satz3: Ermessen zur Festlegung einer Blockzeit; die Zeiten stehen im Dienstplan
@nicht-modelliert p48/abs3/satz4: Berechnungsbasis bei Abwesenheit (fiktiver Normaldienstplan); die Zeiten stehen im Dienstplan
@nicht-modelliert p48/abs3/satz7: Einleitung der Angaben des Gleitzeitdienstplans
@nicht-modelliert p48/abs3/z1: Inhalt des Gleitzeitdienstplans (Rahmen und fiktiver Plan); keine gesetzliche Zahl
@nicht-modelliert p48/abs3/z2: Inhalt des Gleitzeitdienstplans (Blockzeit); keine gesetzliche Zahl
@nicht-modelliert p48/abs3/s1: Schlusswort der Aufzählung („festzulegen“)
@nicht-modelliert p48/abs4/satz1: Pflicht zur Erstellung eines Schicht- oder Wechseldienstplans; Organisationsakt
@nicht-modelliert p48/abs6/satz1: Verordnungsermächtigung für den verlängerten Dienstplan (die Verordnung liefert die Zahl)
@nicht-modelliert p48a/abs4/satz3: Pflicht der Dienststellenleitung zu Listen; ohne Wirkung auf die Zulässigkeit
@nicht-modelliert p48a/abs4/satz4: Vorlage der Listen an die Dienstbehörde; ohne Wirkung auf die Zulässigkeit

@nicht-modelliert p48/abs1/satz2: Pflicht zur automationsunterstützten Zeiterfassung, soweit nicht wichtige dienstliche Interessen entgegenstehen; Abwägung im Einzelfall
@nicht-modelliert p48/abs2a/satz3: Dienstfreiheit an Sonntagen, Feiertagen und Samstagen, soweit nicht zwingende dienstliche oder öffentliche Interessen entgegenstehen; Abwägung im Einzelfall

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 48a, 48b, 49, 50 BDG (Dienstzeit, Höchstgrenzen, Ruhepause, Mehrdienstleistung, Rufbereitschaft), VwGH Ra 2025/12/0101, Ra 2023/12/0056 | `tagesdienstzeit_ueber_13_ohne_ausnahme_unzulaessig`, `mehr_als_48_nur_mit_zustimmung`, `ruhepause_ab_sechs_stunden`, `gleichhaltung_alle_vier`, `werktag_nicht_ausgeglichen_wird_ueberstunde`, `sonntag_immer_ueberstunde`, `freizeit_mindestens_anderthalbfach`, `rufbereitschaft_keine_dienstzeit`

namespace AustrianLawLean.BDG.Dienstzeit

open AustrianLawLean.Grundlagen

/-! ## Regelmäßige Wochendienstzeit (§ 48 Abs 2 BDG) -/

/-- Regelmäßige Wochendienstzeit in Minuten: 40 Stunden (§ 48 Abs 2).
    @key p48/abs2/satz1 -/
def wochendienstzeitMinuten : Nat := 40 * 60

/-- Saldo gegenüber dem Soll im Kalenderjahr. -/
inductive Jahressaldo where
  /-- Mehr als das Soll erbracht (Minuten). -/
  | guthaben (minuten : Nat)
  /-- Genau das Soll erbracht. -/
  | ausgeglichen
  /-- Weniger als das Soll erbracht (Minuten). -/
  | schuld (minuten : Nat)
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Im Kalenderjahr hat die Wochendienstzeit im Durchschnitt 40 Stunden zu betragen. `ist` sind die erbrachten Minuten,
    `wochen` die Wochen des Jahres, auf die das Soll anzuwenden ist (z. B. nach Abzug von Zeiten mit Herabsetzung). Gleitzeit und Schichtdienst haben dasselbe Jahresmittel.
    @key p48/abs2/satz2 @key p48/abs3/satz5 @key p48/abs4/satz2 -/
def jahressaldo (ist wochen : Nat) : Jahressaldo :=
  let soll := wochendienstzeitMinuten * wochen
  if ist > soll then .guthaben (ist - soll)
  else if ist = soll then .ausgeglichen
  else .schuld (soll - ist)

example :
    jahressaldo 120000 50 = .ausgeglichen ∧ jahressaldo 120500 50 = .guthaben 500 ∧ jahressaldo 119900 50 = .schuld 100 := by
  decide

/-! ## Höchstgrenzen (§ 48a BDG) -/

/-- Höchste Tagesdienstzeit in Minuten: 13 Stunden (§ 48a Abs 1). -/
def hoechstTagesdienstzeit : Nat := 13 * 60

/-- Ergebnis der Prüfung der Tagesdienstzeit. -/
inductive Tagespruefung where
  /-- Innerhalb der Höchstgrenze. -/
  | innerhalbGrenze
  /-- Über 13 Stunden, aber durch eine Ausnahme gedeckt (Abs 2 oder Abs 5). -/
  | ueberschrittenAberZulaessig
  /-- Über 13 Stunden ohne Ausnahme: unzulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 48a Abs 1, 2 und 5 BDG: `taetigkeitAbs2` heißt, dass eine Tätigkeit nach Abs 2 Z 1 bis 3 vorliegt. Der Schlussteil („wenn dem
    betroffenen Beamten innerhalb der nächsten 14 Kalendertage eine Ruhezeit verlängert wird“) steht nach der Aufzählung und gilt
    deshalb für alle drei Ziffern (`ruhezeitVerlaengert`). `ausnahmeAbs5`: außergewöhnliche Ereignisse oder nicht vorhersehbare Umstände
    gebieten die Abweichung. Ob § 48a für die Person gilt, entscheidet § 48f (`Ruhezeit.schutzgeltung`).
    @key p48a/abs1 @key p48a/abs2/satz1 @key p48a/abs2/z1 @key p48a/abs2/z2/satz1 @key p48a/abs2/z2/lita @key p48a/abs2/z2/litb
    @key p48a/abs2/z2/litc @key p48a/abs2/z2/litd @key p48a/abs2/z2/lite @key p48a/abs2/z3 @key p48a/abs2/s1/satz1 @key p48a/abs5 -/
def pruefeTagesdienstzeit (minuten : Nat) (taetigkeitAbs2 ruhezeitVerlaengert ausnahmeAbs5 : Bool) : Tagespruefung :=
  if minuten ≤ hoechstTagesdienstzeit then .innerhalbGrenze
  else if (taetigkeitAbs2 && ruhezeitVerlaengert) || ausnahmeAbs5 then .ueberschrittenAberZulaessig
  else .unzulaessig

/-- Befund: Über 13 Stunden ohne Ausnahme ist die Tagesdienstzeit unzulässig. -/
theorem tagesdienstzeit_ueber_13_ohne_ausnahme_unzulaessig (m : Nat) (h : hoechstTagesdienstzeit < m) :
    pruefeTagesdienstzeit m false false false = .unzulaessig := by
  unfold pruefeTagesdienstzeit
  have : ¬ m ≤ hoechstTagesdienstzeit := by omega
  simp [this]

/-- Um wie viele Minuten der verlängerte Dienst 13 Stunden überstiegen hat; um so viel ist die Ruhezeit zu verlängern
    (Abs 2 Schlussteil Satz 2). @key p48a/abs2/s1/satz2 -/
def ruhezeitVerlaengerung (minuten : Nat) : Nat := minuten - hoechstTagesdienstzeit

example :
    pruefeTagesdienstzeit 780 false false false = .innerhalbGrenze ∧ pruefeTagesdienstzeit 781 true true false = .ueberschrittenAberZulaessig ∧
    pruefeTagesdienstzeit 781 true false false = .unzulaessig ∧ pruefeTagesdienstzeit 781 false true false = .unzulaessig ∧
    pruefeTagesdienstzeit 781 false false true = .ueberschrittenAberZulaessig ∧ pruefeTagesdienstzeit 781 false false false = .unzulaessig ∧
    ruhezeitVerlaengerung 840 = 60 := by
  decide

/-- Ergebnis der Prüfung der durchschnittlichen Wochendienstzeit (Abs 3 und 4). -/
inductive Durchschnittspruefung where
  /-- Im Durchschnitt höchstens 48 Stunden. -/
  | innerhalbGrenze
  /-- Über 48 Stunden im Durchschnitt, aber mit Zustimmung des Beamten (Abs 4). -/
  | ueberschrittenMitZustimmung
  /-- Über 48 Stunden im Durchschnitt, ohne Zustimmung: unzulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- Höchste Wochendienstzeit im Durchschnitt in Minuten: 48 Stunden. -/
def hoechstWochendurchschnitt : Nat := 48 * 60

/-- § 48a Abs 3 und 4 BDG: Die Gesamtminuten im Durchrechnungszeitraum (17 Wochen, abzüglich der Wochen nach Satz 2) gegen
    48 Stunden je verbleibender Woche; exakt, ohne Rundung.
    @key p48a/abs3/satz1 @key p48a/abs3/satz2 @key p48a/abs4/satz1 -/
def pruefeDurchschnitt (gesamtMinuten wochen : Nat) (zustimmung : Bool) : Durchschnittspruefung :=
  if gesamtMinuten ≤ hoechstWochendurchschnitt * wochen then .innerhalbGrenze
  else if zustimmung then .ueberschrittenMitZustimmung
  else .unzulaessig

/-- Befund: Mehr als 48 Stunden im Durchschnitt ist nur mit Zustimmung des Beamten zulässig. -/
theorem mehr_als_48_nur_mit_zustimmung (g w : Nat) (h : hoechstWochendurchschnitt * w < g) :
    pruefeDurchschnitt g w false = .unzulaessig ∧ pruefeDurchschnitt g w true = .ueberschrittenMitZustimmung := by
  unfold pruefeDurchschnitt
  have : ¬ g ≤ hoechstWochendurchschnitt * w := by omega
  simp [this]

example :
    -- 17 Wochen zu je 48 Stunden genau
    pruefeDurchschnitt (2880 * 17) 17 false = .innerhalbGrenze ∧
    pruefeDurchschnitt (2880 * 17 + 1) 17 false = .unzulaessig ∧
    pruefeDurchschnitt (2880 * 17 + 1) 17 true = .ueberschrittenMitZustimmung ∧
    -- zwei Wochen Urlaub: nur 15 Wochen zählen
    pruefeDurchschnitt (2880 * 15 + 1) 15 false = .unzulaessig := by
  decide

/-! ## Ruhepausen (§ 48b BDG) -/

/-- Die gewährten Ruhepausen. -/
inductive Ruhepausenplan where
  /-- Keine Ruhepause. -/
  | keine
  /-- Eine Ruhepause von einer halben Stunde. -/
  | einmalDreissig
  /-- Zwei Ruhepausen von je einer Viertelstunde. -/
  | zweimalFuenfzehn
  /-- Drei Ruhepausen von je zehn Minuten. -/
  | dreimalZehn
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Ruhepause. -/
inductive Ruhepausenpruefung where
  /-- Keine Ruhepause nötig (höchstens sechs Stunden). -/
  | nichtErforderlich
  /-- Ruhepause gewährt, wie das Gesetz es verlangt oder zulässt. -/
  | genuegt
  /-- Ruhepause erforderlich, aber nicht gewährt. -/
  | fehlt
  /-- Aufgeteilte Ruhepause ohne Interesse der Bediensteten oder dienstliche Notwendigkeit: nicht zulässig. -/
  | aufteilungNichtZulaessig
  deriving DecidableEq, Repr

/-- § 48b BDG: `aufteilungGedeckt` heißt, dass die Aufteilung im Interesse der Bediensteten der Dienststelle gelegen oder
    dienstlich notwendig ist. @key p48b/t1/satz1 @key p48b/t1/satz2 -/
def pruefeRuhepause (tagesMinuten : Nat) (plan : Ruhepausenplan) (aufteilungGedeckt : Bool) : Ruhepausenpruefung :=
  if tagesMinuten ≤ 360 then .nichtErforderlich
  else match plan with
    | .keine => .fehlt
    | .einmalDreissig => .genuegt
    | _ => if aufteilungGedeckt then .genuegt else .aufteilungNichtZulaessig

/-- Befund: Genau sechs Stunden brauchen keine Ruhepause, jede Minute mehr schon. -/
theorem ruhepause_ab_sechs_stunden :
    pruefeRuhepause 360 .keine false = .nichtErforderlich ∧ pruefeRuhepause 361 .keine false = .fehlt := by
  decide

example :
    pruefeRuhepause 480 .einmalDreissig false = .genuegt ∧ pruefeRuhepause 480 .zweimalFuenfzehn true = .genuegt ∧
    pruefeRuhepause 480 .dreimalZehn false = .aufteilungNichtZulaessig := by
  decide

/-! ## Mehrdienstleistung (§ 49 BDG) -/

/-- Anerkennung einer Mehrdienstleistung nach § 49 Abs 1 BDG. -/
inductive Anerkennung where
  /-- Auf Anordnung erbracht. -/
  | angeordnet
  /-- Nicht angeordnet, aber nach Abs 1 Satz 2 gleichzuhalten. -/
  | gleichgehalten
  /-- Weder angeordnet noch gleichzuhalten. -/
  | nichtAnerkannt
  deriving DecidableEq, Repr

/-- Letzter Tag der Meldefrist (Abs 1 Z 4): 7 Tage nach dem Tag der Erbringung, verlängert um die Tage einer unverschuldeten
    Verhinderung (Lesart, siehe oben). -/
def meldefristEnde (erbracht : Datum) (verhinderungTage : Nat) : Datum :=
  (erbracht.plusTage 7).plusTage verhinderungTage

/-- Sachverhalt der Gleichhaltung nach § 49 Abs 1 Satz 2 BDG. -/
structure Gleichhaltung where
  /-- Z 1: Ein zur Anordnung Befugter war nicht erreichbar. -/
  befugterNichtErreichbar : Bool
  /-- Z 2: Die Mehrdienstleistung war zur Abwehr eines Schadens unverzüglich notwendig. -/
  schadensabwehr : Bool
  /-- Z 3: Die Notwendigkeit geht nicht auf vermeidbare Umstände des Beamten zurück. -/
  nichtVermeidbar : Bool
  /-- Tag der Erbringung. -/
  erbracht : Datum
  /-- Tag der schriftlichen Meldung (`none`: nicht gemeldet). -/
  gemeldet : Option Datum
  /-- Tage einer unverschuldeten Verhinderung an der Meldung (Z 4). -/
  verhinderungTage : Nat

/-- Z 4: Die Meldung erfolgte rechtzeitig. -/
def rechtzeitigGemeldet (g : Gleichhaltung) : Bool :=
  match g.gemeldet with
  | none => false
  | some d => d.le (meldefristEnde g.erbracht g.verhinderungTage)

/-- § 49 Abs 1 BDG: Anerkennung. `angeordnet` heißt, dass die Mehrdienstleistung ausdrücklich oder konkludent angeordnet wurde
    (VwGH Ra 2025/12/0101; Wertung des Aufrufers).
    @key p49/abs1/satz1 @key p49/abs1/satz2 @key p49/abs1/z1 @key p49/abs1/z2 @key p49/abs1/z3 @key p49/abs1/z4 -/
def anerkennung (angeordnet : Bool) (g : Gleichhaltung) : Anerkennung :=
  if angeordnet then .angeordnet
  else if g.befugterNichtErreichbar && g.schadensabwehr && g.nichtVermeidbar && rechtzeitigGemeldet g then .gleichgehalten
  else .nichtAnerkannt

/-- Befund: Ohne Anordnung wird nur anerkannt, wenn alle vier Voraussetzungen zusammen vorliegen (VwGH Ra 2025/12/0101). -/
theorem gleichhaltung_alle_vier (g : Gleichhaltung) :
    anerkennung false g = .gleichgehalten ↔
      (g.befugterNichtErreichbar = true ∧ g.schadensabwehr = true ∧ g.nichtVermeidbar = true ∧ rechtzeitigGemeldet g = true) := by
  unfold anerkennung
  simp

/-- Beispiele: Erbracht am Mittwoch, 2. Dezember 2026; gemeldet am letzten Tag der Frist (9. Dezember), einen Tag danach, mit
    zwei Tagen Verhinderung (bis 11. Dezember). -/
example :
    let g : Gleichhaltung := ⟨true, true, true, ⟨2026, 12, 2⟩, some ⟨2026, 12, 9⟩, 0⟩
    anerkennung true g = .angeordnet ∧ anerkennung false g = .gleichgehalten ∧
    anerkennung false { g with gemeldet := some ⟨2026, 12, 10⟩ } = .nichtAnerkannt ∧
    anerkennung false { g with gemeldet := some ⟨2026, 12, 11⟩, verhinderungTage := 2 } = .gleichgehalten ∧
    anerkennung false { g with gemeldet := none } = .nichtAnerkannt ∧
    anerkennung false { g with schadensabwehr := false } = .nichtAnerkannt := by
  decide

/-- Art des Tages einer Mehrdienstleistung. -/
inductive Tagesart where
  /-- Werktag. -/
  | werktag
  /-- Sonntag oder gesetzlicher Feiertag. -/
  | sonnOderFeiertag
  deriving DecidableEq, Repr

/-- Schicksal einer Mehrdienstleistung nach Abs 2, 3 und 9. -/
inductive Mdlfolge where
  /-- Im Kalendervierteljahr in Freizeit 1 : 1 ausgeglichen (Werktag). -/
  | inFreizeitAusgeglichen
  /-- Werktagsüberstunde: nicht ausgeglichen, mit Ablauf des Quartals Überstunde (Abs 3 Satz 1). -/
  | werktagsueberstunde
  /-- Sonn- oder Feiertag: in jedem Fall Überstunde, abzugelten nach besoldungsrechtlichen Vorschriften (Abs 3 Satz 2). -/
  | sonntagsueberstunde
  /-- Keine Überstunde nach Abs 9 (Einarbeitung oder Gleitzeitguthaben bis zur Obergrenze): ausschließlich 1 : 1 in Freizeit. -/
  | keineUeberstunde
  /-- Journaldienstteil mit Tätigkeit an einem Werktag: vom Freizeitausgleich ausgenommen, Weiteres in § 49 nicht geregelt. -/
  | journaldienstOffen
  deriving DecidableEq, Repr

/-- § 49 Abs 2, 3 und 9 BDG. `abs9` heißt: Einarbeitung (Z 1) oder Gleitzeitguthaben bis zur Obergrenze (Z 2). `journaldienstTeil`:
    Teile des Journaldienstes mit dienstlicher Tätigkeit (§ 47a Z 2 lit b) nimmt Abs 2 Satz 1 vom Freizeitausgleich aus; was sonst für sie gilt,
    sagt § 49 nicht.
    @key p49/abs2/satz1 @key p49/abs2/satz3 @key p49/abs3/satz1 @key p49/abs3/satz2 @key p49/abs9/satz1 @key p49/abs9/z1
    @key p49/abs9/z2 @key p49/abs9/s1 -/
def folge (tag : Tagesart) (ausgeglichenImQuartal abs9 journaldienstTeil : Bool) : Mdlfolge :=
  if abs9 then .keineUeberstunde
  else match tag with
    | .sonnOderFeiertag => .sonntagsueberstunde
    | .werktag =>
      if journaldienstTeil then .journaldienstOffen
      else if ausgeglichenImQuartal then .inFreizeitAusgeglichen else .werktagsueberstunde

/-- Befund: Nicht ausgeglichene Werktagsmehrdienstleistung wird mit Quartalsende Überstunde. -/
theorem werktag_nicht_ausgeglichen_wird_ueberstunde :
    folge .werktag false false false = .werktagsueberstunde ∧ folge .werktag true false false = .inFreizeitAusgeglichen ∧
    folge .werktag false false true = .journaldienstOffen ∧ folge .werktag false true false = .keineUeberstunde := by
  decide

/-- Befund: An Sonn- und Feiertagen ist jede Mehrdienstleistung Überstunde, ob ausgeglichen oder nicht (außer Abs 9). -/
theorem sonntag_immer_ueberstunde (b j : Bool) : folge .sonnOderFeiertag b false j = .sonntagsueberstunde := by
  simp [folge]

/-- § 49 Abs 2 Satz 2 und Abs 7: Außerhalb der Nachtzeit (22 bis 6 Uhr) Geleistetes ist vor Geleistetem in der Nachtzeit auszugleichen. Von
    zwei Posten wird der in der Nachtzeit geleistete zuletzt ausgeglichen. `true`: Der erste ist vorzuziehen.
    @key p49/abs2/satz2 @key p49/abs7 -/
def vorrangig (ersterInNachtzeit zweiterInNachtzeit : Bool) : Bool := !ersterInNachtzeit && zweiterInNachtzeit

example : vorrangig false true = true ∧ vorrangig true false = false ∧ vorrangig false false = false ∧ vorrangig true true = false := by
  decide

/-- Abgeltungsarten der Werktagsüberstunden (Abs 4). -/
inductive Abgeltungsart where
  /-- Z 1: 1 : 1,5 in Freizeit. -/
  | freizeitEinsKommaFuenf
  /-- Z 2: nach besoldungsrechtlichen Vorschriften. -/
  | nurBesoldungsrecht
  /-- Z 3: 1 : 1 in Freizeit und zusätzlich nach besoldungsrechtlichen Vorschriften. -/
  | freizeitEinsZuEinsUndBesoldungsrecht
  deriving DecidableEq, Repr

/-- Freizeitausgleich in Minuten für `m` Minuten Werktagsüberstunden (aufgerundet bei 1 : 1,5; Lesart).
    @key p49/abs4/satz1 @key p49/abs4/z1 @key p49/abs4/z2 @key p49/abs4/z3 -/
def freizeitMinuten (art : Abgeltungsart) (m : Nat) : Nat :=
  match art with
  | .freizeitEinsKommaFuenf => (3 * m + 1) / 2
  | .nurBesoldungsrecht => 0
  | .freizeitEinsZuEinsUndBesoldungsrecht => m

/-- Wird zusätzlich nach besoldungsrechtlichen Vorschriften abgegolten? -/
def besoldungsrechtlichAbzugelten : Abgeltungsart → Bool
  | .freizeitEinsKommaFuenf => false
  | .nurBesoldungsrecht => true
  | .freizeitEinsZuEinsUndBesoldungsrecht => true

/-- Befund: Beim Ausgleich 1 : 1,5 beträgt der Freizeitausgleich mindestens das Anderthalbfache und höchstens eine halbe Minute mehr. -/
theorem freizeit_mindestens_anderthalbfach (m : Nat) :
    3 * m ≤ 2 * freizeitMinuten .freizeitEinsKommaFuenf m ∧ 2 * freizeitMinuten .freizeitEinsKommaFuenf m ≤ 3 * m + 1 := by
  simp only [freizeitMinuten]
  omega

example :
    freizeitMinuten .freizeitEinsKommaFuenf 60 = 90 ∧ freizeitMinuten .freizeitEinsKommaFuenf 15 = 23 ∧
    freizeitMinuten .nurBesoldungsrecht 60 = 0 ∧ freizeitMinuten .freizeitEinsZuEinsUndBesoldungsrecht 60 = 60 ∧
    besoldungsrechtlichAbzugelten .nurBesoldungsrecht = true ∧ besoldungsrechtlichAbzugelten .freizeitEinsKommaFuenf = false := by
  decide

/-- Letzter Tag des Kalendermonats, der `n` Monate nach dem Ende des Kalendervierteljahrs `q` (1 bis 4) des Jahres `jahr` liegt. -/
def monatsendeNachQuartal (jahr q n : Nat) : Datum :=
  let index := jahr * 12 + (3 * q - 1) + n
  let j := index / 12
  let m := index % 12 + 1
  ⟨j, m, Datum.tageImMonat j m⟩

/-- § 49 Abs 6: Letzter Tag der Frist zur Mitteilung der Abgeltungsart: Ende des auf das Quartal folgenden Kalendermonats.
    @key p49/abs6 -/
def mitteilungsfristEnde (jahr q : Nat) : Datum := monatsendeNachQuartal jahr q 1

/-- § 49 Abs 8: Letzter Tag, bis zu dem ein Freizeitausgleich für Werktagsüberstunden zulässig ist: Ende des sechsten auf das
    Quartal folgenden Monats. @key p49/abs8 -/
def ausgleichsfristEnde (jahr q : Nat) : Datum := monatsendeNachQuartal jahr q 6

example :
    mitteilungsfristEnde 2026 1 = ⟨2026, 4, 30⟩ ∧ mitteilungsfristEnde 2026 4 = ⟨2027, 1, 31⟩ ∧
    ausgleichsfristEnde 2026 4 = ⟨2027, 6, 30⟩ ∧ ausgleichsfristEnde 2027 1 = ⟨2027, 9, 30⟩ ∧
    ausgleichsfristEnde 2027 3 = ⟨2028, 3, 31⟩ := by
  decide

/-! ## Rufbereitschaft (§ 50 Abs 3 BDG) -/

/-- Formen der Bereitschaft nach § 50 BDG. -/
inductive Bereitschaft where
  /-- Dienststellenbereitschaft oder Journaldienst (Abs 1). -/
  | dienststellenbereitschaft
  /-- Wohnungsbereitschaft (Abs 2). -/
  | wohnungsbereitschaft
  /-- Rufbereitschaft (Abs 3). -/
  | rufbereitschaft
  deriving DecidableEq, Repr

/-- Wirkung auf die Dienstzeit. -/
inductive Dienstzeitwirkung where
  /-- Gilt nicht als Dienstzeit (ausdrücklich, § 50 Abs 3 Satz 2). -/
  | keineDienstzeit
  /-- Im § 50 nicht ausdrücklich geregelt. -/
  | nichtAusdruecklichGeregelt
  deriving DecidableEq, Repr

/-- § 50 Abs 3 Satz 2 BDG. @key p50/abs3/satz2 -/
def dienstzeitwirkung : Bereitschaft → Dienstzeitwirkung
  | .rufbereitschaft => .keineDienstzeit
  | _ => .nichtAusdruecklichGeregelt

/-- Befund: Rufbereitschaft gilt nicht als Dienstzeit; für die anderen Formen bleibt § 50 stumm. -/
theorem rufbereitschaft_keine_dienstzeit :
    dienstzeitwirkung .rufbereitschaft = .keineDienstzeit ∧
    dienstzeitwirkung .dienststellenbereitschaft = .nichtAusdruecklichGeregelt ∧
    dienstzeitwirkung .wohnungsbereitschaft = .nichtAusdruecklichGeregelt := by
  decide

/-! ## Bereitschaften (§ 50 Abs 1 bis 3 Satz 1) -/

/-- § 50 Abs 1 bis 3: Wozu kann aus dienstlichen Gründen verpflichtet werden? Rufbereitschaft nur, soweit dienstliche Rücksichten es zwingend
    erfordern, und nur fallweise. `false` heißt: Diese Grundlage trägt nicht.
    @key p50/abs1 @key p50/abs2 @key p50/abs3/satz1 -/
def bereitschaftAnordenbar (b : Bereitschaft) (dienstlicheGruende zwingend fallweise : Bool) : Bool :=
  match b with
  | .dienststellenbereitschaft | .wohnungsbereitschaft => dienstlicheGruende
  | .rufbereitschaft => zwingend && fallweise

example : bereitschaftAnordenbar .dienststellenbereitschaft true false false = true ∧
    bereitschaftAnordenbar .wohnungsbereitschaft true false false = true ∧
    bereitschaftAnordenbar .dienststellenbereitschaft false true true = false ∧
    bereitschaftAnordenbar .rufbereitschaft true true true = true ∧ bereitschaftAnordenbar .rufbereitschaft true false true = false ∧
    bereitschaftAnordenbar .rufbereitschaft true true false = false := by
  decide

/-! ## Dienstplan, Gleitzeit, Schicht- und Wechseldienst, Sonn- und Feiertagsdienst (§ 48) -/

/-- § 48 Abs 1: Die im Dienstplan vorgeschriebenen Dienststunden sind einzuhalten, außer bei Befreiung, Enthebung oder gerechtfertigter Abwesenheit.
    @key p48/abs1/satz1 -/
def dienststundenEinzuhalten (befreit enthoben gerechtfertigtAbwesend : Bool) : Bool := !(befreit || enthoben || gerechtfertigtAbwesend)

/-- § 48 Abs 3 Satz 6: In der Blockzeit kann der Vorgesetzte den Verbrauch von Gleitzeitguthaben nur gestatten, wenn er zur Erreichung der
    Wochendienstzeit erforderlich ist und dienstliche Interessen nicht entgegenstehen.
    @key p48/abs3/satz6 -/
def verbrauchInBlockzeitGestattbar (erforderlich interessenEntgegen : Bool) : Bool := erforderlich && !interessenEntgegen

/-- § 48 Abs 3 Z 3: Der Folgezeitraum für die Übertragung von Guthaben oder Schulden darf ein Jahr nicht übersteigen (Monate).
    @key p48/abs3/z3 -/
def folgezeitraumZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- Besoldungsrechtliche Abgeltung der Mehrleistungen, an die § 48 Abs 3a anknüpft. -/
inductive Mehrleistungsabgeltung where
  /-- Zulage (Z 1). -/
  | zulage
  /-- Fixgehalt (Z 2). -/
  | fixgehalt
  deriving DecidableEq, Repr

/-- § 48 Abs 3a und 3b: Aus dem im Monat aufgebauten Gleitzeitguthaben (Sekunden) darf nur das übertragen werden, was 11 (Zulage) bzw. 18 Stunden
    (Fixgehalt) übersteigt. Bei herabgesetzter Dienstzeit, Teilzeit oder Dienstfreistellung sinken die Stunden im selben Verhältnis
    (`wochenstunden` von 40; 40 ohne Kürzung). In Sekunden gerechnet, damit ohne Rundung: 11 h · wochenstunden / 40 = 990 · wochenstunden Sekunden.
    @key p48/abs3a/satz1 @key p48/abs3a/z1 @key p48/abs3a/z2 @key p48/abs3a/s1 @key p48/abs3b/satz1 @key p48/abs3b/z1
    @key p48/abs3b/z2 @key p48/abs3b/z3 @key p48/abs3b/s1 -/
def uebertragbarSekunden (art : Mehrleistungsabgeltung) (guthabenSekunden wochenstunden : Nat) : Nat :=
  guthabenSekunden - (match art with | .zulage => 990 * wochenstunden | .fixgehalt => 1620 * wochenstunden)

/-- Beispiele: Vollzeit mit 15 Stunden Guthaben: bei Zulage 4 Stunden übertragbar, beim Fixgehalt nichts; bei 20 Wochenstunden 5,5 Stunden. -/
example : uebertragbarSekunden .zulage 54000 40 = 14400 ∧ uebertragbarSekunden .fixgehalt 54000 40 = 0 ∧
    uebertragbarSekunden .zulage 39600 40 = 0 ∧ uebertragbarSekunden .zulage 39601 40 = 1 ∧ uebertragbarSekunden .fixgehalt 64801 40 = 1 ∧
    uebertragbarSekunden .zulage 54000 20 = 34200 ∧ uebertragbarSekunden .fixgehalt 54000 20 = 21600 := by
  decide

/-- Form eines Dienstes, der über den Normaldienstplan hinausgeht (§ 48 Abs 4). -/
inductive Dienstform where
  /-- Ablösung ohne wesentliche zeitliche Überschneidung. -/
  | schicht
  /-- Ablösung mit wesentlicher Überschneidung. -/
  | wechsel
  /-- Keines von beiden. -/
  | keine
  deriving DecidableEq, Repr

/-- § 48 Abs 4 Satz 3 und 4: Schichtdienst, wenn aus organisatorischen Gründen über die Normaldienstzeit hinaus betrieben wird und ein Beamter den
    anderen ohne wesentliche Überschneidung ablöst; bei wesentlicher Überschneidung Wechseldienst.
    @key p48/abs4/satz3 @key p48/abs4/satz4 -/
def dienstform (ueberNormalplanAusOrganisation abloesung wesentlicheUeberschneidung : Bool) : Dienstform :=
  if ueberNormalplanAusOrganisation && abloesung then (if wesentlicheUeberschneidung then .wechsel else .schicht) else .keine

/-- § 48 Abs 5 Satz 1: Regelmäßiger Sonn- oder Feiertagsdienst nach Dienstplan und Einteilung: Es ist eine Ersatzruhezeit festzusetzen.
    @key p48/abs5/satz1 -/
def ersatzruhezeitFestzusetzen (regelmaessigSonntagsdienst eingeteilt : Bool) : Bool := regelmaessigSonntagsdienst && eingeteilt

/-- § 48 Abs 5 Satz 2 und 3: Wie ein Dienst zählt. Ein planmäßiger Sonn- oder Feiertagsdienst gilt als Werktagsdienst, ein Dienst während der
    Ersatzruhezeit als Sonntagsdienst. Außerhalb dieses Rahmens bleibt es beim Kalendertag (`none`).
    @key p48/abs5/satz2 @key p48/abs5/satz3 -/
def diensttagNachAbs5 (kalender : Tagesart) (planmaessigEingeteilt waehrendErsatzruhe : Bool) : Option Tagesart :=
  if waehrendErsatzruhe then some .sonnOderFeiertag
  else if planmaessigEingeteilt && kalender = .sonnOderFeiertag then some .werktag
  else none

/-- § 48 Abs 6 Satz 2: Im verlängerten Dienstplan gilt die Zeit über 40 Stunden (Abs 2 oder 4) nicht als Dienstzeit dieses Abschnitts (Minuten).
    @key p48/abs6/satz2 -/
def dienstzeitImSinnDesAbschnitts (planMinuten : Nat) : Nat := min planMinuten wochendienstzeitMinuten

/-- § 48a Abs 4 Satz 2: Wer nicht bereit ist, länger zu dienen, darf daraus keinen Nachteil haben. `true`: die Benachteiligung ist unzulässig.
    @key p48a/abs4/satz2 -/
def benachteiligungUnzulaessig (nichtBereit nachteilDeshalb : Bool) : Bool := nichtBereit && nachteilDeshalb

example : dienststundenEinzuhalten false false false = true ∧ dienststundenEinzuhalten true false false = false ∧
    dienststundenEinzuhalten false true false = false ∧ dienststundenEinzuhalten false false true = false ∧
    verbrauchInBlockzeitGestattbar true false = true ∧ verbrauchInBlockzeitGestattbar false false = false ∧
    verbrauchInBlockzeitGestattbar true true = false ∧ folgezeitraumZulaessig 12 = true ∧ folgezeitraumZulaessig 13 = false ∧
    dienstform true true false = .schicht ∧ dienstform true true true = .wechsel ∧ dienstform false true false = .keine ∧
    dienstform true false true = .keine ∧ ersatzruhezeitFestzusetzen true true = true ∧ ersatzruhezeitFestzusetzen false true = false ∧
    ersatzruhezeitFestzusetzen true false = false ∧ diensttagNachAbs5 .sonnOderFeiertag true false = some .werktag ∧
    diensttagNachAbs5 .sonnOderFeiertag true true = some .sonnOderFeiertag ∧ diensttagNachAbs5 .werktag false true = some .sonnOderFeiertag ∧
    diensttagNachAbs5 .werktag true false = none ∧ diensttagNachAbs5 .sonnOderFeiertag false false = none ∧
    dienstzeitImSinnDesAbschnitts 3000 = 2400 ∧ dienstzeitImSinnDesAbschnitts 2000 = 2000 ∧
    benachteiligungUnzulaessig true true = true ∧ benachteiligungUnzulaessig false true = false ∧ benachteiligungUnzulaessig true false = false := by
  decide

example : besoldungsrechtlichAbzugelten .freizeitEinsZuEinsUndBesoldungsrecht = true := by
  decide

end AustrianLawLean.BDG.Dienstzeit
