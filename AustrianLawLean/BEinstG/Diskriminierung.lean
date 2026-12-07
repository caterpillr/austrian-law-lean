import AustrianLawLean.BEinstG.Beschaeftigungspflicht
import AustrianLawLean.BEinstG.Kuendigung
import AustrianLawLean.GlBG.Beendigung

/-!
# Diskriminierungsverbot wegen Behinderung (§§ 3, 7b, 7e, 7f, 7i, 7k, 7p BEinstG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BEinstG § 3 (`NOR40066767`), § 7b
(`NOR40151328`), § 7e (`NOR40097802`), § 7f (`NOR40151330`), § 7i (`NOR40126131`), § 7k
(`NOR40157306`), § 7p (`NOR40066785`). Die Bestimmungen der §§ 7a ff gelten seit 2013 bis 2021 in
ihrer jetzigen Form; künftige Fassungen gibt es im RIS nicht.

Zitate:
* **§ 3 BEinstG:** „Behinderung im Sinne dieses Bundesgesetzes ist die Auswirkung einer nicht nur
  vorübergehenden körperlichen, geistigen oder psychischen Funktionsbeeinträchtigung oder
  Beeinträchtigung der Sinnesfunktionen, die geeignet ist, die Teilhabe am Arbeitsleben zu erschweren.
  Als nicht nur vorübergehend gilt ein Zeitraum von mehr als voraussichtlich sechs Monaten.“
* **§ 7b Abs 1 BEinstG (Einleitung, Z 1 und 7):** „Auf Grund einer Behinderung darf im Zusammenhang mit
  einem Dienstverhältnis gemäß § 7a Abs. 1 Z 1, Abs. 2 und 4 sowie in der sonstigen Arbeitswelt im
  Sinne des § 7a Abs. 1 Z 2 bis 4 niemand unmittelbar oder mittelbar diskriminiert werden,
  insbesondere nicht 1. bei der Begründung des Dienstverhältnisses, […] 7. bei der Beendigung des
  Dienstverhältnisses, […]“
* **§ 7b Abs 4 BEinstG:** „Auf den Behinderungsbegriff der Abs. 1 bis 3 ist § 3 mit der Maßgabe
  anzuwenden, dass ein festgestellter Grad der Behinderung nicht erforderlich ist.“
* **§ 7e Abs 1 BEinstG:** „Ist ein Dienstverhältnis wegen Verletzung des Diskriminierungsverbots des
  § 7b Abs. 1 Z 1 nicht begründet worden, so ist der Dienstgeber gegenüber dem Stellenwerber zum
  Ersatz des Vermögensschadens und zu einer Entschädigung für die erlittene persönliche
  Beeinträchtigung verpflichtet. Der Ersatzanspruch beträgt 1. mindestens zwei Monatsentgelte, wenn der
  Stellenwerber bei diskriminierungsfreier Auswahl die Stelle erhalten hätte, oder 2. bis 500 Euro,
  wenn der Dienstgeber nachweisen kann, dass der einem Stellenwerber durch die Diskriminierung
  entstandene Schaden allein darin besteht, dass die Berücksichtigung seiner Bewerbung verweigert
  wurde.“
* **§ 7f Abs 1 Satz 1 BEinstG:** „Ist das Dienstverhältnis vom Dienstgeber wegen einer Behinderung des
  Dienstnehmers oder wegen der offenbar nicht unberechtigten Geltendmachung von Ansprüchen nach diesem
  Bundesgesetz gekündigt oder vorzeitig beendigt worden oder ist das Probedienstverhältnis wegen eines
  solchen Grundes aufgelöst worden (§ 7b Abs. 1 Z 7), so kann die Kündigung, Entlassung oder
  Auflösung des Probedienstverhältnisses unter der Voraussetzung des § 7k bei Gericht angefochten
  werden.“
* **§ 7f Abs 1 Satz 2 und 3 BEinstG:** „Ist ein befristetes, auf die Umwandlung in ein unbefristetes
  Dienstverhältnis angelegtes Dienstverhältnis wegen einer Behinderung des Dienstnehmers oder wegen der
  nicht offenbar unberechtigten Geltendmachung von Ansprüchen nach diesem Bundesgesetz durch Zeitablauf
  beendet worden, so kann unter der Voraussetzung des § 7k auf Feststellung des unbefristeten
  Bestehens des Dienstverhältnisses geklagt werden. Lässt der Dienstnehmer die Beendigung gegen sich
  gelten, so hat er Anspruch auf Ersatz des Vermögensschadens und auf eine Entschädigung für die
  erlittene persönliche Beeinträchtigung.“
