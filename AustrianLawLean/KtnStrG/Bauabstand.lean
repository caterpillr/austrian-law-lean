import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kärntner Straßengesetz 2017 (K-StrG 2017): Bauten außerhalb des Ortsgebiets an Straßen (§ 48) und Zustimmung (§ 49)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000303,
Stammfassung LGBl. Nr. 8/2017 (Wiederverlautbarung), zuletzt geändert durch LGBl. Nr. 98/2024. Dokumentnummern der geltenden
Fassung: § 7 `LKT40011339`, § 47 `LKT40018195` (gültig ab 1. 7. 2023), § 48 `LKT40018194` (gültig ab 1. 7. 2023), § 49 `LKT40011382` (gültig ab 10. 3. 2017).

Zitate:
* **§ 48 Abs 1:** „Bei Landes- und Eisenbahnzufahrtsstraßen außerhalb der Ortsgebiete (§ 7 Abs. 2) dürfen innerhalb einer
  Entfernung von 15 m vom Straßenrand (§ 7 Abs. 3) bauliche Anlagen gemäß § 6 lit. a und b sowie Vorhaben gemäß § 7 Abs. 1 –
  ausgenommen lit. b bis d und o – der Kärntner Bauordnung 1996 und sonstige Anlagen jeder Art, wie Anschüttungen,
  Düngerstätten, Düngergruben, Einfriedungen, private Parkplätze oder Leitungen, weder errichtet noch geändert werden. Die
  Straßenverwaltung (§ 63) hat auf Antrag Ausnahmen zuzustimmen, soweit durch diese Ausnahmen Rücksichten der
  Straßenerhaltung (§ 47 Abs. 4) nicht beeinträchtigt werden.“
* **§ 48 Abs 2:** „Bei Bauführungen und Anlagen der in Abs. 1 angeführten Art an anderen öffentlichen Straßen, ausgenommen an
  überregionalen Radverkehrswegen, außerhalb der Ortsgebiete (§ 7 Abs. 2) ist eine Entfernung von mindestens vier Metern vom
  Straßenrand (§ 7 Abs. 3) einzuhalten. Die Straßenverwaltung darf in berücksichtigungswürdigen Fällen auf Antrag eine geringere
  Entfernung zulassen, wobei die Entfernung von zwei Metern bei Gebäuden und von einem Meter bei Einfriedungen nicht
  unterschritten werden darf.“
* **§ 47 Abs 3 Satz 2** (zum Vergleich, nicht modelliert): „Der Straßenrand (§ 7 Abs. 3) darf jedenfalls nicht unterschritten werden.“
* **§ 47 Abs 4:** „Als Rücksichten der Straßenerhaltung gelten die Rücksichten des Verkehrs, der ordnungsgemäßen Straßenverwaltung,
  auf den Bestand der Straßenanlage, die künftige Verkehrsentwicklung und die Leistungsfähigkeit der Straße.“
* **§ 49 Abs 1:** „Die Straßenbehörde (§ 59) entscheidet auf Antrag über die Ausnahmebewilligung gemäß § 47 Abs. 3 und § 48 Abs. 1
  und 2, wenn die Zustimmung der Straßenverwaltung nicht binnen sechs Wochen nach Einlangen des Antrags erteilt wird. Dies gilt
  nicht, wenn keine Entscheidung der Straßenverwaltung (§ 63) ergangen ist.“
