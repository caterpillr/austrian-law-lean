import AustrianLawLean.FinStrG.Abstimmung
import AustrianLawLean.FinStrG.Behoerden
import AustrianLawLean.FinStrG.Beschwerde
import AustrianLawLean.FinStrG.Verhandlung

/-!
# Das Verfahren vor dem Bundesfinanzgericht (§§ 157 bis 163, 169, 170 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 157 `NOR40178610`, § 158 `NOR40144935`, § 159 `NOR40205293`, § 160 `NOR40246349`, § 161 `NOR40161305`, § 162 `NOR40205294`, § 163 `NOR40218695`, § 169 `NOR40144945`, § 170 `NOR40161307`. Aus der Bundesabgabenordnung § 289 `NOR40145123`, aus dem Verwaltungsgerichtshofgesetz § 26 `NOR40228869`.

* **§ 157:** Soweit nichts Besonderes geregelt ist, gelten die Bestimmungen für das verwaltungsbehördliche Verfahren „sinngemäß“.
* **§ 159:** Der Amtsbeauftragte bleibt bestellt; wenn „erforderlich oder zweckmäßig“ oder wenn es noch keinen gibt, bestellt der Vorstand einen. Ist das Bundesministerium für Finanzen „belangte Behörde“, ist es selbst Partei.
* **§ 160 Abs 1:** Entschieden wird „nach vorangegangener mündlicher Verhandlung“, „es sei denn“, die Beschwerde ist zurückzuweisen, der Bescheid „bereits aufgrund der Aktenlage aufzuheben, das Verfahren einzustellen“ oder die Sache zurückzuverweisen.
* **§ 160 Abs 2 und 3:** Das Gericht „kann“ absehen, wenn a) „nur eine unrichtige rechtliche Beurteilung behauptet wird“, b) „nur die Höhe der Strafe bekämpft wird“, c) „eine 500 Euro nicht übersteigende Geldstrafe“ verhängt wurde oder d) die Beschwerde kein Erkenntnis betrifft, „und keine Partei“ die Verhandlung „in der Beschwerde beantragt hat“; außerdem (Abs 3), wenn die Parteien „ausdrücklich darauf bis zum Beginn der (fortgesetzten) Verhandlung verzichten“.
* **§ 160 Abs 4 und 5:** Die Verhandlung „ist öffentlich“. Unterbleibt sie nach Abs 2 oder 3, darf der Senat „im Umlaufwege“ beschließen, „wenn keines dieser Mitglieder widerspricht“.
* **§ 161 Abs 1 und 4:** Das Gericht entscheidet „grundsätzlich in der Sache selbst mit Erkenntnis“. Es „kann“ mit Beschluss aufheben und zurückverweisen, „wenn es umfangreiche Ergänzungen des Untersuchungsverfahrens für erforderlich hält“.
* **§ 161 Abs 2:** Anerkennt das Gericht das Eigentumsrecht eines Verfallsbeteiligten, „so ist der Verfall aufzuheben“ und auf Wertersatz zu erkennen; „werden Pfand- oder Zurückbehaltungsrechte anerkannt, so ist gleichfalls auf Wertersatz zu erkennen“.
* **§ 161 Abs 3:** Eine Änderung „zum Nachteil des Beschuldigten oder der Nebenbeteiligten ist nur bei Anfechtung durch den Amtsbeauftragten zulässig“. Wurde das Gesetz zum Nachteil eines anderen, „welcher keine Beschwerde eingebracht hat“, „unrichtig angewendet“, ist so vorzugehen, „als wäre auch von diesen Personen eine Beschwerde eingebracht worden“.
* **§ 162:** Inhalt der Entscheidung. **§ 163:** Zustellung an Amtsbeauftragten, belangte Behörde, Beschuldigten und zugezogene Nebenbeteiligte; ist das Bundesministerium belangt, an dieses und den Beschwerdeführer.
* **§ 169:** Die Finanzstrafbehörde kann „sowohl zugunsten als auch zum Nachteil“ Revision erheben. Die Frist beginnt „mit der Zustellung der Entscheidung an den Amtsbeauftragten“.
* **§ 170:** Schreib- und Rechenfehler „kann“ die Behörde „bis zum Eintritt der Verjährung der Strafbarkeit“ berichtigen. Die Oberbehörde kann Entscheidungen aus den Gründen des § 289 Abs 1 lit a bis d BAO aufheben, nicht aber die der Spruchsenate oder deren Vorsitzenden; das Bundesfinanzgericht seine eigenen, „wenn sie mit Revision“ oder „mit Beschwerde“ angefochten sind. Beides ist „nur innerhalb eines Jahres nach Eintritt der Rechtskraft“ zulässig, und niemand hat darauf „ein Anspruch“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 157 (48/0/2), § 158 (9/0/0), § 159 (2/0/0), § 160 (10/0/2), § 161 (136/0/0), § 162 (39/0/0), § 163 (4/0/0), § 169 (5/0/2), § 170 (12/0/2). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze, bei §§ 157 und 161 die zu den ersten 40 Dokumenten des VwGH. Das Bundesfinanzgericht ist nicht durchsucht. Die meisten Entscheidungen betreffen noch die Finanzstrafbehörde zweiter Instanz (bis Ende 2013).