* **§ 7f Abs 3 BEinstG:** „Abs. 1 und 2 sind nicht anzuwenden auf Kündigungen, für die § 8 Abs. 2
  gilt.“
* **§ 7i Abs 1 BEinstG:** „Bei einer Belästigung (§ 7d) hat die betroffene Person gegenüber dem
  Belästiger, im Falle einer schuldhaften Unterlassung des Dienstgebers (§ 7d Abs. 2) auch gegenüber
  diesem, Anspruch auf Ersatz des erlittenen Schadens. Neben dem Ersatz eines allfälligen
  Vermögensschadens hat die betroffene Person zum Ausgleich der erlittenen persönlichen
  Beeinträchtigung Anspruch auf angemessenen, mindestens jedoch auf 1 000 € Schadenersatz.“
* **§ 7k Abs 1 BEinstG:** „Ansprüche gemäß §§ 7e bis 7i können bei den ordentlichen Gerichten nur
  geltend gemacht werden, wenn in der Sache vorher beim Bundesamt für Soziales und Behindertenwesen
  (Sozialministeriumservice) ein Schlichtungsverfahren gemäß §§ 14 ff Bundes-Behindertengleichstellungsgesetz
  (BGStG), BGBl. I Nr. 82/2005, durchgeführt wurde.“
* **§ 7k Abs 2 BEinstG:** „Für die gerichtliche Geltendmachung der Ansprüche gelten folgende Fristen:
  1. in Fällen nach § 7e sechs Monate ab Zugang der Ablehnung der Bewerbung oder Beförderung; 2. in
  Fällen von Anfechtungen oder Feststellungsklagen gemäß § 7f Abs. 1 oder § 7i Abs. 2 14 Tage ab
  Zugang der Kündigung, Entlassung oder Auflösung des Probedienstverhältnisses bzw. ab Beendigung des
  befristeten Dienstverhältnisses durch Zeitablauf; 3. im Falle der Geltendmachung von Ansprüchen gem.
  § 7f Abs. 1 letzter Satz sechs Monate ab Zugang der Kündigung, Entlassung oder Auflösung des
  Probedienstverhältnisses bzw. ab Beendigung des befristeten Dienstverhältnisses durch Zeitablauf; 4.
  im Falle einer Belästigung gemäß § 7i Abs. 1 ein Jahr; 5. in Fällen nach § 7g gilt die dreijährige
  Verjährungsfrist gemäß § 1486 des Allgemeinen Bürgerlichen Gesetzbuches (ABGB), in Fällen nach § 7h
  die dreijährige Verjährungsfrist gemäß § 1489 ABGB.“
* **§ 7k Abs 4 BEinstG:** „Die Einleitung des Schlichtungsverfahrens (§ 14 Abs. 2 BGStG) bewirkt die
  Hemmung der Fristen zur gerichtlichen Geltendmachung. Die Zustellung der Bestätigung des
  Sozialministeriumservice an die eine Diskriminierung behauptende Person, dass keine gütliche Einigung
  erzielt werden konnte (§ 14 Abs. 3 BGStG), beendet die Hemmung.“
* **§ 7k Abs 5 BEinstG:** „Nach Zustellung der Bestätigung steht der betroffenen Person im Fall einer
  Kündigung oder Entlassung zur Erhebung der Klage jedenfalls noch eine Frist von 14 Tagen, in allen
  anderen Fällen zumindest noch eine Frist von drei Monaten offen.“
* **§ 7p Satz 1 und 2 BEinstG:** „Wenn sich eine betroffene Person vor Gericht auf einen
  Diskriminierungstatbestand im Sinne des § 7b Abs. 1 oder eine Belästigung (§ 7d) beruft, so hat sie
  diesen Umstand glaubhaft zu machen. Dem Beklagten obliegt es bei Berufung auf § 7b Abs. 1 zu
  beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass ein anderes vom Beklagten
  glaubhaft gemachtes Motiv für die unterschiedliche Behandlung ausschlaggebend war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BEinstG §7f"` und `"BEinstG §7b"` bei `Justiz`.
