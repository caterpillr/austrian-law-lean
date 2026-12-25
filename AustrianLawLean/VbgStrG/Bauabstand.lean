import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Vorarlberger Straßengesetz: Bauabstand (§ 43), Einfriedungen (§ 44 Abs 2) und Bäume (§ 45 Abs 1)

Keine Rechtsauskunft. Siehe README.

Auf Bundesstraßen findet das Gesetz keine Anwendung (§ 1 Abs 2); das Modell sagt für sie (BStG 1971) nichts.

Fassung: RIS, Landesrecht Vorarlberg, ‚Gesamte Rechtsvorschrift für Straßengesetz, Fassung vom 23.12.2026‘ (Abruf des Gesamttextes).
Gesetzesnummer 20000752, Neukundmachung „LGBl.Nr. 79/2012“, zuletzt geändert durch „LGBl.Nr. 44/2025“. § 43 und § 44 tragen den
Fassungsvermerk „LGBl.Nr. 44/2013“ (Sammelnovelle, Gerichtsanpassung). Dokumentnummern: § 43 `LVB40009721`, § 44 `LVB40009722`, § 45
`LVB40009723`. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Vorarlberg.

Zitate:
* **§ 43 Abs 1:** „Soweit im Bebauungsplan oder in einer Verordnung über die Art der Bebauung nichts anderes bestimmt ist, dürfen an Landesstraßen innerhalb einer Entfernung von 6 m und an den übrigen öffentlichen Straßen innerhalb einer Entfernung von 4 m keine Bauwerke oder sonstigen Anlagen errichtet werden. Diese Entfernung ist von der Grenze des Straßengrundstückes zu messen. Falls die Straße kein eigenes Grundstück bildet, ist die Entfernung vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im Gelände eingeschnittenen Straßen von der oberen Einschnittsböschungskante und mangels Gräben oder Böschungen von der äußeren Begrenzungslinie der Straßenbankette zu messen.“
* **§ 43 Abs 3:** „Die Unterschreitung der im Abs. 1 angeführten Abstände bedarf der Zustimmung des Straßenerhalters. Diese ist zu erteilen, wenn sich dadurch keine ungünstigen Rückwirkungen für die Straßenbenützer ergeben; erforderlichenfalls ist die Zustimmung an Bedingungen zu knüpfen.“
* **§ 44 Abs 2:** „An Einfriedungen, die von einer Landesstraße oder Gemeindestraße, gemessen von der äußersten Begrenzungslinie des Straßenbanketts, nicht mehr als 2 m entfernt sind, dürfen Stacheldraht oder andere spitze Gegenstände nur in einer Höhe von mehr als 2 m über der Straße und nur so angebracht werden, dass die Benützung der Straße nicht beeinträchtigt wird. Elektrisch geladene Zäune dürfen nur in einer Entfernung von mehr als 0,50 m vom äußeren Bankettrand einer Landesstraße oder Gemeindestraße angebracht werden.“
* **§ 45 Abs 1:** „Auf Grundstücken, die an öffentliche Straßen grenzen, dürfen Bäume in weniger als 3 m Entfernung von der Straße (§ 43 Abs. 1) nur mit Zustimmung des Straßenerhalters gepflanzt werden.“

## Rechtsprechung

Abgefragt am 23. 12. 2026 (VwGH und LVwG). Die LVwG-Normsuche nach ‚LStG Vlbg 2013 §43‘ (so führt das RIS das Gesetz) ergibt zwei Treffer
(Text und Rechtssatz derselben Sache), die nach §44 und §45 keine; die VwGH-Normsuche in den Rechtssätzen nach ‚LStG Vlbg 2013 §43‘, §44 und §45
ergibt keine Treffer.

* LVwG Vorarlberg 5. 2. 2025, LVwG-318-105/2024-R13 (ECLI:AT:LVWGVO:2025:LVwG.318.105.2024.R13), Beschluss, Volltext und Rechtssatz gelesen:
  »Die Zustimmung bzw die bescheidmäßige Zulassung zur Unterschreitung der im § 43 Abs 1 StrG angeführten Bauabstände nach § 43 Abs 3 StrG ist
  keine Voraussetzung für die Erteilung der Baubewilligung.« Das ist tragend (Punkt 6.2): Die Versagung der Baubewilligung wurde deshalb aufgehoben
  und an den Bürgermeister zurückverwiesen (Gemeindestraße). Punkt 7 sagt, dass über den Antrag nach § 43 Abs 3 Satz 3 der Bürgermeister als
  Behörde nach dem Straßengesetz (§ 59) mit Bescheid zu entscheiden hat.