* **§ 7 Abs 2 (Ortsgebiet):** „Als Ortsgebiet im Sinne dieses Gesetzes gilt das verbaute Gebiet.“
* **§ 7 Abs 3 (Straßenrand):** „Als Straßenrand im Sinne dieses Gesetzes gilt der äußere Rand des Straßengrabens, bei aufgedämmten
  Straßen der Böschungsfuß, bei im Gelände eingeschnittenen Straßen die obere Einschnittslinie, in Ermangelung von Gräben und
  Böschungen die äußere Begrenzungslinie des Straßenbankettes, des Gehsteiges oder Gehweges.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Kärnten.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 17. 12. 2026 (VwGH; Lvwg und Vfgh nicht abgefragt). Das RIS-Kürzel des Gesetzes im VwGH-Bestand ist `LStG Krnt 2017` (aus den Treffern der
Normsuche abgelesen: Ro 2018/06/0001, Ra 2021/06/0098, Ra 2018/06/0263; sie betreffen §§ 2, 37, 58 und 60, nicht die modellierten Bestimmungen).
Mit diesem Kürzel ergaben `§48`, `§49` und `§7` je 0 Treffer, ebenso `LStG Krnt 1991 §48`; die Kürzel `K-StrG 2017`, `StrG Krnt 2017 §48` und `StrG Krnt 2017` sind im
RIS nicht vergeben (0 Treffer). Die Wortsuche `K-StrG 2017 Bauten` hatte am 16. 12. 2026 einen Treffer (VwGH Ra 2026/06/0065, 15. 9. 2026, Beschluss; er nennt § 47 und § 49, nicht § 48);
am 17. 12. 2026 ergab sie keinen Treffer. Eine Entscheidung zu § 48 wurde nicht gefunden („nicht gefunden“ heißt nicht, dass es keine gibt). Alles Folgende stützt sich allein auf den Wortlaut.
Die gleich gebaute oberösterreichische Regel (`OoeStrG.Bauabstand`) kennt den Entscheidungstext VwGH 99/05/0137; er gilt hier nur als Analogie.

## Befunde

* **Die 15-m-Zone gilt für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets (Annahme, `abs1Pruefe` prüft die
  Straßenart nicht; `abs1_grenze` prüft 15,00/15,01 m):** Auf einer solchen Straße ist eine bauliche Anlage in 15,00 m Abstand ohne
  Ausnahme verboten, in 15,01 m erfasst Abs 1 sie nicht. Die Grenze gehört zur Zone
  (Lesart: „innerhalb einer Entfernung von 15 m“ als Abstand ≤ 15 m). Abstände rechnet das Modell in ganzen Zentimetern.
* **Auf anderen Straßen gilt eine Mindestentfernung von vier Metern (`abs2_mindest_vier`):** Darunter hilft nur eine Zulassung,
  und die Zulassung hat eine Untergrenze: zwei Meter bei Gebäuden, ein Meter bei Einfriedungen. Für sonstige Anlagen nennt
  der Wortlaut keine Untergrenze; das Modell entscheidet nicht, ob sich eine ergibt (`sonstige_untergrenze_lesart_offen`, Lesart unten).
* **Die Zulassung ist nicht unbegrenzt (`ausnahme_untergrenze`):** Auch eine zugelassene geringere Entfernung darf zwei Meter bei
  Gebäuden und einen Meter bei Einfriedungen nicht unterschreiten; darunter ist das Ergebnis ‚zu nah‘, gleich wie die Wertung ausgeht.
* **Zulassung als Tatsache, Voraussetzung als Wertung (`abs2_zulassung_und_voraussetzung`):** Ob die Straßenverwaltung (oder nach § 49 Abs 1 die Straßenbehörde)
  zugelassen hat, ist eine Tatsache (‚zulassungErteilt‘). Dass der Fall berücksichtigungswürdig ist (die Voraussetzung der Befugnis in Abs 2 Satz 2), ist eine Wertung.
  `ausnahmeZugelassen` gibt das Modell nur, wenn beides zutrifft und die Untergrenze eingehalten ist; eine erteilte Zulassung ohne berücksichtigungswürdigen Fall
  heißt `zulassungNichtGedeckt` (ob sie dennoch wirkt, sagt das Modell nicht).
* **Sonstige Anlagen: Untergrenze der Zulassung offen (`sonstige_untergrenze_lesart_offen`):** Für Leitungen, Anschüttungen und andere sonstige Anlagen
  nennt Abs 2 Satz 2 keine Untergrenze. Ob trotzdem eine gilt (etwa nach dem Vorbild von § 47 Abs 3 Satz 2, wo der Straßenrand jedenfalls nicht unterschritten
  werden darf), sagt der Wortlaut nicht; das Modell gibt dafür bei erteilter, gedeckter Zulassung unter vier Metern das Ergebnis `lesartOffen`, auch bei Abstand 0.