* **VwGH 2009/16/0099** (X03) und **2000/14/0135** (X04): Das »Verschlimmerungsverbot gilt auch hinsichtlich der Ersatzfreiheitsstrafe«.
* **VwGH 2003/14/0086** (X03): Wer die Geldstrafe herabsetzt und die Ersatzfreiheitsstrafe unverändert lässt, verstößt dagegen.
* **VwGH 83/15/0161** (X02): Das Verbot »gilt nicht, wenn zunächst eine unzuständige Behörde entschieden hat und das Erkenntnis deshalb aufgehoben wurde«. Die Entscheidung »durch einen unrichtig zusammengesetzten Spruchsenat« steht dem gleich. Ergangen 1984.
* **VwGH 2006/14/0047** (X02): Auch »bei einer qualitativen Reduktion der strafbaren Handlung« darf die Strafe »nicht gleich belassen werden«.
* **VwGH 2008/15/0098** (X01): Die Rechtsmittelbehörde darf die Tat nicht auswechseln; »lediglich die Spruchfassung« zu präzisieren ist erlaubt.
* **VwGH 2007/15/0228** (X01): Maßgebend ist »die Sach- und Rechtslage zum Zeitpunkt der Erlassung ihrer Entscheidung«; ebenso 95/13/0158 (X01).
* **VwGH 2012/16/0123** (X02): Schreibt ein unvertretener Beschuldigter, er »möchte sich bei einer eventuellen Hauptverhandlung ausführlich erklären«, ist das ein Antrag auf mündliche Verhandlung.
* **VwGH 99/13/0149** (X03): Beweise sind nur zu wiederholen, »wenn dies zur Ermittlung des wahren Sachverhaltes notwendig ist«.
* **VwGH 88/13/0216** (X01): Wer die Beweiswürdigung der ersten Instanz übernimmt, »ohne auf das Vorbringen in der Berufung einzugehen«, begründet mangelhaft.
* **VwGH 2001/14/0184** (X01): Gibt es einen Zustellbevollmächtigten, kann »nicht an die Partei selbst rechtswirksam zugestellt werden«.
* **VwGH 98/14/0181** (X01): § 170 Abs 1 meint Fehler, »die in einem Auseinanderklaffen von tatsächlichem Bescheidwillen und formeller Erklärung des Bescheidwillens bestehen«.
* **VwGH Ra 2025/16/0042** (L01): Wird das Erkenntnis nach Erhebung der Revision berichtigt, prüft der VwGH die berichtigte Fassung.
* **VfGH G 5/88:** Rechtskräftig beendete Strafverfahren zum Nachteil des Beschuldigten wieder aufzurollen, ist nach dem Grundprinzip der Strafrechtsordnung »nur bei Vorliegen gesetzlich streng umrissener Wiederaufnahmsgründe im Tatsachenbereich« zulässig.

**Materialien** (Auslegungshilfe): ErläutRV 24 BlgNR XXV. GP, Zu Z 4 und 5: § 160 soll dem ‚gemäß Art. 47 Abs. 2 GRCh und Art. 6 Abs. 1 EMRK gewährleisteten Recht auf öffentliche mündliche Verhandlung Rechnung‘ tragen. ErläutRV 896 BlgNR XXV. GP, Zu Z 9 und 11: Die Einstellung aufgrund der Aktenlage ohne Verhandlung dient ‚der Verfahrensbeschleunigung ohne die Verteidigungsrechte zu beeinträchtigen‘. ErläutRV 190 BlgNR XXVI. GP, Zu Z 21: Ist das Bundesministerium belangt, ist es ‚und nicht der allfällig gemäß § 124 Abs. 2 bestellte Amtsbeauftragte Partei des Beschwerdeverfahrens‘. ErläutRV 2007 BlgNR XXIV. GP, Zu Z 55: Das Revisionsrecht der Behörde wird ‚durch den Amtsbeauftragten wahrgenommen‘.

## Befunde

* **In den vier Fällen des § 160 Abs 2 sichert nur ein Antrag in der Beschwerde die Verhandlung** (`antrag_sichert_verhandlung`): Das sind reine Rechtsfragen, die Strafhöhe, Geldstrafen bis 500 Euro und andere Bescheide als Erkenntnisse. Außerhalb davon ist auch ohne Antrag zu verhandeln, soweit Abs 1 keine Ausnahme macht. Zurückziehen lässt sich der Antrag nur, wenn die anderen Parteien zustimmen.
* **Beim Bundesfinanzgericht verhandelt auch der Einzelrichter öffentlich, der Einzelbeamte der Finanzstrafbehörde nie** (`einzelrichter_oeffentlich`).
* **Ein Erkenntnis des Spruchsenates ist vor der Aufsicht geschützt** (`finstrg_aufhebung_beispiele`): Die Oberbehörde darf nur Entscheidungen der Behörde ohne Senat aufheben.
* **Eine Beschwerde kann auch dem helfen, der keine erhoben hat** (`finstrg_beschwerde_fuer_andere_beispiele`): Sieht das Gericht, dass das Gesetz zu seinem Nachteil unrichtig angewendet wurde, muss es ihn so behandeln wie einen Beschwerdeführer.

## Auslegung

* **Verzicht einzelner Parteien:** § 160 Abs 3 verlangt den Verzicht durch „die Parteien“, das sind alle, auch der Amtsbeauftragte.
* **Ersatzfreiheitsstrafe von nur einem Tag bei sinkender Geldstrafe:** Lesart 1: Sie darf bleiben, weil ein kürzeres Maß als ein Tag nicht vorgesehen ist. Lesart 2: Nach dem VwGH darf sie nicht unverändert bleiben. `offen`.
* **Verfall wird durch Wertersatz ersetzt:** Lesart 1: Das ist erlaubt, wenn es § 161 Abs 2 anordnet, auch ohne Beschwerde des Bestraften. Lesart 2: Sonst ist der neue Wertersatz ein Nachteil. `strafeErlaubt` gibt `offen`; ob Abs 2 greift, sagt `verfallsfolge`.
* **Ausspruch über die Revision bei anderen Beschlüssen als der Zurückverweisung:** Lesart 1: § 162 Abs 3 zählt auf, welcher Spruch ihn enthalten muss, und nennt sie nicht. Lesart 2: Abs 2 stellt Erkenntnis und Beschluss gleich, der Ausspruch gehört in beide. `offen`; ob das VwGG ihn verlangt (§ 25a), ist hier nicht geprüft.
* **Der Antrag auf Verhandlung (§ 160 Abs 2):** Lesart 1: „und keine Partei“ und das Weitere gilt für lit a bis d. So stellt es das Gesetz dar: Die Worte stehen als Schlussteil unter der Aufzählung, nicht in lit d. Lesart 2: Sie gehören nur zu lit d. Gerechnet ist Lesart 1.
* **Antrag erst nach der Beschwerde:** Abs 2 nennt nur den Antrag „in der Beschwerde“. Ein späterer hindert das Gericht nicht; es kann trotzdem verhandeln.
* **Verhandlung trotz § 160 Abs 1:** Lesart 1: In den dort genannten Fällen muss sie unterbleiben. Lesart 2: Sie ist nur nicht nötig. `nichtNoetig` sagt nicht, dass sie verboten ist.
* **Antwortet ein Senatsmitglied nicht auf den Entwurf,** ist der Umlaufbeschluss `offen` wie beim Spruchsenat (`Abstimmung.umlaufbeschluss`).
* **Umlaufbeschluss, wenn die Verhandlung schon nach Abs 1 nicht nötig war:** Lesart 1: Abs 5 nennt nur Abs 2 und 3, es bleibt bei der Beratung. Lesart 2: Wo nicht einmal eine Verhandlung nötig ist, muss der Umlauf erst recht genügen. `offen`.
* **Aufhebung vor der Rechtskraft:** Lesart 1: § 170 Abs 4 begrenzt nur das Ende; schon vorher ist sie erlaubt. Lesart 2: Das Jahr „nach Eintritt der Rechtskraft“ ist die einzige zulässige Zeit. `offen`.
* **Das Jahr nach § 170 Abs 4 endet an einem freien Tag:** Lesart 1: Es läuft bis zum nächsten Werktag (§ 108 Abs 3 BAO über § 56 Abs 2). Lesart 2: Es begrenzt die Befugnis der Behörde und verlängert sich nicht. Dazwischen `offen`.
* **Andere Fehler als Schreib- und Rechenfehler:** § 170 Abs 1 erlaubt ihre Berichtigung nicht, verbietet aber auch keinen anderen Weg: `nichtGeregelt`.