Die Suche ‚Bauabstand Vorarlberg‘ ergibt 30 Treffer, überwiegend zu Anlieger- und Aufschließungsbeiträgen;
die zehn neuesten Entscheidungen enthalten keine Stelle zu § 43 bis § 45.
Zur Vorgängerbestimmung § 36 des Straßengesetzes LGBl. Nr. 8/1969 (dieselben Abstände von 6 m und 4 m) ergibt die Normsuche neun Treffer.
Sie ergingen nicht zum geltenden Gesetz; ihre Anwendung auf § 43 oder § 45 ist **Analogie**. Die alte Fassung wich ab: § 36 Abs 1 galt nicht,
soweit geschlossene Bauweise bestand, und kleinere Abstände ließ die Behörde nach Abs 2 nur ausnahmsweise zu (»kann«), während nach § 43 Abs 3
die Zustimmung des Straßenerhalters zu erteilen ist.

* VwGH 23. 11. 1995, 95/06/0168 (ECLI:AT:VWGH:1995:1995060168.X01) zur Zulassung kleinerer Abstände durch die Behörde (§ 36 Abs 2 letzter Satz):
  »Eine ungünstige Rückwirkung für die Straßenbenützer iS dieser Bestimmung ist gegeben, wenn die Sicht in einer Innenkurve verringert wird.«
* VwGH 23. 11. 1995, 95/06/0168 (ECLI:AT:VWGH:1995:1995060168.X02): »Eine ungünstige Rückwirkung iSd § 36 Abs 2 letzter Satz Vlbg LStG
  liegt auch dann vor, wenn die Beeinträchtigung der Sichtverhältnisse ein langsameres Fahren erfordert.« Die Entscheidung verneint für die alte
  Bestimmung auch Auflagen; § 43 Abs 3 Satz 2 sieht dagegen Bedingungen vor, dieser Teil ist nicht übertragbar.
* VwGH 22. 2. 1996, 96/06/0015 (ECLI:AT:VWGH:1996:1996060015.X01) und VwGH 26. 4. 2002, 2000/06/0060 (ECLI:AT:VWGH:2002:2000060060.X01):
  Parteistellung der Gemeinde und Rechte der Nachbarn im Bauverfahren; nicht modelliert.
* VwGH 20. 2. 1997, 93/06/0230 (ECLI:AT:VWGH:1997:1993060230.X00) zum Vorläufer von § 45 Abs 2 (§ 38 Abs 2, Rückschnitt einer Hecke): Vor dem
  Auftrag ist zu prüfen, ob weniger einschneidende Maßnahmen dasselbe Ziel erreichen. § 45 Abs 2 ist nicht modelliert.

Das Modell führt die ungünstige Rückwirkung als Eingabe und entscheidet sie nicht. Zu § 44 wurde in diesen Abfragen nichts gefunden (eine Normsuche zu § 44 und
§ 45 oder ihren Vorläufern gab es nicht); die übrigen Befunde stützen sich auf den Wortlaut.

## Befunde

* **Die Zustimmung nach dem Straßengesetz ist vom Baubewilligungsverfahren getrennt:** Nach LVwG-318-105/2024-R13 (oben) ist sie keine
  Voraussetzung der Baubewilligung. Das Modell rechnet nur die straßenrechtliche Frage; über die Baubewilligung und das Baugesetz sagt es nichts.
* **Zwei Abstände, Landesstraße 6 m und übrige Straße 4 m, Grenze offen (`vbg_zone_grenze`):** An einer Landesstraße erfasst Abs 1 einen
  Abstand unter 6 m (599 cm), bei 6,01 m nicht mehr. Genau auf der Grenze (6,00 m bzw. 4,00 m) stehen „innerhalb einer Entfernung“ (Abs 1) und
  „Unterschreitung“ der Abstände (Abs 3) gegeneinander; das Modell antwortet dort `offen`.
  Gemessen wird ab der Grenze des Straßengrundstücks; ein Straßenkörper ohne eigenes Grundstück misst ab Graben oder Bankett. Welche Messung
  zutrifft, ist Eingabe.