* **Abs 1 ohne Ermessen:** Die Straßenverwaltung „hat“ Ausnahmen zuzustimmen, soweit die Rücksichten der Straßenerhaltung nicht
  beeinträchtigt werden. Die Rücksichten sind eine Wertung je Gesichtspunkt (§ 47 Abs 4: Verkehr, ordnungsgemäße Straßenverwaltung, Bestand der
  Straßenanlage, künftige Verkehrsentwicklung, Leistungsfähigkeit); `ja` heißt beeinträchtigt. Sind alle nicht beeinträchtigt, ergibt das ‚Ausnahme zuzustimmen‘ (`ausnahmeZuzustimmen`).
  Steht eine Beeinträchtigung fest, sagt das Modell nur, dass die Pflicht zur Zustimmung nicht greift und das Verbot ohne Ausnahme
  gilt (`keineAusnahmepflicht`), nicht, dass eine Ausnahme unzulässig wäre (der Wortlaut sagt das nicht; der Entscheidungstext von VwGH 28. 9. 1999,
  99/05/0137 hielt die Zustimmung bei der gleich gebauten oberösterreichischen Regel dann für nicht zu erteilen, hier nur als
  Analogie). Ein festgestelltes `ja` entscheidet auch bei offenen übrigen Gesichtspunkten (`abs1_ein_gesichtspunkt_entscheidet`).
* **Offen nur, wo die Wertung entscheidet (`abs1_monoton_exakt`, `abs2_monoton_exakt`):** Beide Prüfungen sind in den Wertungen
  monoton und exakt; außerhalb der Zone, bei eingehaltenen vier Metern und unter der Untergrenze ist das Ergebnis entschieden. Das Ergebnis `lesartOffen` zählt für diese
  Schnittstelle als entschieden: Die Exaktheit betrifft nur die Wertungen, nicht die offene Lesart.

## Nicht modelliert

* **§ 47 (Bauten im Ortsgebiet):** Baulinie (Abs 1) und Abstandsvorschriften der Bebauungspläne (Abs 2) sind nicht formalisiert;
  die Straßenbehörde-Ausnahme nach Abs 3 ist nur als Wortlaut genannt.
* **§ 49 Abs 1 (Ersatzentscheidung der Straßenbehörde nach sechs Wochen):** Das Verfahren ist nicht modelliert, auch nicht Satz 2 (‚Dies gilt nicht, wenn keine Entscheidung der
  Straßenverwaltung ergangen ist‘: die Ersatzentscheidung der Straßenbehörde setzt voraus, dass die Straßenverwaltung überhaupt entschieden hat). In Abs 1 ändert es
  nichts an der Pflicht zur Zustimmung; in Abs 2 zählt die Tatsache ‚zulassungErteilt‘ auch eine Ausnahmebewilligung der Straßenbehörde.
* **§ 48 Abs 3 (größere Entfernung für gastgewerbliche und ähnliche Betriebe):** eine Wertung der Straßenverwaltung, nicht modelliert.
* **Die Bauordnung 1996 (§ 6 lit a und b, § 7 Abs 1):** nur als Verweis; das Modell nennt die Anlagen nicht.
* **Der Straßenrand (§ 7 Abs 3):** Das Modell nimmt den Abstand bereits vom Straßenrand gemessen an (äußerer Rand von Graben, Böschungsfuß, obere Einschnittslinie, zuletzt Bankett, Gehsteig oder Gehweg).
* **Überregionale Radverkehrswege (Abs 2):** sind von Abs 2 ausgenommen; das Modell prüft die Straßenart nicht.
* **Bedingungen und Auflagen (Abs 1 Satz 3, Abs 2 Satz 3) und Abs 3 (größere Entfernung):** nicht modelliert.
* **Straßenart und Ortsgebiet als Voraussetzung (Annahme):** Abs 1 gilt nur für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets, Abs 2 nur für andere öffentliche Straßen außerhalb
  des Ortsgebiets; das Modell nimmt Straßenart und Lage als Tatsache an (`abs1Pruefe` und `abs2Pruefe` haben keine Eingabe dafür). Das Ortsgebiet ist das ‚verbaute Gebiet‘ (§ 7 Abs 2), geprüft wird es nicht.