## Zeitlicher Bereich

* `bfgVerhandlung` gilt seit 1. März 2014, davor `none` (andere Regel in `NOR40144937`). Die Einstellung ohne Verhandlung gilt seit 29. Dezember 2015 (`NOR40178611`), der Umlaufbeschluss seit 20. Juli 2022.
* Partei und Zustellung, wenn das Bundesministerium belangt ist: seit 15. August 2018 (`NOR40205293`) und seit 30. Dezember 2014 (`NOR40166772`). An die Behörde als belangte Behörde ist seit 23. Oktober 2019 zuzustellen; bis dahin wurde „im Wege der Finanzstrafbehörde“ zugestellt.
* Das übrige Modul gilt seit 1. Jänner 2014 (Bundesfinanzgericht). BGBl. I Nr. 13/2014 hat mit 1. März 2014 weitere Stellen geändert: Bis dahin schützte § 170 Abs 2 nur die Spruchsenate, nicht auch deren Vorsitzende, und nach Abs 3 durfte auch die Oberbehörde ihre eigenen angefochtenen Entscheidungen aufheben (`NOR40144946`); `aufhebung` ist davor `offen`. In § 157 fiel ein Fall ohne Verhandlung weg (`NOR40144934`), in § 162 Abs 3 der Hinweis auf die Beschwerde an den Verfassungsgerichtshof (`NOR40144939`); in § 161 Abs 4 wurde nur ein Wort berichtigt (`NOR40144938`).

## Nicht modelliert

* Amtshilfe der Finanzstrafbehörde (§ 158 Satz 1), Vertrauenspersonen und Verkündung (§ 160 Abs 4 Satz 3: wie `Verhandlung.vertrauenspersonen` und `Erkenntnis`), Beratung mit technischen Kommunikationsmitteln (§ 160 Abs 5 Satz 1: Ermessen des Vorsitzenden).
* Bindung der Behörde an die Rechtsansicht nach Zurückverweisung oder Aufhebung und die Rückkehr des Verfahrens in die frühere Lage (§ 161 Abs 4, § 170 Abs 4): Das Gesetz ordnet sie ohne Bedingung an.
* Ob eine Beweisaufnahme zu wiederholen ist (§ 158): Das hängt nur davon ab, ob es „zur Ermittlung des wahren Sachverhaltes notwendig ist“.
* Gebühren der Zeugen und Sachverständigen, Zwangsstrafen (§ 157), Abstimmung im Senat (§ 157 letzter Satz, `Spruchsenate.bfgSenat`), Form und Signatur der Ausfertigung (§ 162 Abs 2 lit g).
* Ob Art 6 EMRK oder Art 47 GRC eine Verhandlung auch dort verlangen, wo das Gericht nach § 160 Abs 2 absehen kann: Das hängt vom Einzelfall ab und ist nicht untersucht.
* Höhe und Aufteilung des Wertersatzes nach § 161 Abs 2 (§ 19, `Verfall`).
* Ob ein Aufhebungsgrund des § 289 BAO vorliegt (Eingabe) und ob eine Revision zulässig ist (Art 133 Abs 4 B-VG, § 25a VwGG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157 bis 163, 169, 170 FinStrG, § 289 BAO, § 26 VwGG (Verhandlung und Entscheidung des Bundesfinanzgerichts, Zustellung, Amtsrevision, Berichtigung und Aufhebung) | `antrag_sichert_verhandlung`, `finstrg_verschlimmerung_beispiele`, `finstrg_beschwerde_fuer_andere_beispiele`, `einzelrichter_oeffentlich`, `finstrg_bfg_verhandlung_beispiele`, `finstrg_aufhebung_beispiele`, `finstrg_amtsrevision_beispiele`

namespace AustrianLawLean.FinStrG.Beschwerdeverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao)

/-! ## Mündliche Verhandlung (§ 160) -/

/-- Umstände für oder gegen eine Verhandlung vor dem Bundesfinanzgericht. -/
structure Verhandlungslage where
  /-- Die Beschwerde ist zurückzuweisen. -/
  zurueckzuweisen : Bool
  /-- Der Bescheid ist schon aufgrund der Aktenlage aufzuheben. -/
  aufzuheben : Bool
  /-- Das Verfahren ist schon aufgrund der Aktenlage einzustellen. -/
  einzustellen : Bool
  /-- Die Sache wird nach § 161 Abs 4 zurückverwiesen. -/
  zurueckverweisung : Bool
  /-- Die Beschwerde richtet sich gegen ein Erkenntnis. -/
  erkenntnis : Bool
  /-- lit a: Es wird nur eine unrichtige rechtliche Beurteilung behauptet. -/
  nurRechtsfrage : Bool
  /-- lit b: Es wird nur die Höhe der Strafe bekämpft. -/
  nurStrafhoehe : Bool
  /-- lit c: Im angefochtenen Bescheid verhängte Geldstrafe in Cent; `none`: keine. -/
  geldstrafeCent : Option Nat
  /-- Schlussteil des Abs 2, für lit a bis d: Eine Partei hat die Verhandlung in der Beschwerde beantragt und den Antrag nicht mit Zustimmung der anderen zurückgezogen. -/
  beantragt : Bool
  /-- Abs 3: Alle Parteien haben ausdrücklich und spätestens bis zum Beginn der (fortgesetzten) Verhandlung verzichtet. -/
  alleRechtzeitigVerzichtet : Bool
  deriving DecidableEq, Repr