* **OGH RS0126582** (ECLI:AT:OGH0002:2011:RS0126582): „§ 7k Abs 1 BEinstG ist dahin auszulegen, dass
  der Arbeitnehmer, der die Kündigung als diskriminierend wegen einer Behinderung gemäß § 7f BEinstG
  anfechten will, binnen der 14-tägigen Frist des § 7k Abs 2 Z 2 BEinstG die Durchführung des
  Schlichtungsverfahrens beantragen muss.“ Das Modell setzt das um: Wird das Schlichtungsverfahren
  nicht binnen 14 Tagen ab Zugang eingeleitet, ist die Anfechtung verfristet (`klageStatus`).
* **OGH RS0130640** (ECLI:AT:OGH0002:2015:RS0130640): „Der Schutz vor Diskriminierungen greift auch dann
  ein, wenn der Dienstgeber hinsichtlich des Vorliegens eines geschützten Merkmals einer
  Fehleinschätzung unterliegt. […] Der Schutz vor Diskriminierungen gilt vielmehr unabhängig davon, ob
  das Merkmal, aufgrund dessen die Diskriminierung erfolgt, tatsächlich vorliegt oder bloß vermutet
  wird.“ Im Modell: `geschuetzt` ist wahr, wenn die Behinderung tatsächlich vorliegt oder vermutet
  wird.
* **OGH RS0123606:** „Einen möglichen Diskriminierungstatbestand hat die Klägerin zu behaupten und
  glaubhaft zu machen.“ Entspricht § 7p Satz 1 (`diskriminierungFestgestellt`).
* **OGH 8 ObA 42/25x** (24. 3. 2026, `ECLI:AT:OGH0002:2026:008OBA00042.25X.0324.000`; zu § 4a Abs 1a der
  Wiener Vertragsbedienstetenordnung 1995, die „der sinngleichen bundesrechtlichen Norm des § 3 BEinstG“
  entspricht; die zu § 3 BEinstG ergangene Judikatur „kann daher auf § 4a Abs 1a VBO übertragen werden“):
  „Nicht jede Funktionsbeeinträchtigung ist allerdings auch eine Behinderung, da zusätzlich erforderlich
  ist, dass die Auswirkung der Beeinträchtigung die Teilhabe des Betroffenen am Arbeitsleben erschweren
  kann und sie nicht nur vorübergehend ist“ (RS0134423); „Die ‚Langfristigkeit‘ der Beeinträchtigung ist
  nicht nach deren Eintritt, sondern erst ausgehend vom (potenziellen) Diskriminierungszeitpunkt zu
  beurteilen, wobei (im Zweifel) eine Prognoseentscheidung zu treffen ist“. Zur Behauptungslast verweist
  das Urteil auf RS0123606. Im Modell ist `voraussichtlicheDauerMonate` diese Prognose, gerechnet ab dem
  (potenziellen) Diskriminierungszeitpunkt (Anwendung auf § 3 BEinstG nach dem Wortlaut der
  Entscheidung; das Modell prüft die Prognose nicht, sondern übernimmt sie als Parameter).

## Befunde

* **Ohne festgestellten Grad (`schutz_ohne_grad`):** Das Diskriminierungsverbot schützt vor der
  Feststellung eines Grades der Behinderung (§ 7b Abs 4), auch bei einem Grad unter 50 vH, bei dem die
  Person nicht begünstigt im Sinne des § 2 ist.
* **Ein Weg wie im GlBG (`weg_wie_glbg`):** Außerhalb des Zustimmungsverfahrens des § 8 Abs 2 entspricht
  der Rechtsbehelf bei diskriminierender Beendigung dem nach § 12 Abs 7 GlBG; auch die Fristen von 14
  Tagen und sechs Monaten sind dieselben (`fristen_wie_glbg`).
* **Das Zustimmungsverfahren verdrängt die Anfechtung (`geschuetzte_kuendigung_kein_7f`):** Gilt für
  eine Kündigung § 8 Abs 2, ist § 7f Abs 1 nicht anzuwenden; das Diskriminierungsverbot wird dann im
  Zustimmungsverfahren berücksichtigt (§ 8 Abs 4a). Für die Entlassung gilt § 7f weiter.