* **§ 49 Abs 2 bis 4 (Beseitigung, Schneeräumung):** nicht modelliert. §§ 50, 52 bis 54 und 56 stehen in `KtnStrG.Anrainer`.
* **§ 51 (Bäume, Sträucher und Hecken an Straßen):** eine eigene Entfernung von 4 m, siehe `KtnStrG/Pflichten.lean`.
-/

-- Modultabelle: §§ 7, 48 K-StrG 2017 (§§ 47, 49 als Verweis) | `abs1_grenze`, `abs2_mindest_vier`, `ausnahme_untergrenze`, `sonstige_untergrenze_lesart_offen`, `abs1_ein_gesichtspunkt_entscheidet`, `abs2_monoton_exakt`

namespace AustrianLawLean.KtnStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der Anlage: bauliche Anlagen nach § 6 lit a und b der Bauordnung, Gebäude, Einfriedungen oder sonstige Anlagen. -/
inductive Anlage where
  | gebaeude
  | einfriedung
  | sonstige
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Zone in Zentimetern für Landes- und Eisenbahnzufahrtsstraßen außerhalb des Ortsgebiets. Alle Abstände des
    Moduls sind ganze Zentimeter vom Straßenrand (§ 7 Abs 3). -/
def landesZone : Nat := 1500

/-- § 48 Abs 2: Mindestentfernung in Zentimetern für andere öffentliche Straßen außerhalb des Ortsgebiets. -/
def mindestEntfernung : Nat := 400

/-- § 48 Abs 2 Satz 2: Untergrenze der Zulassung in Zentimetern. `none`: der Wortlaut nennt keine Untergrenze; ob eine gilt, ist eine offene Lesart
    (siehe `abs2PruefeW`, Ergebnis `lesartOffen`). -/
def ausnahmeUntergrenze : Anlage → Option Nat
  | .gebaeude => some 200
  | .einfriedung => some 100
  | .sonstige => none

/-- Die Rücksichten der Straßenerhaltung nach § 47 Abs 4, eine Wertung je Rücksicht. Je `ja`: die Rücksicht wird beeinträchtigt, `nein`: nicht, `offen`: nicht entschieden. -/
structure Ruecksichten where
  /-- Rücksichten des Verkehrs. -/
  verkehr : Wertung := .offen
  /-- Rücksichten der ordnungsgemäßen Straßenverwaltung. -/
  ordnungsgemaesseStrassenverwaltung : Wertung := .offen
  /-- Rücksichten auf den Bestand der Straßenanlage. -/
  bestand : Wertung := .offen
  /-- Rücksichten auf die künftige Verkehrsentwicklung. -/
  verkehrsentwicklung : Wertung := .offen
  /-- Rücksichten auf die Leistungsfähigkeit der Straße. -/
  leistungsfaehigkeit : Wertung := .offen
  deriving DecidableEq, Repr

/-- Muster: keine der fünf Rücksichten wird beeinträchtigt (alle `nein`); keine Voreinstellung, nur für Sätze und Beispiele. -/
def Ruecksichten.alleNein : Ruecksichten :=
  { verkehr := .nein, ordnungsgemaesseStrassenverwaltung := .nein, bestand := .nein, verkehrsentwicklung := .nein,
    leistungsfaehigkeit := .nein }

/-- Die fünf Wertungen als Belegung (Nummern 0 bis 4 in der Reihenfolge der Felder), für `Grundlagen.WertungSchnittstelle`. -/
def Ruecksichten.belegung (r : Ruecksichten) : Nat → Wertung
  | 0 => r.verkehr
  | 1 => r.ordnungsgemaesseStrassenverwaltung
  | 2 => r.bestand
  | 3 => r.verkehrsentwicklung
  | 4 => r.leistungsfaehigkeit
  | _ => .offen

/-- Kleene-„oder“ über die fünf Rücksichten (jede kommt genau einmal vor). -/
def beeintraechtigtAusdruck : Ausdruck :=
  .oder (.var 0) (.oder (.var 1) (.oder (.var 2) (.oder (.var 3) (.var 4))))

/-- Werden Rücksichten der Straßenerhaltung (§ 47 Abs 4) beeinträchtigt? `ja`, sobald eine beeinträchtigt wird (auch wenn die übrigen offen sind), `nein`, wenn keine
    beeinträchtigt wird, sonst `offen`. -/