/-- Ob verhandelt wird. -/
inductive Verhandlungspflicht where
  /-- Es muss verhandelt werden. -/
  | noetig
  /-- Das Gericht kann davon absehen (Ermessen). -/
  | kannAbsehen
  /-- Abs 1: Eine Verhandlung ist nicht nötig. -/
  | nichtNoetig
  deriving DecidableEq, Repr

/-- § 160 Abs 1 bis 3: Muss das Bundesfinanzgericht mündlich verhandeln? `none` vor 1. März 2014. -/
def bfgVerhandlung (tag : Datum) (l : Verhandlungslage) : Option Verhandlungspflicht :=
  if !seit .bfgVerhandlung2014 tag then none
  else some <|
    if l.zurueckzuweisen || l.aufzuheben || (l.einzustellen && seit .rueckfall2015 tag) || l.zurueckverweisung then .nichtNoetig
    else
      let klein := match l.geldstrafeCent with
        | none => false
        | some c => decide (c ≤ 50000)
      if ((l.nurRechtsfrage || l.nurStrafhoehe || klein || !l.erkenntnis) && !l.beantragt) || l.alleRechtzeitigVerzichtet then .kannAbsehen else .noetig

/-- Musterfall: Beschwerde gegen ein Erkenntnis mit 5 000 Euro Geldstrafe, die Tat wird bestritten. -/
def musterLage : Verhandlungslage := ⟨false, false, false, false, true, false, false, some 500000, false, false⟩

/-- Beispiele zu jedem Grund, zur Grenze von 500 Euro und zu den Grenztagen 1. März 2014 und 29. Dezember 2015. -/
theorem finstrg_bfg_verhandlung_beispiele :
    let l := musterLage
    let v := bfgVerhandlung ⟨2026, 12, 23⟩
    v l = some .noetig ∧ v { l with zurueckzuweisen := true } = some .nichtNoetig ∧ v { l with aufzuheben := true } = some .nichtNoetig ∧ v { l with einzustellen := true } = some .nichtNoetig ∧ v { l with zurueckverweisung := true } = some .nichtNoetig ∧ v { l with nurRechtsfrage := true } = some .kannAbsehen ∧ v { l with nurStrafhoehe := true } = some .kannAbsehen ∧
    v { l with geldstrafeCent := some 50000 } = some .kannAbsehen ∧ v { l with geldstrafeCent := some 50001 } = some .noetig ∧ v { l with geldstrafeCent := some 50000, beantragt := true } = some .noetig ∧ v { l with nurRechtsfrage := true, beantragt := true } = some .noetig ∧ v { l with nurStrafhoehe := true, beantragt := true } = some .noetig ∧ v { l with beantragt := true, alleRechtzeitigVerzichtet := true } = some .kannAbsehen ∧ v { l with alleRechtzeitigVerzichtet := true } = some .kannAbsehen ∧ v { l with geldstrafeCent := none } = some .noetig ∧
    v { l with erkenntnis := false, geldstrafeCent := none } = some .kannAbsehen ∧ v { l with erkenntnis := false, geldstrafeCent := none, beantragt := true } = some .noetig ∧
    bfgVerhandlung ⟨2014, 2, 28⟩ l = none ∧ bfgVerhandlung ⟨2014, 3, 1⟩ l = some .noetig ∧ bfgVerhandlung ⟨2015, 12, 28⟩ { l with einzustellen := true } = some .noetig ∧ bfgVerhandlung ⟨2015, 12, 29⟩ { l with einzustellen := true } = some .nichtNoetig := by
  decide +kernel

/-- **Befund** (§ 160 Abs 2): Ist die Verhandlung in der Beschwerde beantragt, kann das Gericht nur absehen, wenn alle Parteien verzichten. -/
theorem antrag_sichert_verhandlung (tag : Datum) (l : Verhandlungslage) (h : l.beantragt = true) (hv : l.alleRechtzeitigVerzichtet = false) : bfgVerhandlung tag l ≠ some .kannAbsehen := by
  unfold bfgVerhandlung
  simp only [h, hv, Bool.not_true, Bool.and_false, Bool.or_false]
  repeat' split
  all_goals simp_all

/-- **Befund** (§ 160 Abs 4): Ohne Ausschlussgrund verhandelt das Bundesfinanzgericht öffentlich, auch wenn ein Einzelrichter entscheidet; es gelten die Gründe des § 127 Abs 2 wie vor dem Spruchsenat. Der Einzelbeamte der Finanzstrafbehörde verhandelt nie öffentlich. -/
theorem einzelrichter_oeffentlich (tag : Datum) (l : Verhandlung.Ausschlusslage) :
    Behoerden.entscheider ⟨2026, 12, 23⟩ .erkenntnisEinzelorgan false false = some .einzelrichter ∧ Verhandlung.nichtOeffentlich ⟨2026, 12, 23⟩ true Verhandlung.musterOeffentlich = .nein ∧ Verhandlung.nichtOeffentlich ⟨2026, 12, 23⟩ true { Verhandlung.musterOeffentlich with geheimnis := .ja } = .ja ∧ Verhandlung.nichtOeffentlich tag false l = .ja :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, rfl⟩

/-- Weshalb eine mündliche Verhandlung unterblieb oder nicht. -/
inductive Verhandlungsgang where
  | verhandelt
  /-- Sie unterblieb nach § 160 Abs 2 oder 3 (Ermessen oder Verzicht). -/
  | abgesehen
  /-- Sie war nach § 160 Abs 1 nicht nötig, etwa bei einer Zurückweisung. -/
  | nichtNoetig
  deriving DecidableEq, Repr

/-- § 160 Abs 5 Satz 2: Ersetzt der Umlauf Beratung und Beschluss des Senates? `a`, `b`, `c`: Antworten der anderen drei Senatsmitglieder. Abs 5 nennt nur Abs 2 und 3. Nach einer Verhandlung bleibt es bei der Beratung aller Mitglieder (§ 131 Abs 1 über § 157); für die Fälle des Abs 1 sagt das Gesetz nichts: `offen`. `none` vor 20. Juli 2022. -/
def bfgUmlaufbeschluss (tag : Datum) (g : Verhandlungsgang) (a b c : Abstimmung.Antwort) : Option Wertung :=
  let antworten := [a, b, c]
  if !seit .aufnahme2022 tag then none
  else some <| if g = .verhandelt || antworten.contains .widerspruch then .nein else if g = .abgesehen && antworten.all (· == .zustimmung) then .ja else .offen