* **Der Bebauungsplan geht vor (`vbg_bebauungsplan_vorrang`):** Bestimmt ein Bebauungsplan oder eine Verordnung über die Art der Bebauung etwas
  anderes (`ja`), gilt statt Abs 1 diese Regel (`planGilt`). Sie kann kleinere oder größere Abstände festlegen; das Modell kennt sie nicht und
  sagt nicht, ob das Bauwerk zulässig ist. Ob der Plan etwas anderes bestimmt, ist eine Auslegungsfrage; ist sie offen, bleibt das Ergebnis
  offen, auch außerhalb der 6 m oder 4 m.
* **Die Zustimmung ist zu erteilen, wenn keine ungünstigen Rückwirkungen entstehen (`vbg_zustimmung`):** Die Wertung ‚ungünstige Rückwirkungen für die Straßenbenützer‘ ist eine Eingabe; `nein` heißt Zustimmung zu erteilen, erforderlichenfalls unter Bedingungen (Satz 2); `ja` (auch mit Bedingungen nicht
  vermeidbar) heißt nur `zustimmungNoetig`: Die Unterschreitung bedarf der Zustimmung (Satz 1), und eine Pflicht, sie zu erteilen, folgt aus Satz 2 nicht.
  Dass sie zu versagen ist, sagt das Modell nicht. Die Behörde kann nach Satz 3 einen geringeren Abstand zulassen (nicht modelliert). `offen` heißt offen.
  Ob es überhaupt eine Zustimmung braucht, hängt nicht an der Rückwirkung; das beantwortet `zustimmungErforderlichW`
  (`vbg_zustimmung_steht_fest`).
* **Einfriedungen an Landes- und Gemeindestraßen: Höhenregel und Abstand elektrischer Zäune (`vbg_einfriedung_stacheldraht`):** Nach § 44 Abs 2 Satz 1 darf Stacheldraht bei höchstens 2 m
  Abstand vom Bankett nur über 2 m Höhe angebracht werden (Grenze: 200 cm gehört zur Regel). Ob die Benützung der Straße beeinträchtigt
  wird, ist eine Wertung und nicht modelliert. `hoehenregelEingehalten` heißt nur, dass die Höhenregel erfüllt ist, nicht dass die Einfriedung zulässig ist.
* **Elektrozäune (`vbg_elektrozaun_abstand`):** Ein elektrisch geladener Zaun braucht mehr als 0,50 m Abstand vom äußeren Bankettrand (50 cm
  gehört nicht mehr dazu). Das gilt für Landes- und Gemeindestraßen gleich.
* **Bäume (`vbg_baum_zustimmung`):** Auf einem Grundstück, das an eine öffentliche Straße grenzt, braucht ein Baum die Zustimmung, wenn er in weniger als 3 m Entfernung steht (300 cm gehört nicht mehr dazu).

## Nicht modelliert

* **§ 43 Abs 2 (größere Abstände für Gastgewerbe, Werkstätten, Tankstellen):** Die Behörde schreibt größere Abstände mit Bescheid vor, wenn
  ungünstige Rückwirkungen zu erwarten sind. Das Modell kennt nur den Abstand nach Abs 1.
* **§ 43 Abs 3 Satz 3 (Antrag, sechs Wochen, Bescheid):** Ob die Behörde nach sechs Wochen entscheidet, rechnet das Modell nicht.
* **§ 43 Abs 4 (Beseitigung):** Rechtsfolge bei vorschriftswidrigem Verhalten, nicht modelliert.
* **Ortsgebiet:** § 44 Abs 3 spricht von „außerhalb des Ortsgebietes“; die §§ 43, 44 Abs 2 und 45 Abs 1 kommen ohne Ortsgebiet aus, das Modell
  führt es nicht.
* **§ 44 Abs 1 (Einfriedungen, die die Benützung beeinträchtigen; Beseitigung durch die Behörde) und Abs 3 (Schneeräumung):** Wertung und Entschädigung; die Beseitigung siehe `VbgStrG/Pflichten.lean`, die
  Entschädigung ist nirgends modelliert.
* **§ 45 Abs 2 (Beseitigung von Bäumen durch Bescheid):** siehe `VbgStrG/Pflichten.lean`.
* **§ 64 Abs 7 (alte Ausnahmen nach dem Bundesstraßengesetz 1971):** Eine Zustimmung zu einer Ausnahme oder eine Ausnahmebewilligung nach § 21
  Abs 2 BStG 1971 in der Fassung vor BGBl. I Nr. 50/2002 gilt als Zustimmung oder Zulassung nach § 43 Abs 3. Bestehende Zustimmungen sind keine
  Eingabe: Für eine danach schon erlaubte Anlage gilt das Ergebnis nicht.