def Ruecksichten.beeintraechtigt (r : Ruecksichten) : Wertung := beeintraechtigtAusdruck.wert r.belegung

/-- Der Ausdruck ist read-once: jede der fünf Wertungen kommt genau einmal vor. -/
theorem beeintraechtigt_einmalig : Einmalig beeintraechtigtAusdruck := by
  refine ⟨trivial, ⟨trivial, ⟨trivial, ⟨trivial, trivial, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
    (intro i hi; simp only [variablen, List.mem_singleton, List.mem_append] at hi ⊢; omega)

/-- Ergebnis für eine Anlage nach § 48 Abs 1 (Landes- und Eisenbahnzufahrtsstraße, außerhalb des Ortsgebiets). -/
inductive Ergebnis1 where
  /-- Außerhalb der 15-m-Zone (§ 48 Abs 1 erfasst nur innerhalb). -/
  | ausserhalbZone
  /-- Innerhalb der Zone; der Ausnahme ist zuzustimmen, weil die Rücksichten der Straßenerhaltung nicht beeinträchtigt werden
     (Abs 1 Satz 2 „hat … zuzustimmen“, anders als Abs 2 kein Ermessen). -/
  | ausnahmeZuzustimmen
  /-- Innerhalb der Zone, Beeinträchtigung festgestellt: Das Verbot gilt, eine Pflicht zur Zustimmung besteht nicht. Ob eine Ausnahme
      dennoch erteilt werden dürfte, sagt der Wortlaut nicht (kein Umkehrschluss). -/
  | keineAusnahmepflicht
  /-- Innerhalb der Zone, Ausnahme offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis1 := Verfeinerbar.flach Ergebnis1.offen

/-- § 48 Abs 1 mit der gebildeten Wertung ‚beeintraechtigt‘ (`ja`: Rücksichten der Straßenerhaltung werden beeinträchtigt). -/
def abs1PruefeW (abstand : Nat) (beeintraechtigt : Wertung) : Ergebnis1 :=
  if decide (abstand ≤ landesZone) then
    match beeintraechtigt with
    | nein => .ausnahmeZuzustimmen
    | ja => .keineAusnahmepflicht
    | offen => .offen
  else .ausserhalbZone

/-- § 48 Abs 1: eine Wertung je Rücksicht der Straßenerhaltung (§ 47 Abs 4); die Ausnahme ist zuzustimmen, wenn keine beeinträchtigt wird. -/
def abs1Pruefe (abstand : Nat) (r : Ruecksichten) : Ergebnis1 := abs1PruefeW abstand r.beeintraechtigt

/-- Ergebnis für eine Anlage nach § 48 Abs 2 (andere öffentliche Straße, außerhalb des Ortsgebiets). -/
inductive Ergebnis2 where
  /-- Mindestentfernung von vier Metern eingehalten. -/
  | ausreichend
  /-- Unterschritten, nicht unter der Untergrenze, die geringere Entfernung ist zugelassen und der Fall berücksichtigungswürdig. -/
  | ausnahmeZugelassen
  /-- Unterschritten und zugelassen, aber der Fall ist nicht berücksichtigungswürdig: die Zulassung ist von Abs 2 Satz 2 nicht gedeckt; ob sie dennoch wirkt, sagt das Modell nicht. -/
  | zulassungNichtGedeckt
  /-- Unterschritten, und keine geringere Entfernung ist zugelassen, oder die Untergrenze ist unterschritten. -/
  | zuNah
  /-- Sonstige Anlage unter vier Metern, zugelassen und berücksichtigungswürdig: ob eine Untergrenze gilt, nennt der Wortlaut nicht (offene Lesart, keine Entscheidung des Modells). -/
  | lesartOffen
  /-- Unterschritten, zugelassen, ob der Fall berücksichtigungswürdig ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). `lesartOffen` hängt nicht an der Wertung und zählt hier als entschieden. -/
instance : Verfeinerbar Ergebnis2 := Verfeinerbar.flach Ergebnis2.offen