/-- Beispiele und Grenztag 20. Juli 2022. -/
theorem finstrg_bfg_umlauf_beispiele :
    let u := bfgUmlaufbeschluss ⟨2026, 12, 23⟩
    u .abgesehen .zustimmung .zustimmung .zustimmung = some .ja ∧ u .abgesehen .zustimmung .widerspruch .zustimmung = some .nein ∧ u .abgesehen .widerspruch .zustimmung .zustimmung = some .nein ∧ u .abgesehen .zustimmung .zustimmung .keine = some .offen ∧ u .verhandelt .zustimmung .zustimmung .zustimmung = some .nein ∧
    u .nichtNoetig .zustimmung .zustimmung .zustimmung = some .offen ∧ bfgUmlaufbeschluss ⟨2022, 7, 19⟩ .abgesehen .zustimmung .zustimmung .zustimmung = none ∧ bfgUmlaufbeschluss ⟨2022, 7, 20⟩ .abgesehen .zustimmung .zustimmung .zustimmung = some .ja := by
  decide +kernel

/-! ## Amtspartei und Entscheidung (§§ 159, 161) -/

/-- Wer der Beschwerde auf Seite der Behörde gegenübersteht. -/
inductive Amtspartei where
  /-- Der schon bestellte Amtsbeauftragte. -/
  | bisherigerAmtsbeauftragter
  /-- Der Vorstand hat bei der Vorlage einen zu bestellen. -/
  | neuZuBestellen
  | bundesministerium
  | offen
  deriving DecidableEq, Repr

/-- § 159: Wer vertritt die Behörde? `bmf`: Belangt ist das Bundesministerium für Finanzen (Regel seit 15. August 2018); `bestellt`: Es gibt schon einen Amtsbeauftragten; `anderer`: Ein anderer ist erforderlich oder zweckmäßig. -/
def amtspartei (tag : Datum) (bmf bestellt : Bool) (anderer : Wertung) : Amtspartei :=
  if bmf then (if seit .milderung2018 tag then .bundesministerium else .offen)
  else if !bestellt then .neuZuBestellen
  else match anderer with
    | .ja => .neuZuBestellen
    | .nein => .bisherigerAmtsbeauftragter
    | .offen => .offen

/-- Beispiele und Grenztag 15. August 2018. -/
theorem finstrg_amtspartei_beispiele :
    let a := amtspartei ⟨2026, 12, 23⟩
    a false true .nein = .bisherigerAmtsbeauftragter ∧ a false true .ja = .neuZuBestellen ∧ a false false .nein = .neuZuBestellen ∧ a false true .offen = .offen ∧ a true true .nein = .bundesministerium ∧ amtspartei ⟨2018, 8, 14⟩ true true .nein = .offen ∧ amtspartei ⟨2018, 8, 15⟩ true true .nein = .bundesministerium := by
  decide +kernel

/-- Wie das Bundesfinanzgericht entscheidet. -/
inductive Entscheidung where
  /-- Beschluss: Die Beschwerde wird zurückgewiesen (§ 156). -/
  | zurueckweisung
  /-- Erkenntnis in der Sache: abändern, aufheben, für rechtswidrig erklären oder abweisen. -/
  | inDerSache
  /-- Das Gericht kann mit Beschluss aufheben und an die Behörde zurückverweisen oder selbst in der Sache entscheiden. -/
  | wahlZurueckverweisung
  | offen
  deriving DecidableEq, Repr

/-- § 161 Abs 1 und 4. `zurueckzuweisen`: Die Beschwerde ist unzulässig oder verspätet; `umfangreich`: Umfangreiche Ergänzungen des Untersuchungsverfahrens sind erforderlich. -/
def entscheidung (zurueckzuweisen : Bool) (umfangreich : Wertung) : Entscheidung :=
  if zurueckzuweisen then .zurueckweisung
  else match umfangreich with
    | .ja => .wahlZurueckverweisung
    | .nein => .inDerSache
    | .offen => .offen

/-- Ausgewiesen (alle Ausgänge). -/
theorem finstrg_bfg_entscheidung_beispiele : entscheidung true .ja = .zurueckweisung ∧ entscheidung false .nein = .inDerSache ∧ entscheidung false .ja = .wahlZurueckverweisung ∧ entscheidung false .offen = .offen := by
  decide

/-- Was dem Bestraften auferlegt ist. -/
structure Strafe where
  geldCent : Nat
  ersatzTage : Nat
  /-- Neben der Geldstrafe verhängte Freiheitsstrafe. -/
  freiheitTage : Nat
  verfall : Bool
  wertersatzCent : Nat
  deriving DecidableEq, Repr

/-- Weshalb neu entschieden wird. -/
inductive Anlass where
  /-- Nur der Beschuldigte oder Nebenbeteiligte haben angefochten; ebenso nach einer Zurückverweisung (Abs 4). -/
  | ohneAmtsbeauftragten
  /-- Der Amtsbeauftragte hat (auch) angefochten. -/
  | amtsbeauftragter
  /-- Das erste Erkenntnis wurde aufgehoben, weil eine unzuständige Behörde oder ein falsch zusammengesetzter Spruchsenat entschieden hatte (VwGH 83/15/0161). -/
  | nachUnzustaendigkeit
  deriving DecidableEq, Repr

/-- § 161 Abs 3 Satz 1 mit VwGH 99/15/0154, 2003/14/0086, 2006/14/0047 und 83/15/0161: Darf statt der Strafe `alt` die Strafe `neu` verhängt werden? `ja` heißt nur, dass das Verschlechterungsverbot nicht entgegensteht; der Strafrahmen gilt immer. `wenigerSchuldig`: Der Schuldspruch bleibt hinter dem angefochtenen zurück; dann darf die Strafe nicht gleich bleiben. Ohne Anfechtung des Amtsbeauftragten darf kein Teil steigen, und mit der Geldstrafe muss auch die Ersatzfreiheitsstrafe sinken; beträgt sie schon nur einen Tag, ist das `offen`, ebenso Wertersatz anstelle des Verfalls (Kopf, Auslegung). -/
def strafeErlaubt (a : Anlass) (wenigerSchuldig : Bool) (alt neu : Strafe) : Wertung :=
  if a ≠ .ohneAmtsbeauftragten then .ja
  else
    let geldSinkt := decide (neu.geldCent < alt.geldCent)
    let ersatzBleibt := decide (neu.ersatzTage = alt.ersatzTage)
    let wertersatzStattVerfall := alt.verfall && !neu.verfall
    if decide (alt.geldCent < neu.geldCent) || decide (alt.ersatzTage < neu.ersatzTage) || decide (alt.freiheitTage < neu.freiheitTage) || (neu.verfall && !alt.verfall) || (decide (alt.wertersatzCent < neu.wertersatzCent) && !wertersatzStattVerfall) then .nein
    else if geldSinkt && ersatzBleibt && decide (1 < alt.ersatzTage) then .nein
    else if wenigerSchuldig && !geldSinkt && decide (neu.freiheitTage = alt.freiheitTage) then .nein
    else if (geldSinkt && ersatzBleibt && decide (alt.ersatzTage = 1)) || decide (alt.wertersatzCent < neu.wertersatzCent) then .offen
    else .ja