* **Übrige Übergangsbestimmungen (§ 63 bis § 68):** Die sonst gelesenen Regeln nennen § 43 bis § 45 nicht. Die §§ 43 bis 45 gelten in der
  Fassung LGBl. Nr. 44/2013 seit 1. 1. 2014; für frühere Zeitpunkte sagt das Modell nichts. Materialien nicht gelesen.
* **Bauordnung und Baurecht des Landes:** nicht berührt.
-/

-- Modultabelle: §§ 43, 44 Abs 2, 45 Abs 1 Vbg. StraßenG | `vbg_jenseits_zone`, `vbg_zone_grenze`, `vbg_zustimmung_steht_fest`

namespace AustrianLawLean.VbgStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der öffentlichen Straße nach § 43 Abs 1. -/
inductive Strasse where
  /-- Landesstraße: 6 m. -/
  | landesstrasse
  /-- Übrige öffentliche Straße im Sinn dieses Gesetzes: 4 m. Bundesstraßen gehören nicht dazu (§ 1 Abs 2). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Zonentiefe in Zentimetern nach § 43 Abs 1 („innerhalb einer Entfernung von 6 m“ bzw. „von 4 m“). -/
def zonenTiefe : Strasse → Nat
  | .landesstrasse => 600
  | .uebrige => 400

/-- Lage: alle Angaben sind Tatsachen, die der Aufrufer nennt. Der Abstand ist in ganzen Zentimetern ab der Grenze des
    Straßengrundstücks (oder ab Graben, Böschung, Bankett, § 43 Abs 1 Satz 3) gemessen. -/
structure Lage where
  strasse : Strasse
  abstandCm : Nat

/-- Ergebnis für ein Bauwerk oder eine Anlage nach § 43. `nichtErfasst`: die Stelle liegt außerhalb der Zone des Abs 1 (ein Bescheid nach
    Abs 2 über größere Abstände ist nicht geprüft; keine Aussage, ob das Bauwerk zulässig ist). `planGilt`: Bebauungsplan oder Verordnung
    bestimmen etwas anderes, ihr Inhalt ist nicht modelliert. `zustimmungZuErteilen`: Die Zustimmung ist zu erteilen, erforderlichenfalls unter
    Bedingungen (§ 43 Abs 3 Satz 2). `zustimmungNoetig`: Die Unterschreitung bedarf der Zustimmung; eine Pflicht zur Erteilung folgt aus Satz 2
    nicht (keine Aussage, dass sie zu versagen ist). `offen`. -/
inductive Ergebnis where
  | nichtErfasst
  | planGilt
  | zustimmungZuErteilen
  | zustimmungNoetig
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis nach § 43 Abs 1 und 3. `bebauungsplan` ist die Wertung ‚es ist etwas anderes bestimmt‘; `rueckwirkungen` die Wertung
    ‚ungünstige Rückwirkungen für die Straßenbenützer, die auch Bedingungen nicht vermeiden‘. Zuerst entscheidet der Plan (Abs 1 gilt nur,
    soweit nichts anderes bestimmt ist), dann die Zone, dann die Rückwirkung. Genau auf der Grenze ist das Ergebnis offen. -/
def pruefe (l : Lage) (bebauungsplan rueckwirkungen : Wertung) : Ergebnis :=
  match bebauungsplan with
  | ja => .planGilt
  | offen => .offen
  | nein =>
    if zonenTiefe l.strasse < l.abstandCm then .nichtErfasst
    else if l.abstandCm == zonenTiefe l.strasse then .offen
    else match rueckwirkungen with
      | nein => .zustimmungZuErteilen
      | ja => .zustimmungNoetig
      | offen => .offen

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Praktische Sicht: Bedarf das Bauwerk nach § 43 Abs 3 Satz 1 der Zustimmung des Straßenerhalters? Die Rückwirkungen (Satz 2) spielen dafür
    keine Rolle. `offen` genau auf der Grenze und solange der Bebauungsplan etwas anderes bestimmt oder das offen ist (sein Inhalt ist
    nicht modelliert). `nein` sagt nur, dass § 43 Abs 1 und 3 keine Zustimmung verlangt. -/
def zustimmungErforderlichW (l : Lage) (bebauungsplan : Wertung) : Wertung :=
  match bebauungsplan with
  | nein =>
    if zonenTiefe l.strasse < l.abstandCm then nein
    else if l.abstandCm == zonenTiefe l.strasse then offen
    else ja
  | _ => offen