/-- § 48 Abs 2. `zulassungErteilt` ist eine Tatsache: Die Straßenverwaltung hat auf Antrag eine geringere Entfernung zugelassen (nach § 49 Abs 1 auch: die Straßenbehörde hat
    die Ausnahmebewilligung erteilt). ‚beruecksichtigungswuerdig‘ ist die Wertung, ob der Fall berücksichtigungswürdig ist (Voraussetzung der Befugnis, `ja`: ist es). Die Zulassung hat
    die Untergrenze des Satzes 2 (`ausnahmeUntergrenze`); für sonstige Anlagen sagt der Wortlaut keine, das Modell gibt dort `lesartOffen`. -/
def abs2PruefeW (anlage : Anlage) (abstand : Nat) (zulassungErteilt : Bool) (beruecksichtigungswuerdig : Wertung) : Ergebnis2 :=
  if decide (mindestEntfernung ≤ abstand) then .ausreichend
  else if zulassungErteilt then
    match ausnahmeUntergrenze anlage with
    | some u =>
      if decide (u ≤ abstand) then
        match beruecksichtigungswuerdig with
        | ja => .ausnahmeZugelassen
        | nein => .zulassungNichtGedeckt
        | offen => .offen
      else .zuNah
    | none =>
      match beruecksichtigungswuerdig with
      | ja => .lesartOffen
      | nein => .zulassungNichtGedeckt
      | offen => .offen
  else .zuNah

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 48 Abs 1):** Auf einer Landesstraße liegt eine Anlage in 15,00 m Abstand in der Zone (bei festgestellter
    Beeinträchtigung: Verbot ohne Pflicht zur Ausnahme), in 15,01 m außerhalb. -/
theorem abs1_grenze :
    abs1Pruefe 1500 { verkehr := .ja } = .keineAusnahmepflicht ∧ abs1Pruefe 1501 { verkehr := .ja } = .ausserhalbZone := by
  decide

/-- **Satz (Mindestentfernung, § 48 Abs 2):** Bei 4,00 m ist die Entfernung eingehalten, bei 3,99 m ohne Zulassung nicht. -/
theorem abs2_mindest_vier :
    abs2PruefeW .gebaeude 400 false nein = .ausreichend ∧ abs2PruefeW .gebaeude 399 false nein = .zuNah := by
  decide

/-- **Satz (Untergrenze der Zulassung, § 48 Abs 2 Satz 2):** Bei Gebäuden genügen zwei Meter, bei Einfriedungen ein Meter, darunter
    nicht (je die Grenze und ein Zentimeter darunter). Die Zulassung ist bis zur Untergrenze wirksam; darunter ist das Ergebnis
    ‚zu nah‘, gleich wie die Wertung ausgeht. -/
theorem ausnahme_untergrenze :
    abs2PruefeW .gebaeude 200 true ja = .ausnahmeZugelassen ∧ abs2PruefeW .gebaeude 199 true ja = .zuNah ∧
      abs2PruefeW .einfriedung 100 true ja = .ausnahmeZugelassen ∧ abs2PruefeW .einfriedung 99 true ja = .zuNah ∧
      ∀ w : Wertung, abs2PruefeW .gebaeude 199 true w = .zuNah ∧ abs2PruefeW .einfriedung 99 true w = .zuNah := by
  refine ⟨by decide, by decide, by decide, by decide, fun w => ?_⟩
  cases w <;> decide

/-- **Satz (Zulassung als Tatsache, Voraussetzung als Wertung):** Ohne erteilte Zulassung ist die Entfernung unter vier Metern zu nah; mit Zulassung im Rahmen der Untergrenze
    zählt der berücksichtigungswürdige Fall: ‚ja‘ ergibt `ausnahmeZugelassen`, ‚nein‘ `zulassungNichtGedeckt`, ‚offen‘ bleibt offen. -/
theorem abs2_zulassung_und_voraussetzung :
    abs2PruefeW .gebaeude 300 false ja = .zuNah ∧ abs2PruefeW .gebaeude 300 true ja = .ausnahmeZugelassen ∧
      abs2PruefeW .gebaeude 300 true nein = .zulassungNichtGedeckt ∧ abs2PruefeW .gebaeude 300 true offen = .offen := by
  decide