/-- Beispiele zu jedem Teil der Strafe: angefochten sind 5 000 Euro, zehn Tage Ersatzfreiheitsstrafe, 30 Tage Freiheitsstrafe. -/
theorem finstrg_verschlimmerung_beispiele :
    let a : Strafe := ⟨500000, 10, 30, false, 0⟩
    let v : Strafe := { a with verfall := true }
    let w : Strafe := { a with wertersatzCent := 100000 }
    let s := strafeErlaubt .ohneAmtsbeauftragten false
    let m := strafeErlaubt .ohneAmtsbeauftragten true a
    s a a = .ja ∧ s a { a with geldCent := 500001 } = .nein ∧ s a { a with ersatzTage := 11 } = .nein ∧ s a { a with freiheitTage := 31 } = .nein ∧ s a v = .nein ∧ s v v = .ja ∧ s v a = .ja ∧ s a { a with wertersatzCent := 1 } = .nein ∧ s w w = .ja ∧ s w a = .ja ∧ s v w = .offen ∧ s v { v with wertersatzCent := 1 } = .nein ∧
    s a { a with geldCent := 400000, ersatzTage := 8 } = .ja ∧ s a { a with geldCent := 400000 } = .nein ∧ s a { a with ersatzTage := 8 } = .ja ∧ s a { a with freiheitTage := 20 } = .ja ∧
    m a = .nein ∧ m { a with geldCent := 400000, ersatzTage := 8 } = .ja ∧ m { a with freiheitTage := 20 } = .ja ∧ m { a with ersatzTage := 8 } = .nein ∧
    s ⟨50000, 1, 0, false, 0⟩ ⟨40000, 1, 0, false, 0⟩ = .offen ∧ s ⟨50000, 1, 0, false, 0⟩ ⟨50000, 1, 0, false, 0⟩ = .ja ∧ s ⟨50000, 2, 0, false, 0⟩ ⟨40000, 2, 0, false, 0⟩ = .nein ∧ s ⟨50000, 0, 0, false, 0⟩ ⟨40000, 0, 0, false, 0⟩ = .ja ∧
    strafeErlaubt .amtsbeauftragter false a { a with geldCent := 900000, ersatzTage := 20 } = .ja ∧ strafeErlaubt .nachUnzustaendigkeit true a { v with geldCent := 900000 } = .ja := by
  decide

/-- § 161 Abs 3 Satz 2: Ist jemand, der selbst keine Beschwerde eingebracht hat, so zu behandeln, als hätte er es getan? `inBehandlung`: Über die Beschwerde eines anderen wird in der Sache entschieden; `beteiligt`: Er ist Beschuldigter oder Nebenbeteiligter desselben Verfahrens; `unrichtig`: Das Gesetz wurde zu seinem Nachteil unrichtig angewendet. Das Gericht muss das von sich aus tun. -/
def alsHaetteErBeschwerde (inBehandlung beteiligt : Bool) (unrichtig : Wertung) : Wertung := Wertung.und (Wertung.ofBool (inBehandlung && beteiligt)) unrichtig

/-- **Befund** und Beispiele. Mit der Strafe des anderen gilt dann dasselbe wie für einen Beschwerdeführer: Sie darf nicht steigen. -/
theorem finstrg_beschwerde_fuer_andere_beispiele :
    alsHaetteErBeschwerde true true .ja = .ja ∧ alsHaetteErBeschwerde false true .ja = .nein ∧ alsHaetteErBeschwerde true false .ja = .nein ∧ alsHaetteErBeschwerde true true .nein = .nein ∧ alsHaetteErBeschwerde true true .offen = .offen := by
  decide

/-- Was nach § 161 Abs 2 mit einem angefochtenen Verfall geschieht. -/
inductive Verfallsfolge where
  /-- Abs 2 ändert nichts; ob der Verfall aus anderen Gründen fällt, ist nach Abs 1 zu entscheiden. -/
  | unveraendert
  /-- Der Verfall ist aufzuheben und auf Wertersatz zu erkennen. Täter, andere Beteiligte und Hehler, die ihn leisten müssen, haben die Stellung eines Beschuldigten, auch ohne eigene Beschwerde. -/
  | wertersatzStattVerfall
  /-- Pfand- oder Zurückbehaltungsrechte sind anerkannt; „gleichfalls“ ist auf Wertersatz zu erkennen. Dass der Verfall aufzuheben ist, sagt das Gesetz hier nicht. -/
  | wertersatzWegenPfandrechts
  | offen
  deriving DecidableEq, Repr

/-- § 161 Abs 2; ebenso § 166 Abs 5 im wiederaufgenommenen Verfahren (dort ohne den Satz über die Stellung als Beschuldigter). `eigentum`: Das Eigentumsrecht eines Verfallsbeteiligten wird anerkannt; `pfand`: Pfand- oder Zurückbehaltungsrechte werden anerkannt. -/
def verfallsfolge (eigentum pfand : Wertung) : Verfallsfolge :=
  match eigentum, pfand with
  | .ja, _ => .wertersatzStattVerfall
  | .nein, .ja => .wertersatzWegenPfandrechts
  | .nein, .nein => .unveraendert
  | _, _ => .offen

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_verfallsfolge_faelle :
    verfallsfolge .ja .ja = .wertersatzStattVerfall ∧ verfallsfolge .ja .nein = .wertersatzStattVerfall ∧ verfallsfolge .ja .offen = .wertersatzStattVerfall ∧ verfallsfolge .nein .ja = .wertersatzWegenPfandrechts ∧ verfallsfolge .nein .nein = .unveraendert ∧ verfallsfolge .nein .offen = .offen ∧
    verfallsfolge .offen .ja = .offen ∧ verfallsfolge .offen .nein = .offen ∧ verfallsfolge .offen .offen = .offen := by
  decide