/-- Stacheldraht bei Einfriedungen bis 2 m vom Straßenbankett (§ 44 Abs 2 Satz 1): Regel gilt nur innerhalb 200 cm. -/
inductive Einfriedung where
  /-- Der Abstand liegt über 2 m; § 44 Abs 2 Satz 1 erfasst die Einfriedung nicht. -/
  | nichtErfasst
  /-- Stacheldraht über 2 m Höhe: die Höhenregel ist erfüllt (die Benützung ist nicht geprüft). -/
  | hoehenregelEingehalten
  /-- Stacheldraht in höchstens 2 m Höhe bei höchstens 2 m Abstand: die Höhenregel ist verletzt. -/
  | hoehenregelVerletzt
  deriving DecidableEq, Repr

/-- § 44 Abs 2 Satz 1: Abstand zum Bankett und Höhe über der Straße in Zentimetern. Vorausgesetzt ist eine Einfriedung an einer Landes-
    oder Gemeindestraße; für andere Straßen gilt die Regel nicht. -/
def einfriedungStacheldraht (abstandCm hoeheCm : Nat) : Einfriedung :=
  if 200 < abstandCm then .nichtErfasst
  else if 200 < hoeheCm then .hoehenregelEingehalten
  else .hoehenregelVerletzt

/-- § 44 Abs 2 Satz 2: Elektrisch geladene Zäune nur in mehr als 50 cm Abstand vom äußeren Bankettrand einer Landes- oder Gemeindestraße
    (vorausgesetzt). -/
def elektrozaunAbstandEingehalten (abstandCm : Nat) : Bool :=
  decide (50 < abstandCm)

/-- § 45 Abs 1, für Grundstücke, die an öffentliche Straßen grenzen (vorausgesetzt), gemessen nach § 43 Abs 1: Bäume in weniger als 3 m Entfernung brauchen die Zustimmung des Straßenerhalters (300 cm gehört nicht dazu). -/
def baumZustimmungNoetig (abstandCm : Nat) : Bool :=
  decide (abstandCm < 300)

/-! ## Sätze -/

/-- Unter der Grenze greift die Zone, genau darauf ist das Ergebnis offen, darüber ist nichts erfasst. Beispiel: Carport an einer
    Landesstraße. -/
theorem vbg_zone_grenze :
    pruefe ⟨.landesstrasse, 599⟩ nein nein = .zustimmungZuErteilen ∧
      pruefe ⟨.landesstrasse, 600⟩ nein nein = .offen ∧
      pruefe ⟨.landesstrasse, 601⟩ nein nein = .nichtErfasst ∧
      pruefe ⟨.uebrige, 399⟩ nein ja = .zustimmungNoetig ∧
      pruefe ⟨.uebrige, 400⟩ nein ja = .offen ∧
      pruefe ⟨.uebrige, 401⟩ nein ja = .nichtErfasst := by
  decide

/-- Bestimmt der Plan etwas anderes, ist das Ergebnis bei jeder Lage `planGilt` (ausgewiesen: entfaltet die Definition). -/
theorem vbg_plan_gilt (l : Lage) (r : Wertung) : pruefe l ja r = .planGilt := rfl

example : pruefe ⟨.landesstrasse, 100⟩ ja offen = .planGilt := vbg_plan_gilt _ _

/-- Jenseits der Zone erfasst Abs 1 nichts, bei jedem Abstand darüber. -/
theorem vbg_jenseits_zone (l : Lage) (h : zonenTiefe l.strasse < l.abstandCm) (r : Wertung) :
    pruefe l nein r = .nichtErfasst := by
  simp [pruefe, h]

example : pruefe ⟨.uebrige, 900⟩ nein offen = .nichtErfasst := vbg_jenseits_zone _ (by decide) _

/-- Beispiele zum Vorrang des Plans, auch bei offener Frage. -/
theorem vbg_bebauungsplan_vorrang :
    pruefe ⟨.uebrige, 100⟩ ja nein = .planGilt ∧
      pruefe ⟨.uebrige, 500⟩ ja nein = .planGilt ∧
      pruefe ⟨.uebrige, 500⟩ offen nein = .offen := by
  decide

/-- Die Zustimmung entscheidet sich an der Rückwirkung; ist sie offen, bleibt das Ergebnis offen. Beispiel: Schuppen an einer
    Landesstraße in 3 m Abstand. -/
theorem vbg_zustimmung :
    pruefe ⟨.landesstrasse, 300⟩ nein nein = .zustimmungZuErteilen ∧
      pruefe ⟨.landesstrasse, 300⟩ nein ja = .zustimmungNoetig ∧
      pruefe ⟨.landesstrasse, 300⟩ nein offen = .offen := by
  decide