* **Klage nur nach Schlichtung (`klage_nie_ohne_schlichtung`):** Eine zulässige Klage setzt das
  Schlichtungsverfahren und die Bestätigung voraus. Wer die Schlichtung nach den 14 Tagen einleitet,
  hat keine Klage mehr (`spaete_einleitung_verfristet`).
* **Die Hemmung verkürzt nie (`schlichtung_verkuerzt_nie`):** Wird das Schlichtungsverfahren
  rechtzeitig eingeleitet, endet die Klagefrist (14 Tage nach der Bestätigung) nie früher als 14 Tage
  ab Zugang.
* **Kürzere Restfrist als im GlBG (`restfrist_kuendigung_kuerzer_als_glbg`):** Nach der Bestätigung
  bleiben bei Kündigung oder Entlassung 14 Tage; im GlBG bleibt bei der Sechs-Monats-Klage mindestens
  eine Frist von drei Monaten (`mindestRestfrist`).
* **Mindestentschädigung (`belaestigung_mindestens_1000`):** Bei Belästigung gebühren zum Ausgleich der
  persönlichen Beeinträchtigung mindestens 1 000 Euro.

**Annahmen:** (1) Tage sind ganze Tage ab Zugang (Tag 0); „14 Tage“ heißt: der Tag 14 ist der letzte.
(2) Die Bestätigung wird frühestens bei der Einleitung zugestellt. (3) Ein Jahr und drei Jahre werden
als 12 und 36 Monate geführt (30 Tage je Monat nur zum Vergleichen); die drei Jahre des § 7k Abs 2 Z 5
sind Verjährungsfristen. (4) Der Verlauf des Schlichtungsverfahrens (Einigung binnen drei Monaten,
bei Kündigung binnen einem Monat) ist nicht modelliert; die Bestätigung kommt als Zeitpunkt.

## Nicht modelliert

* Was Diskriminierung ist: unmittelbar, mittelbar, Belästigung (§ 7c, § 7d), Rechtfertigung, angemessene
  Vorkehrungen (§ 7c Abs 4 und 5, § 6 Abs 1a), Maßstab der Entschädigung (§ 7j, Ermessen).
* Die übrigen Rechtsfolgen (§ 7e Abs 2 beruflicher Aufstieg, § 7g bis § 7h), Beamte (§§ 7l, 7m),
  Landeslehrer und land- und forstwirtschaftliche Arbeiter (§§ 7r, 7s), Mehrfachdiskriminierung
  (§ 7o), Nebenintervention (§ 7q), Schlichtungsverfahren nach §§ 14 ff BGStG im Einzelnen.
* Die Verknüpfung mit dem Bundes-Behindertengleichstellungsgesetz außerhalb der Arbeitswelt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BEinstG.Diskriminierung

open GlBG.Beendigung (Frist Beendigung Rechtsbehelf)

/-- § 3: Behinderung ist die nicht nur vorübergehende (voraussichtlich mehr als sechs Monate)
    Funktionsbeeinträchtigung, die geeignet ist, die Teilhabe am Arbeitsleben zu erschweren. Ob eine
    Funktionsbeeinträchtigung vorliegt, ist hier vorausgesetzt. Die Dauer ist nach OGH 8 ObA 42/25x
    (zu § 4a Abs 1a VBO, sinngleich mit § 3 BEinstG) eine Prognose ab dem (potenziellen)
    Diskriminierungszeitpunkt, nicht ab dem Eintritt der Beeinträchtigung. -/
def behinderung (voraussichtlicheDauerMonate : Nat) (erschwertTeilhabe : Bool) : Bool :=
  decide (6 < voraussichtlicheDauerMonate) && erschwertTeilhabe

/-- § 7b Abs 1 und 4 mit OGH RS0130640: Das Diskriminierungsverbot schützt, wenn die Behinderung
    tatsächlich vorliegt oder bloß vermutet wird; ein Grad der Behinderung ist nicht erforderlich. -/
def geschuetzt (tatsaechlich vermutet : Bool) : Bool := tatsaechlich || vermutet