/-! ## Inhalt und Zustellung (§§ 162, 163) -/

/-- Teile der Entscheidung des Bundesfinanzgerichts (§ 162 Abs 2 bis 4). -/
inductive Bestandteil where
  | richter
  | verhandlungsleiterUndSchriftfuehrer
  /-- Namen des Senatsvorsitzenden, der übrigen Mitglieder und des Amtsbeauftragten. -/
  | senatUndAmtsbeauftragter
  | beschwerdefuehrerUndVerteidiger
  | angefochtenerBescheid
  | spruch
  /-- Ausspruch im Spruch, ob eine Revision zulässig ist. -/
  | zulaessigkeitDerRevision
  | begruendung
  | zahlungsaufforderung
  | unterschrift
  | datum
  /-- Belehrung über Beschwerde an den Verfassungsgerichtshof und Revision, mit Fristen, Vertretung und Gebühren. -/
  | belehrung
  deriving DecidableEq, Repr

/-- Form der Entscheidung. -/
inductive Entscheidungsform where
  | erkenntnis
  /-- Beschluss, der aufhebt und zurückverweist (§ 161 Abs 4). -/
  | zurueckverweisung
  | andererBeschluss
  deriving DecidableEq, Repr

/-- § 162 Abs 2 bis 4: Muss die Entscheidung den Teil enthalten? `zahlung`: Sie verpflichtet zu einer Zahlung. Abs 2 gilt nur „soweit zutreffend“. Den Ausspruch über die Revision verlangt Abs 3 bei der Entscheidung in der Sache und bei der Zurückverweisung; die Belehrung verlangt Abs 4 nur bei „Erkenntnissen“. Im Übrigen `offen`. -/
def bfgBraucht (senat verhandlung : Bool) (form : Entscheidungsform) (zahlung : Bool) : Bestandteil → Wertung
  | .richter | .beschwerdefuehrerUndVerteidiger | .angefochtenerBescheid | .spruch | .begruendung | .unterschrift | .datum => .ja
  | .verhandlungsleiterUndSchriftfuehrer => Wertung.ofBool verhandlung
  | .senatUndAmtsbeauftragter => Wertung.ofBool senat
  | .zahlungsaufforderung => Wertung.ofBool zahlung
  | .zulaessigkeitDerRevision => if form = .andererBeschluss then .offen else .ja
  | .belehrung => if form = .erkenntnis then .ja else .offen

/-- Beispiele: Erkenntnis eines Senates nach Verhandlung, Zurückverweisung und anderer Beschluss eines Einzelrichters. -/
theorem finstrg_bfg_bestandteile_beispiele :
    let teile : List Bestandteil := [.richter, .verhandlungsleiterUndSchriftfuehrer, .senatUndAmtsbeauftragter, .beschwerdefuehrerUndVerteidiger, .angefochtenerBescheid, .spruch, .zulaessigkeitDerRevision, .begruendung, .zahlungsaufforderung, .unterschrift, .datum, .belehrung]
    teile.map (bfgBraucht true true .erkenntnis true) = [.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja] ∧ teile.map (bfgBraucht false false .zurueckverweisung false) = [.ja, .nein, .nein, .ja, .ja, .ja, .ja, .ja, .nein, .ja, .ja, .offen] ∧
    teile.map (bfgBraucht false false .andererBeschluss false) = [.ja, .nein, .nein, .ja, .ja, .ja, .offen, .ja, .nein, .ja, .ja, .offen] := by
  decide

/-- Wem eine Ausfertigung zuzustellen ist. -/
inductive Empfaenger where
  | amtsbeauftragter
  | finanzstrafbehoerde
  | beschuldigter
  /-- Nach § 122 zugezogene Nebenbeteiligte. -/
  | nebenbeteiligte
  | bundesministerium
  | beschwerdefuehrer
  deriving DecidableEq, Repr

/-- § 163 Abs 1: Empfänger der Ausfertigungen seit 23. Oktober 2019. `bmf`: Belangt ist das Bundesministerium für Finanzen; `nebenbeteiligte`: Es sind welche zugezogen. -/
def empfaenger (bmf nebenbeteiligte : Bool) : List Empfaenger :=
  if bmf then [.bundesministerium, .beschwerdefuehrer] else [.amtsbeauftragter, .finanzstrafbehoerde, .beschuldigter] ++ if nebenbeteiligte then [.nebenbeteiligte] else []

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_empfaenger_faelle :
    empfaenger false false = [.amtsbeauftragter, .finanzstrafbehoerde, .beschuldigter] ∧ empfaenger false true = [.amtsbeauftragter, .finanzstrafbehoerde, .beschuldigter, .nebenbeteiligte] ∧ empfaenger true false = [.bundesministerium, .beschwerdefuehrer] ∧ empfaenger true true = [.bundesministerium, .beschwerdefuehrer] := by
  decide

/-! ## Revision der Behörde (§ 169) -/

/-- § 169 mit § 26 Abs 1 VwGG: Letzter Tag der Revision der Finanzstrafbehörde: sechs Wochen ab der Zustellung an den Amtsbeauftragten. Wann die Behörde selbst die Ausfertigung bekam, zählt nicht. `none` vor 1. Jänner 2014. -/
def amtsrevisionBis (k : AVG.Fristen.Kalender) (zustellungAmtsbeauftragter : Datum) : Option Datum :=
  if !seit .bundesfinanzgericht2014 zustellungAmtsbeauftragter then none else some (Datum.ofTag (BAO.Fristen.fristEnde k (.wochen 6) zustellungAmtsbeauftragter))

/-- Beispiele: Zustellung am 4. November 2026, Revision bis 16. Dezember; Zustellung am 13. November, wegen des Feiertags am 25. Dezember bis Montag, 28. Dezember. -/
theorem finstrg_amtsrevision_beispiele : amtsrevisionBis AVG.Fristen.kalender2026 ⟨2026, 11, 4⟩ = some ⟨2026, 12, 16⟩ ∧ amtsrevisionBis AVG.Fristen.kalender2026 ⟨2026, 11, 13⟩ = some ⟨2026, 12, 28⟩ ∧ amtsrevisionBis AVG.Fristen.kalender2026 ⟨2013, 12, 31⟩ = none ∧ amtsrevisionBis AVG.Fristen.kalender2026 ⟨2014, 1, 1⟩ = some ⟨2014, 2, 12⟩ := by
  decide +kernel