/-- Unterschreitet das Bauwerk den Abstand und bestimmt der Plan nichts anderes, ist die Zustimmung erforderlich, bei jedem Abstand darunter. -/
theorem vbg_zustimmung_steht_fest (l : Lage) (h : l.abstandCm < zonenTiefe l.strasse) :
    zustimmungErforderlichW l nein = ja := by
  have h1 : ¬ zonenTiefe l.strasse < l.abstandCm := by omega
  have h2 : l.abstandCm ≠ zonenTiefe l.strasse := by omega
  simp [zustimmungErforderlichW, h1, h2]

example : zustimmungErforderlichW ⟨.landesstrasse, 300⟩ nein = ja := vbg_zustimmung_steht_fest _ (by decide)

/-- Die Zustimmung ist erforderlich, auch wenn das Ergebnis wegen offener Rückwirkungen offen ist; auf der Grenze und beim Vorrang des Plans
    bleibt sie offen, jenseits der Zone verlangt § 43 sie nicht. -/
theorem vbg_zustimmung_erforderlich :
    pruefe ⟨.landesstrasse, 300⟩ nein offen = .offen ∧
      zustimmungErforderlichW ⟨.landesstrasse, 599⟩ nein = ja ∧
      zustimmungErforderlichW ⟨.landesstrasse, 600⟩ nein = offen ∧
      zustimmungErforderlichW ⟨.landesstrasse, 601⟩ nein = nein ∧
      zustimmungErforderlichW ⟨.uebrige, 300⟩ ja = offen ∧
      zustimmungErforderlichW ⟨.uebrige, 300⟩ offen = offen := by
  decide

/-- Stacheldraht: bis 200 cm Abstand gilt die Höhenregel, 201 cm nicht mehr. Beispiel: 180 cm Höhe bei 150 cm Abstand ist verletzt. -/
theorem vbg_einfriedung_stacheldraht :
    einfriedungStacheldraht 150 180 = .hoehenregelVerletzt ∧
      einfriedungStacheldraht 150 210 = .hoehenregelEingehalten ∧
      einfriedungStacheldraht 201 180 = .nichtErfasst := by
  decide

/-- Genau 200 cm: „nicht mehr als 2 m“ Abstand gehört zur Regel, „mehr als 2 m“ Höhe ist mit 200 cm nicht erreicht. -/
theorem vbg_stacheldraht_grenzen :
    einfriedungStacheldraht 200 180 = .hoehenregelVerletzt ∧
      einfriedungStacheldraht 150 200 = .hoehenregelVerletzt ∧
      einfriedungStacheldraht 150 201 = .hoehenregelEingehalten ∧
      einfriedungStacheldraht 200 201 = .hoehenregelEingehalten := by
  decide

/-- **Satz (monoton in den beiden Wertungen):** Entscheidet man offene Wertungen, bleibt ein entschiedenes Ergebnis. -/
theorem vbg_pruefe_monoton (l : Lage) : Monoton (fun t : Wertung × Wertung => pruefe l t.1 t.2) := by
  intro a b h
  obtain ⟨p, r⟩ := a
  obtain ⟨p', r'⟩ := b
  obtain ⟨h1, h2⟩ := h
  show pruefe l p r = Ergebnis.offen ∨ pruefe l p r = pruefe l p' r'
  rcases h1 with h1 | h1
  · left; simp at h1; subst h1; rfl
  · simp at h1; subst h1
    rcases h2 with h2 | h2
    · simp at h2; subst h2
      cases p
      · exact Or.inr rfl
      · by_cases hz : zonenTiefe l.strasse < l.abstandCm
        · right; simp [pruefe, hz]
        · left; simp [pruefe, hz]
      · exact Or.inr rfl
    · simp at h2; subst h2; exact Or.inr rfl

/-- Elektrozaun: 50 cm reicht nicht, 51 cm genügt der Abstandsregel. -/
theorem vbg_elektrozaun_abstand :
    elektrozaunAbstandEingehalten 50 = false ∧ elektrozaunAbstandEingehalten 51 = true := by
  decide

/-- Bäume: 299 cm brauchen Zustimmung, 300 cm nicht. -/
theorem vbg_baum_zustimmung :
    baumZustimmungNoetig 299 = true ∧ baumZustimmungNoetig 300 = false := by
  decide

end AustrianLawLean.VbgStrG.Bauabstand