/-- § 7f Abs 1 und 3, § 7b Abs 1 Z 7: Der Weg gegen eine diskriminierende Beendigung. -/
inductive Weg where
  /-- Anfechtung der Kündigung, Entlassung oder Auflösung des Probedienstverhältnisses (§ 7f Abs 1
      Satz 1). -/
  | anfechtung
  /-- Feststellung des unbefristeten Bestehens (§ 7f Abs 1 Satz 2). -/
  | feststellungUnbefristet
  /-- Kein Anspruch, weil die Beendigung nicht diskriminierend ist. -/
  | keinAnspruchWeilNichtDiskriminierend
  /-- Von § 7f Abs 1 nicht geregelt (Zeitablauf eines nicht auf Umwandlung angelegten befristeten
      Verhältnisses); nicht: erlaubt. -/
  | nichtGeregelt
  /-- Kündigung, für die § 8 Abs 2 gilt: § 7f Abs 1 ist nicht anzuwenden (§ 7f Abs 3). Das
      Diskriminierungsverbot wird im Zustimmungsverfahren berücksichtigt (§ 8 Abs 4a). -/
  | zustimmungsverfahren
  deriving DecidableEq, Repr

/-- Übertragung des Rechtsbehelfs aus dem GlBG auf den Weg nach § 7f. -/
def Weg.ofGlBG : Rechtsbehelf → Weg
  | .anfechtung => .anfechtung
  | .feststellungUnbefristetesArbeitsverhaeltnis => .feststellungUnbefristet
  | .keinAnspruchWeilNichtDiskriminierend => .keinAnspruchWeilNichtDiskriminierend
  | .nichtGeregelt => .nichtGeregelt

/-- § 7f: Der Weg gegen die Beendigung `b`. Für die Wirkung des § 8 Abs 2 siehe
    `Kuendigung.Dienstverhaeltnis.schutz`. Die Struktur ist dieselbe wie bei § 12 Abs 7 GlBG
    (`GlBG.Beendigung.rechtsbehelf`), außer bei der Kündigung mit Zustimmungsverfahren (Abs 3). -/
def weg (b : Beendigung) (diskriminierend : Bool) (d : Kuendigung.Dienstverhaeltnis) : Weg :=
  if b = .kuendigung && d.schutz then .zustimmungsverfahren
  else Weg.ofGlBG (GlBG.Beendigung.rechtsbehelf b diskriminierend)

/-- § 7p und OGH RS0123606: Die betroffene Person muss die Diskriminierung glaubhaft machen; der
    Beklagte muss beweisen, dass ein anderes Motiv wahrscheinlicher war. Dieselbe Verteilung wie in
    § 12 Abs 12 GlBG. -/
def festgestellt (glaubhaftGemacht beklagterBeweistAnderes : Bool) : Bool :=
  GlBG.Beendigung.diskriminierungFestgestellt glaubhaftGemacht beklagterBeweistAnderes

/-- Ansprüche mit eigener Frist nach § 7k Abs 2. -/
inductive Anspruch where
  /-- Z 1: Ansprüche nach § 7e (Begründung, Aufstieg). -/
  | bewerbungOderAufstieg
  /-- Z 2: Anfechtung oder Feststellungsklage nach § 7f Abs 1 oder § 7i Abs 2. -/
  | anfechtungOderFeststellung
  /-- Z 3: Schadenersatz nach § 7f Abs 1 letzter Satz. -/
  | schadenersatzNachBeendigung
  /-- Z 4: Belästigung nach § 7i Abs 1. -/
  | belaestigung
  /-- Z 5: Ansprüche nach § 7g (Verjährung, § 1486 ABGB) und § 7h (§ 1489 ABGB). -/
  | entgeltOderArbeitsbedingungen
  deriving DecidableEq, Repr

/-- § 7k Abs 2 Z 1 bis 5: die Frist. -/
def Anspruch.frist : Anspruch → Frist
  | .bewerbungOderAufstieg => .monate 6
  | .anfechtungOderFeststellung => .tage 14
  | .schadenersatzNachBeendigung => .monate 6
  | .belaestigung => .monate 12
  | .entgeltOderArbeitsbedingungen => .monate 36

/-- § 7k Abs 5: Nach Zustellung der Bestätigung bleibt bei Kündigung oder Entlassung jedenfalls noch
    eine Frist von 14 Tagen, sonst zumindest eine von drei Monaten. -/