/-! ## Berichtigung und Aufhebung (§ 170) -/

/-- Art des Fehlers. -/
inductive Fehler where
  /-- Schreib- oder Rechenfehler. -/
  | schreibOderRechenfehler
  /-- Andere tatsächliche Unrichtigkeit, die offenbar auf einem ähnlichen Versehen beruht. -/
  | aehnlichesVersehen
  /-- Jeder andere, etwa eine falsche rechtliche Beurteilung. -/
  | anderer
  deriving DecidableEq, Repr

/-- Darf berichtigt werden? -/
inductive Berichtigung where
  /-- Die Behörde kann berichtigen; einen Anspruch darauf hat niemand. -/
  | erlaubt
  /-- Die Strafbarkeit ist verjährt. -/
  | zuSpaet
  /-- § 170 Abs 1 erfasst den Fehler nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 170 Abs 1. `verjaehrt`: Die Verjährung der Strafbarkeit ist eingetreten (`Verjaehrung.verjaehrt`). -/
def berichtigung (f : Fehler) (verjaehrt : Wertung) : Berichtigung :=
  if f = .anderer then .nichtGeregelt
  else match verjaehrt with
    | .nein => .erlaubt
    | .ja => .zuSpaet
    | .offen => .offen

/-- Ausgewiesen (alle Ausgänge). -/
theorem finstrg_entscheidung_berichtigen_beispiele :
    berichtigung .schreibOderRechenfehler .nein = .erlaubt ∧ berichtigung .aehnlichesVersehen .nein = .erlaubt ∧ berichtigung .schreibOderRechenfehler .ja = .zuSpaet ∧ berichtigung .aehnlichesVersehen .offen = .offen ∧ berichtigung .anderer .nein = .nichtGeregelt := by
  decide

/-- Wer eine Entscheidung nach § 170 Abs 2 oder 3 aufheben will. -/
inductive Aufhebender where
  /-- Die Oberbehörde. `vomSenat`: Die Entscheidung stammt von einem Spruchsenat oder dessen Vorsitzendem. -/
  | oberbehoerde (vomSenat : Bool)
  /-- Das Bundesfinanzgericht seine eigene. `angefochten`: mit Revision oder mit Beschwerde an den Verfassungsgerichtshof. -/
  | bundesfinanzgericht (angefochten : Bool)
  deriving DecidableEq, Repr

/-- Ob aufgehoben werden darf. -/
inductive Aufhebung where
  /-- Die Aufhebung liegt im Ermessen; einen Anspruch darauf hat niemand. -/
  | erlaubt
  /-- § 170 verbietet sie: Entscheidung eines Spruchsenates, oder das Jahr ist vorbei. -/
  | verboten
  /-- § 170 räumt sie nicht ein, weil ein Grund oder die Anfechtung fehlt. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 170 Abs 2 bis 4: Darf die Entscheidung am Tag `heute` aufgehoben werden? `grund`: Es liegt ein Grund nach § 289 Abs 1 lit a bis d BAO vor: rechtswidriger Inhalt, unzuständiges oder falsch zusammengesetztes Organ, unrichtiger Sachverhalt oder verletzte Verfahrensvorschriften; `rechtskraft`: `none`, solange sie nicht eingetreten ist. Endet das Jahr an einem freien Tag, ist die Aufhebung bis zum nächsten Werktag `offen`; vor 1. März 2014 galt eine andere Fassung: `offen`. -/
def aufhebung (a : Aufhebender) (grund : Wertung) (rechtskraft : Option Datum) (heute : Datum) : Aufhebung :=
  let inDerZeit : Wertung := match rechtskraft with
    | none => .offen
    | some r => rechtzeitigMitOderOhneVerschiebungBao (Datum.plusJahre r 1) heute
  if !seit .bfgVerhandlung2014 heute then .offen
  else if a = .oberbehoerde true || inDerZeit = .nein then .verboten
  else if a = .bundesfinanzgericht false || grund = .nein then .nichtGeregelt
  else if grund = .offen || inDerZeit = .offen then .offen
  else .erlaubt

/-- Beispiele: Rechtskraft am 9. Dezember 2025, Aufhebung bis 9. Dezember 2026; Rechtskraft am 5. Dezember 2025, das Jahr endet an einem Samstag. -/
theorem finstrg_aufhebung_beispiele :
    let e := aufhebung
    let r : Option Datum := some ⟨2025, 12, 9⟩
    e (.oberbehoerde false) .ja r ⟨2026, 12, 9⟩ = .erlaubt ∧ e (.oberbehoerde false) .ja r ⟨2026, 12, 10⟩ = .verboten ∧ e (.oberbehoerde true) .ja r ⟨2026, 12, 9⟩ = .verboten ∧ e (.bundesfinanzgericht true) .ja r ⟨2026, 12, 9⟩ = .erlaubt ∧ e (.bundesfinanzgericht false) .ja r ⟨2026, 12, 9⟩ = .nichtGeregelt ∧
    e (.oberbehoerde false) .nein r ⟨2026, 12, 9⟩ = .nichtGeregelt ∧ e (.oberbehoerde false) .offen r ⟨2026, 12, 9⟩ = .offen ∧ e (.oberbehoerde false) .ja none ⟨2026, 12, 9⟩ = .offen ∧
    e (.oberbehoerde false) .ja (some ⟨2025, 12, 5⟩) ⟨2026, 12, 5⟩ = .erlaubt ∧ e (.oberbehoerde false) .ja (some ⟨2025, 12, 5⟩) ⟨2026, 12, 7⟩ = .offen ∧ e (.oberbehoerde false) .ja (some ⟨2025, 12, 5⟩) ⟨2026, 12, 8⟩ = .verboten ∧
    e (.oberbehoerde true) .ja (some ⟨2014, 1, 7⟩) ⟨2014, 2, 28⟩ = .offen ∧ e (.oberbehoerde true) .ja (some ⟨2014, 1, 7⟩) ⟨2014, 3, 1⟩ = .verboten := by
  decide +kernel

end AustrianLawLean.FinStrG.Beschwerdeverfahren