/-- **Satz (sonstige Anlagen, Untergrenze offen, Lesart):** Für sonstige Anlagen nennt der Wortlaut keine Untergrenze der Zulassung; das Modell entscheidet nicht, ob eine gilt: Bei erteilter, gedeckter Zulassung
    unter vier Metern ist das Ergebnis `lesartOffen`, auch bei Abstand 0, während es bei Gebäuden unter der Untergrenze ‚zu nah‘ ist (`ausnahme_untergrenze`). Ohne Zulassung bleibt es bei ‚zu nah‘. -/
theorem sonstige_untergrenze_lesart_offen :
    abs2PruefeW .sonstige 0 true ja = .lesartOffen ∧ abs2PruefeW .sonstige 399 true ja = .lesartOffen ∧
      abs2PruefeW .sonstige 0 false ja = .zuNah ∧ abs2PruefeW .sonstige 399 false nein = .zuNah ∧
        abs2PruefeW .sonstige 400 false nein = .ausreichend ∧ abs2PruefeW .gebaeude 0 true ja = .zuNah := by
  decide

/-- **Satz (Zone nach innen, § 48 Abs 1):** Liegt eine Anlage in der 15-m-Zone, liegt jede nähere ebenfalls darin. -/
theorem zone_nach_innen (a b : Nat) (h : a ≤ b) (r : Ruecksichten) (hb : abs1Pruefe b r ≠ .ausserhalbZone) :
    abs1Pruefe a r ≠ .ausserhalbZone := by
  unfold abs1Pruefe abs1PruefeW at *
  by_cases hbz : b ≤ landesZone
  · have haz : a ≤ landesZone := by unfold landesZone at *; omega
    simp only [hbz, haz, decide_true, ite_true] at hb ⊢
    exact hb
  · simp [hbz] at hb

/-- **Satz (ein Gesichtspunkt entscheidet, § 48 Abs 1):** Wird eine der Rücksichten der Straßenerhaltung beeinträchtigt, greift die Pflicht zur Zustimmung nicht, auch wenn die
    übrigen offen sind; sind alle nicht beeinträchtigt, ist zuzustimmen; ist einer offen und keiner beeinträchtigt, bleibt es offen. -/
theorem abs1_ein_gesichtspunkt_entscheidet :
    abs1Pruefe 1000 { leistungsfaehigkeit := .ja } = .keineAusnahmepflicht ∧
      abs1Pruefe 1000 Ruecksichten.alleNein = .ausnahmeZuzustimmen ∧
      abs1Pruefe 1000 { Ruecksichten.alleNein with leistungsfaehigkeit := .offen } = .offen := by
  decide