def restfrist (kuendigungOderEntlassung : Bool) : Frist :=
  if kuendigungOderEntlassung then .tage 14 else .monate 3

/-- Der Verlauf einer Anfechtung nach § 7f Abs 1 in Tagen ab Zugang der Kündigung (Tag 0). -/
structure Verlauf where
  /-- Zugang der Kündigung. -/
  zugang : Nat := 0
  /-- Einleitung des Schlichtungsverfahrens (§ 7k Abs 1, Abs 4 Satz 1). -/
  einleitung : Option Nat := none
  /-- Zustellung der Bestätigung, dass keine Einigung erzielt wurde (§ 7k Abs 4 Satz 2). -/
  bestaetigung : Option Nat := none
  deriving DecidableEq, Repr

/-- Stand der Klage an einem Tag. -/
inductive KlageStatus where
  /-- Die Frist ist abgelaufen. -/
  | verfristet
  /-- Noch kein Schlichtungsverfahren: eine Klage ist unzulässig (§ 7k Abs 1); es muss binnen der
      Frist eingeleitet werden (OGH RS0126582). -/
  | schlichtungNoetig
  /-- Die Frist ist gehemmt oder die Bestätigung fehlt noch. -/
  | bestaetigungAbwarten
  /-- Die Klage ist zulässig und rechtzeitig. -/
  | zulaessig
  deriving DecidableEq, Repr

/-- § 7k Abs 1, 2 Z 2, 4 und 5: Stand der Anfechtungsklage am Tag `k`. Die Schlichtung muss binnen
    14 Tagen ab Zugang eingeleitet werden; nach Zustellung der Bestätigung bleiben 14 Tage (die Frist
    war nie länger, also bleibt es bei 14). -/
def klageStatus (v : Verlauf) (k : Nat) : KlageStatus :=
  match v.einleitung with
  | none => if k ≤ v.zugang + 14 then .schlichtungNoetig else .verfristet
  | some e =>
    if v.zugang + 14 < e then .verfristet
    else match v.bestaetigung with
      | none => .bestaetigungAbwarten
      | some b => if k < b then .bestaetigungAbwarten else if k ≤ b + 14 then .zulaessig else .verfristet

/-- § 7i Abs 1 Satz 2: Entschädigung für die persönliche Beeinträchtigung bei Belästigung, in Cent:
    angemessen, mindestens 1 000 Euro. -/
def entschaedigungBelaestigungCent (angemessenCent : Nat) : Nat := max angemessenCent 100000

/-- Ersatz bei diskriminierender Nichtbegründung (§ 7e Abs 1 Satz 2). -/
inductive Ersatz where
  /-- Z 1: mindestens der angegebene Betrag (zwei Monatsentgelte), in Cent. -/
  | mindestens (cent : Nat)
  /-- Z 2: bis zum angegebenen Betrag (500 Euro), in Cent. -/
  | hoechstens (cent : Nat)
  /-- Weder Z 1 noch Z 2: im Gesetz nicht beziffert (Vermögensschaden und Entschädigung nach
      § 7e Abs 1 Satz 1, Höhe offen). -/
  | nichtBeziffert
  deriving DecidableEq, Repr

/-- § 7e Abs 1 Satz 2 Z 1 und 2. -/
def ersatzNichtbegruendung (haetteStelleErhalten nurVerweigerungBewiesen : Bool)
    (monatsentgeltCent : Nat) : Ersatz :=
  if haetteStelleErhalten then .mindestens (2 * monatsentgeltCent)
  else if nurVerweigerungBewiesen then .hoechstens 50000
  else .nichtBeziffert

/-- Befund: Das Diskriminierungsverbot setzt keinen Grad der Behinderung voraus: Wer eine Behinderung
    nach § 3 hat, ist geschützt, auch mit einem Grad unter 50 vH, bei dem die Begünstigung nach § 2
    fehlt. Ebenso bei bloß vermuteter Behinderung (OGH RS0130640). -/
theorem schutz_ohne_grad :
    geschuetzt (behinderung 12 true) false = true ∧
    ({ grad := 30 } : Beschaeftigungspflicht.Person).beguenstigt = false ∧
    geschuetzt (behinderung 3 true) false = false ∧
    geschuetzt (behinderung 3 true) true = true ∧
    behinderung 7 false = false := by
  decide

/-- Befund: Außerhalb des Zustimmungsverfahrens entspricht der Weg dem Rechtsbehelf des GlBG. -/
theorem weg_wie_glbg (b : Beendigung) (diskr : Bool) (d : Kuendigung.Dienstverhaeltnis)
    (h : (b = .kuendigung && d.schutz) = false) :
    weg b diskr d = Weg.ofGlBG (GlBG.Beendigung.rechtsbehelf b diskr) := by
  simp [weg, h]

/-- Befund (§ 7f Abs 3): Für eine Kündigung, für die § 8 Abs 2 gilt, gibt es nie den Weg des § 7f
    Abs 1, gleich ob sie diskriminierend ist. -/
theorem geschuetzte_kuendigung_kein_7f (diskr : Bool) (d : Kuendigung.Dienstverhaeltnis)
    (h : d.schutz = true) : weg .kuendigung diskr d = .zustimmungsverfahren := by
  simp [weg, h]

/-- Befund: Die Entlassung eines geschützten Behinderten bleibt anfechtbar, wenn sie diskriminierend
    ist (§ 7f Abs 3 nennt nur Kündigungen). -/
theorem entlassung_bleibt_anfechtbar (d : Kuendigung.Dienstverhaeltnis) :
    weg .entlassung true d = .anfechtung := by
  simp [weg, GlBG.Beendigung.rechtsbehelf, Weg.ofGlBG]

/-- Befund: Ohne diskriminierenden Grund gibt es keinen Anspruch nach § 7f, außer im
    Zustimmungsverfahren (dort entscheidet der Behindertenausschuss). -/
theorem ohne_diskriminierung_kein_7f (b : Beendigung) (d : Kuendigung.Dienstverhaeltnis)
    (h : (b = .kuendigung && d.schutz) = false) :
    weg b false d = .keinAnspruchWeilNichtDiskriminierend := by
  rw [weg_wie_glbg b false d h, GlBG.Beendigung.ohne_diskriminierung_kein_anspruch]
  rfl

/-- Befund: Die Fristen entsprechen denen im GlBG: 14 Tage für die Anfechtung (§ 15 Abs 1a GlBG),
    sechs Monate für Schadenersatz. -/
theorem fristen_wie_glbg :
    GlBG.Beendigung.anfechtungsfrist .alter .kuendigung true
      = some Anspruch.anfechtungOderFeststellung.frist ∧
    GlBG.Beendigung.schadenersatzFrist = Anspruch.schadenersatzNachBeendigung.frist := by
  decide

/-- Befund: Die Anfechtung hat die kürzeste Frist aller Ansprüche. -/
theorem anfechtung_kuerzeste_frist (a : Anspruch) :
    Anspruch.anfechtungOderFeststellung.frist.inTagen ≤ a.frist.inTagen := by
  cases a <;> decide

/-- Befund: Nach der Bestätigung bleibt bei Kündigung weniger Zeit als im GlBG: dort bleiben bei der
    Sechs-Monats-Klage mindestens drei Monate, hier 14 Tage. -/
theorem restfrist_kuendigung_kuerzer_als_glbg :
    (restfrist true).inTagen < (GlBG.Beendigung.mindestRestfrist
      Anspruch.schadenersatzNachBeendigung.frist).inTagen ∧
    restfrist false = .monate 3 := by
  decide

/-- Befund: Eine zulässige Klage setzt das Schlichtungsverfahren und die Bestätigung voraus. -/
theorem klage_nie_ohne_schlichtung (v : Verlauf) (k : Nat) (h : klageStatus v k = .zulaessig) :
    v.einleitung.isSome = true ∧ v.bestaetigung.isSome = true := by
  unfold klageStatus at h
  cases he : v.einleitung with
  | none => simp [he] at h; split at h <;> simp at h
  | some e =>
    simp only [he] at h
    split at h
    · simp at h
    · cases hb : v.bestaetigung with
      | none => simp [hb] at h
      | some b => simp

/-- Befund: Wird das Schlichtungsverfahren erst nach den 14 Tagen eingeleitet, ist die Klage
    verfristet (OGH RS0126582), gleich wann die Bestätigung zugestellt wird. -/