/-- **Satz (Offen-Ausgang, § 48 Abs 1):** Bei festem Abstand ist die Prüfung in den fünf Wertungen (Belegung nach `Ruecksichten.belegung`) monoton und exakt. -/
theorem abs1_monoton_exakt (abstand : Nat) :
    letI := Verfeinerbar.flach Ergebnis1.offen
    Monoton (fun b : Nat → Wertung => abs1PruefeW abstand (beeintraechtigtAusdruck.wert b)) ∧
      Exakt (fun b : Nat → Wertung => abs1PruefeW abstand (beeintraechtigtAusdruck.wert b)) := by
  by_cases h : abstand ≤ landesZone
  · exact flach_monoton_exakt Ergebnis1.offen (fun b : Nat → Wertung => beeintraechtigtAusdruck.wert b)
      (fun _ => .keineAusnahmepflicht) (fun _ => .ausnahmeZuzustimmen)
      (fun b => by cases hb : beeintraechtigtAusdruck.wert b <;> simp [abs1PruefeW, h])
      (ausdruck_monoton _) (einmalig_exakt _ beeintraechtigt_einmalig) (fun _ _ _ => rfl) (fun _ _ _ => rfl)
      (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
  · have hc : ∀ w, abs1PruefeW abstand w = .ausserhalbZone := fun w => by simp [abs1PruefeW, h]
    letI := Verfeinerbar.flach Ergebnis1.offen
    refine ⟨fun b b' _ => Or.inr (by simp only [hc]), fun b ho => (ho ?_).elim⟩
    show abs1PruefeW abstand (beeintraechtigtAusdruck.wert b) ≠ Ergebnis1.offen
    rw [hc]; decide

/-- **Satz (Offen-Ausgang, § 48 Abs 2):** Bei fester Anlage, festem Abstand und fester Zulassung ist `abs2PruefeW` in der Wertung monoton und
    exakt: offen nur zwischen Untergrenze und vier Metern bei erteilter Zulassung und offener Wertung. -/
theorem abs2_monoton_exakt (anlage : Anlage) (abstand : Nat) (erteilt : Bool) :
    letI := Verfeinerbar.flach Ergebnis2.offen
    Monoton (abs2PruefeW anlage abstand erteilt) ∧ Exakt (abs2PruefeW anlage abstand erteilt) := by
  by_cases h1 : mindestEntfernung ≤ abstand
  · have hc : ∀ w, abs2PruefeW anlage abstand erteilt w = .ausreichend := fun w => by simp [abs2PruefeW, h1]
    refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
    show abs2PruefeW anlage abstand erteilt w ≠ Ergebnis2.offen
    rw [hc w]; decide
  · cases erteilt with
    | false =>
      have hc : ∀ w, abs2PruefeW anlage abstand false w = .zuNah := fun w => by simp [abs2PruefeW, h1]
      refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
      show abs2PruefeW anlage abstand false w ≠ Ergebnis2.offen
      rw [hc w]; decide
    | true =>
      cases hu : ausnahmeUntergrenze anlage with
      | none =>
        exact flach_monoton_exakt Ergebnis2.offen (fun w : Wertung => w) (fun _ => .lesartOffen) (fun _ => .zulassungNichtGedeckt)
          (fun w => by cases w <;> simp [abs2PruefeW, h1, hu]) (fun _ _ hw => hw) exakt_wertung
          (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
      | some u =>
        by_cases h2 : u ≤ abstand
        · exact flach_monoton_exakt Ergebnis2.offen (fun w : Wertung => w) (fun _ => .ausnahmeZugelassen) (fun _ => .zulassungNichtGedeckt)
            (fun w => by cases w <;> simp [abs2PruefeW, h1, hu, h2]) (fun _ _ hw => hw) exakt_wertung
            (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)
        · have hc : ∀ w, abs2PruefeW anlage abstand true w = .zuNah := fun w => by simp [abs2PruefeW, h1, hu, h2]
          refine ⟨fun w w' _ => Or.inr (by rw [hc w, hc w']), fun w ho => (ho ?_).elim⟩
          show abs2PruefeW anlage abstand true w ≠ Ergebnis2.offen
          rw [hc w]; decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Gebäude in 10 m Abstand von einer Landesstraße außerhalb des Ortsgebiets, das Rücksichten der Straßenerhaltung (hier des Bestands)
    beeinträchtigt: Das Verbot gilt, und die Straßenverwaltung muss keine Ausnahme zustimmen. -/
example : abs1Pruefe 1000 { bestand := .ja } = .keineAusnahmepflicht := by decide

/-- Beispiel: Eine Einfriedung in 1 m Abstand von einer anderen Straße ist zugelassen, wenn die geringere Entfernung zugelassen ist und der Fall berücksichtigungswürdig ist. -/
example : abs2PruefeW .einfriedung 100 true ja = .ausnahmeZugelassen := by decide

/-- Beispiel: Ist offen, ob die Rücksichten beeinträchtigt werden, bleibt das Ergebnis offen. -/
example : abs1Pruefe 1200 {} = .offen := by decide

/-- Beispiel: In 15 m Abstand, Rücksichten nicht beeinträchtigt: der Ausnahme ist zuzustimmen (Abs 1 Satz 2). -/
example : abs1Pruefe 1500 Ruecksichten.alleNein = .ausnahmeZuzustimmen := by decide

/-- Beispiel: Ein Gebäude in 3 m Abstand, zugelassen, berücksichtigungswürdig offen: offen. -/
example : abs2PruefeW .gebaeude 300 true offen = .offen := by decide

/-- Beispiel: Ein Gebäude in 4 m Abstand auf einer anderen Straße braucht keine Zulassung. -/
example : abs2PruefeW .gebaeude 400 false offen = .ausreichend := by decide

end AustrianLawLean.KtnStrG.Bauabstand