theorem spaete_einleitung_verfristet (v : Verlauf) (e : Nat) (he : v.einleitung = some e)
    (h : v.zugang + 14 < e) (k : Nat) : klageStatus v k = .verfristet := by
  simp [klageStatus, he, h]

/-- Befund: Wird das Schlichtungsverfahren rechtzeitig (nicht vor dem Zugang, höchstens 14 Tage danach)
    eingeleitet und die Bestätigung zugestellt, ist die Klage noch 14 Tage nach der Zustellung
    zulässig, und dieser letzte Tag liegt nie vor dem 14. Tag ab Zugang: Die Hemmung verkürzt die Frist
    nie. -/
theorem schlichtung_verkuerzt_nie (v : Verlauf) (e b : Nat) (he : v.einleitung = some e)
    (hb : v.bestaetigung = some b) (h0 : v.zugang ≤ e) (h1 : e ≤ v.zugang + 14) (h2 : e ≤ b) :
    klageStatus v (b + 14) = .zulaessig ∧ v.zugang + 14 ≤ b + 14 := by
  have : ¬ v.zugang + 14 < e := by omega
  refine ⟨?_, by omega⟩
  simp [klageStatus, he, hb, this]

/-- Befund: Bei Belästigung gebühren mindestens 1 000 Euro (100 000 Cent). -/
theorem belaestigung_mindestens_1000 (angemessen : Nat) :
    100000 ≤ entschaedigungBelaestigungCent angemessen := by
  unfold entschaedigungBelaestigungCent
  omega

/-- Befund: Ist die angemessene Entschädigung höher als 1 000 Euro, gebührt sie. -/
theorem belaestigung_angemessen_hoeher (angemessen : Nat) (h : 100000 ≤ angemessen) :
    entschaedigungBelaestigungCent angemessen = angemessen := by
  unfold entschaedigungBelaestigungCent
  omega

/-- Beispiele für alle Ausgänge von `weg`. -/
example :
    let frei : Kuendigung.Dienstverhaeltnis := { dauerMonate := 12, beguenstigt := true }
    let geschuetzt : Kuendigung.Dienstverhaeltnis := { dauerMonate := 60, beguenstigt := true }
    weg .kuendigung true frei = .anfechtung ∧
    weg (.zeitablauf true) true frei = .feststellungUnbefristet ∧
    weg (.zeitablauf false) true frei = .nichtGeregelt ∧
    weg .kuendigung false frei = .keinAnspruchWeilNichtDiskriminierend ∧
    weg .kuendigung true geschuetzt = .zustimmungsverfahren ∧
    weg .entlassung true geschuetzt = .anfechtung := by
  decide

/-- Beispiele für alle Ausgänge von `klageStatus`: Zugang an Tag 0. Ohne Schlichtung am Tag 10
    noch nötig, am Tag 15 verfristet; Einleitung am Tag 7, Bestätigung am Tag 40: am Tag 20
    abwarten, am Tag 50 zulässig, am Tag 55 verfristet; Einleitung erst am Tag 20 verfristet. -/
example :
    klageStatus {} 10 = .schlichtungNoetig ∧
    klageStatus {} 15 = .verfristet ∧
    klageStatus { einleitung := some 7 } 20 = .bestaetigungAbwarten ∧
    klageStatus { einleitung := some 7, bestaetigung := some 40 } 20 = .bestaetigungAbwarten ∧
    klageStatus { einleitung := some 7, bestaetigung := some 40 } 50 = .zulaessig ∧
    klageStatus { einleitung := some 7, bestaetigung := some 40 } 55 = .verfristet ∧
    klageStatus { einleitung := some 20, bestaetigung := some 40 } 41 = .verfristet := by
  decide

/-- Beispiele zum Ersatz bei Nichtbegründung und zu den Fristen. -/
example :
    ersatzNichtbegruendung true false 300000 = .mindestens 600000 ∧
    ersatzNichtbegruendung false true 300000 = .hoechstens 50000 ∧
    ersatzNichtbegruendung false false 300000 = .nichtBeziffert ∧
    entschaedigungBelaestigungCent 50000 = 100000 ∧ entschaedigungBelaestigungCent 250000 = 250000 ∧
    festgestellt true false = true ∧ festgestellt true true = false ∧ festgestellt false false = false := by
  decide

end AustrianLawLean.BEinstG.Diskriminierung
