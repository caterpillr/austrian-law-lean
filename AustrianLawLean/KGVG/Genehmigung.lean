import AustrianLawLean.Grundlagen.Wertung

/-!
# K-GVG 2002: Genehmigung von Rechtserwerben an land- und forstwirtschaftlichen Grundstücken (§§ 2, 3, 8, 10)

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002 (K-GVG), Gesetzesnummer 20000167, Fassung vom 14. Dezember 2026.
Dokumentnummern: § 2 (`LKT40004061`), § 3 (`LKT40016619`), § 7 (`LKT40004066`), § 8 (`LKT40015102`),
§ 10 (`LKT40007466`).

Zitate (wörtlich, RIS):
* **§ 2 (Geltungsbereich):** „Dieses Gesetz gilt für den Erwerb von Rechten durch Rechtsgeschäfte unter Lebenden an
  a) land- und/oder forstwirtschaftlichen Grundstücken, an Teilen dieser Grundstücke sowie an den dem land- und
  forstwirtschaftlichen Betrieb dienenden Wohn- und Wirtschaftsgebäuden oder Teilen dieser Gebäude, b) allen
  Grundstücken, […] wenn Ausländer Rechte erwerben.“
* **§ 8 Abs 1 (Einleitung):** „Unter Lebenden abgeschlossene Rechtsgeschäfte, die ein land- oder forstwirtschaftliches
  Grundstück (§ 3) betreffen, bedürfen - unbeschadet der Bestimmungen des 3. Abschnittes - der Genehmigung der
  Grundverkehrskommission, wenn sie zum Gegenstand haben: a) die Übertragung des Eigentums, b) die Einräumung des
  Fruchtgenussrechtes (§§ 509 ff. ABGB), c) die Bestandnahme oder sonstige Überlassung der land- oder forstwirtschaftlichen Bodennutzung, d) die Einräumung oder die Übertragung eines Baurechts oder die Erteilung einer Zustimmung, auf
  fremdem Grund ein Bauwerk (§ 435 ABGB) zu errichten oder das Eigentum an diesem zu übertragen.“
* **§ 8 Abs 2 (Einleitung und lit a, b, c, j, Auszug):** „Eine Genehmigung nach Abs. 1 ist nicht erforderlich, wenn das
  Rechtsgeschäft a) sich auf ein land- oder forstwirtschaftliches Grundstück (§ 3 Abs. 1) bezieht und im Zuge eines
  Agrarverfahrens abgeschlossen oder genehmigt wurde oder ausschließlich Geh-, Fahr-, Bringungs- und Leitungsrechte,
  […] betrifft; b) auf Grund der Bestimmungen der §§ 13 und 15 des Liegenschaftsteilungsgesetzes abgeschlossen wurde;
  c) die Einräumung eines Fruchtnießungsrechtes, die Verpachtung oder sonstige Überlassung der Nutzung eines
  Grundstückes zum Gegenstand hat, sofern sich darauf kein landwirtschaftliches Wohn- oder Wirtschaftsgebäude befindet
  und hiedurch die insgesamt verpachtete oder überlassene Fläche das Ausmaß von 2 ha nicht übersteigt; […] j) sich auf
  Grundstücke bezieht, die für Zwecke des öffentlichen Verkehrs, öffentlicher Ver- oder Entsorgung, öffentlicher
  Wasserbauten oder sonst der öffentlichen Verwaltung bestimmt sind.“ (lit d: Ehegatten, lit e bis i: Verwandte,
  Miteigentümer, Ausgedinge, Enteignung; nicht im Einzelnen modelliert.)
* **§ 8 Abs 3:** „Eine Genehmigung ist weiters nicht erforderlich, wenn das Rechtsgeschäft die Vergrößerung eines bereits
  im Eigentum des Erwerbers stehenden Grundstückes nach § 3 zum Gegenstand hat, sofern a) der Grundstückskauf nur zu
  Zwecken der Arrondierung oder zur Schaffung von Zufahrten, Parkplätzen u. ä. erfolgen soll und b) das Ausmaß des nach
  diesem Absatz genehmigungsfreien Grunderwerbes innerhalb von zehn Jahren 500 m2 nicht übersteigt.“
* **§ 10 Abs 1 (Satz 1):** „Die Grundverkehrskommission hat das Rechtsgeschäft zu genehmigen, wenn es dem allgemeinen
  Interesse an der Schaffung und Erhaltung land- oder forstwirtschaftlicher Nutzflächen oder wirtschaftlich
  leistungsfähiger bäuerlicher Betriebe - und zwar auch in Form wirtschaftlich gesunder mittlerer und kleiner land- oder forstwirtschaftlicher Betriebe - nicht widerspricht.“
* **§ 10 Abs 2 (Einleitung und lit a, b, c, k, Auszug):** „Ein Rechtsgeschäft widerspricht jedenfalls dem in Abs. 1 erster
  Satz beschriebenen Interesse, wenn a) der Bestand eines bäuerlichen Vollerwerbsbetriebes oder der Bestand eines
  sonstigen bäuerlichen Betriebes, dessen Erhaltung agrarpolitisch oder volkswirtschaftlich gerechtfertigt ist,
  gefährdet wird; b) der Rechtserwerber kein Landwirt im Sinne des Abs. 4 ist, es sei denn, dass bei einer Beurteilung
  nach lit. l kein Versagungsgrund vorliegt; c) zu besorgen ist, dass durch den Rechtserwerber eine ordnungsgemäße land- und forstwirtschaftliche Bewirtschaftung nicht sichergestellt ist; […] k) das Grundstück offensichtlich nur zur
  spekulativen Kapitalanlage oder zu dem Zweck erworben wird, um es als Ganzes oder geteilt mit Gewinn weiterzuveräußern;“
  (lit d bis j und l nicht im Einzelnen modelliert.)
* **§ 7 Abs 1 (Auszug):** „Staatsangehörige eines Mitgliedstaates der Europäischen Union oder eines Vertragsstaates des
  Abkommens über den Europäischen Wirtschaftsraum […] sind österreichischen Staatsbürgern bzw. österreichischen juristischen
  Personen gleichgestellt, wenn der Rechtserwerb im Rahmen des Vertrages über die Europäische Union […] erfolgt a) in
  Ausübung der Freizügigkeit der Arbeitnehmer; b) in Ausübung der Niederlassungsfreiheit; c) in Ausübung des freien
  Dienstleistungsverkehrs; d) in Ausübung des Aufenthaltsrechts; e) in Ausübung des freien Kapitalverkehrs.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. 12. 2026 (`ris.py judikatur`, VwGH mit Suchworten Grundverkehrsgesetz, Genehmigung, Rechtserwerb, LVwG mit Suchworten Grundverkehr, Freizeitwohnsitz): kein Treffer, der eines dieser vier Gesetze betrifft (VwGH: ein Treffer zu Tirol; LVwG: Treffer zu Vorarlberg und Tirol). Die Judikatur zu den Wertungen ist damit nicht eingearbeitet.

## Befunde

* **Die Versagung geht vor (`spekulation_versagt`):** § 10 Abs 2 sagt „widerspricht jedenfalls“. Der Vorrang vor der
  Zustimmung nach Abs 1 ist für lit k bewiesen (`spekulation_versagt`); die Gründe lit a, b und c führen im Modell ebenso zu
  `versagen`, haben aber keinen eigenen Satz (Beispiel für lit b im Modulteil „Beispiele“).
* **Die Arrondierung ist eine eigene Grenze bei 500 m² (Beispiele zu `ausnahmeFestgestellt`):** § 8 Abs 3 lit b nennt „500 m2
  nicht übersteigt“ und gilt für den Kauf eines Grundstücks des Erwerbers (lit a, Eigentum). Genau 500 m² sind noch
  genehmigungsfrei, 501 m² nicht mehr.
* **Pacht bis 2 ha ohne Wohngebäude ist frei:** Die Grenze „2 ha nicht übersteigt“ in lit c gilt nur bei Fruchtgenuss oder
  Überlassung, und nur, wenn sich auf der Fläche kein landwirtschaftliches Wohn- oder Wirtschaftsgebäude befindet. Genau
  20.000 m² sind noch frei, 20.001 m² nicht mehr (Beispiele).

**Annahmen (Lesarten, ausdrücklich):** (1) Nach § 2 lit a unterliegen land- und forstwirtschaftliche Grundstücke der
Genehmigung unabhängig von der Staatsangehörigkeit; das Modell wendet § 8 deshalb nicht auf Ausländer beschränkt an.
(2) Die Gleichstellung nach § 7 Abs 1 (EU- und EWR-Angehörige) wird im Modell nicht ausgewertet, weil die Frage, welche
Ausübung der Grundfreiheiten vorliegt, eine Tatsachen- und Rechtsfrage zugleich ist. (3) Die Wertungen des § 10 sind
Parameter vom Typ `Wertung`, Voreinstellung `offen`. (4) Ist Abs 1 verneint (das Rechtsgeschäft widerspricht dem Interesse), ist das Ergebnis `versagen`;
§ 10 Abs 1 Satz 1 nennt den Widerspruch als einzige Schranke. (5) Lit b in § 10 Abs 2 („kein Landwirt“) ist eine Wertung (`keinLandwirt`), weil die Rechtsfrage nach Abs 4 und die „es sei denn“-Klausel (Beurteilung nach lit l) nicht als Tatsache feststehen.

## Nicht modelliert

Inzwischen abgebildet, auch wenn unten noch genannt: `KGVG.Erwerber` (§§ 3, 5, 5a, § 10 Abs 4).

* § 8 Abs 2 lit a zweiter Fall (Geh-, Fahr-, Bringungs- und Leitungsrechte, Feld-, Wald- oder Weidedienstbarkeiten,
  Forstnutzungsrechte und Gebäudedienstbarkeiten) ist nicht als eigenes Feld modelliert; `agrarverfahren` deckt nur den Agrarverfahren-Fall.
* § 8 Abs 1 lit b bis d im Einzelnen (Übergaben nach § 8 Abs 2 lit d bis i, Ausgedinge, Enteignung), § 8 Abs 2 lit a
  und lit b als Verfahrenstatbestände (Agrarverfahren, Liegenschaftsteilungsgesetz): nur als Eingabe-Tatsachen, ohne
  Prüfung ihrer Voraussetzungen.
* § 10 Abs 1 Satz 2 (Bergbau, Sand und Schotter), § 10 Abs 2 lit d bis j und l (Entfernung des Wohnsitzes,
  Großgrundbesitz, Flurbereinigung, Enklaven, Waldgrundstücke, Flächenwidmung, Vollerwerb mit Verkehrswert).
* § 3 (land- und forstwirtschaftliche Grundstücke, Flächenwidmung und Dorfgebiet), § 4 (Wohnsitz), § 5 (Freizeitwohnsitz),
  § 6 (Ausländer), § 7 Abs 2 und 3 (Nachweis, Staatsverträge), das Verfahren vor der Grundverkehrskommission und die
  Rechtsmittel. Fristen (§ 9), Versteigerung und Strafen: siehe `KGVG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 8, 10 K-GVG 2002 | `ergebnis`, `spekulation_versagt`, `ausnahmeFestgestellt`

namespace AustrianLawLean.KGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung

/-- Art des Rechtserwerbs nach § 8 Abs 1 lit a bis d. -/
inductive Art where
  /-- § 8 Abs 1 lit a: Übertragung des Eigentums. -/
  | eigentum
  /-- § 8 Abs 1 lit b: Einräumung des Fruchtgenussrechts. -/
  | fruchtgenuss
  /-- § 8 Abs 1 lit c: Bestandnahme oder sonstige Überlassung der Bodennutzung. -/
  | ueberlassung
  /-- § 8 Abs 1 lit d: Baurecht oder Zustimmung zum Bauwerk auf fremdem Grund. -/
  | baurecht
  deriving DecidableEq, Repr

/-- Ein Rechtsgeschäft mit den Tatsachen. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Rechtsgeschaeft where
  /-- § 8 Abs 1: Art. -/
  art : Art
  /-- § 3 Abs 1: land- oder forstwirtschaftliches Grundstück (Eingabe). -/
  landwirtschaftlich : Bool
  /-- § 8 Abs 2 lit a: im Zuge eines Agrarverfahrens abgeschlossen oder genehmigt. -/
  agrarverfahren : Bool
  /-- § 8 Abs 2 lit b: auf Grund der §§ 13 und 15 des Liegenschaftsteilungsgesetzes. -/
  liegenschaftsteilung : Bool
  /-- § 8 Abs 2 lit j: Zwecke des öffentlichen Verkehrs, der Ver- oder Entsorgung, Wasserbauten oder der öffentlichen Verwaltung. -/
  oeffentlicherZweck : Bool
  /-- § 8 Abs 2 lit c: auf der Fläche befindet sich kein landwirtschaftliches Wohn- oder Wirtschaftsgebäude. -/
  ohneWirtschaftsgebaeude : Bool
  /-- § 8 Abs 2 lit c: insgesamt verpachtete oder überlassene Fläche in m². -/
  ueberlassungM2 : Nat
  /-- § 8 Abs 3 lit a: Grunderwerb nur zur Arrondierung oder für Zufahrten, Parkplätze u. ä. (Vergrößerung eines Grundstücks des Erwerbers). -/
  arrondierungZweck : Bool
  /-- § 8 Abs 3 lit b: Ausmaß des genehmigungsfreien Grunderwerbs innerhalb von zehn Jahren in m², einschließlich dieses Erwerbs (Lesart: der Wortlaut „das Ausmaß … 500 m2 nicht übersteigt“). -/
  arrondierungM2 : Nat
  deriving Repr

/-- Die Wertungen des § 10 Abs 1 und Abs 2 (Voreinstellung `offen`). -/
structure Wertungen where
  /-- § 10 Abs 1: dem allgemeinen Interesse an land- oder forstwirtschaftlichen Nutzflächen und Betrieben wird nicht widersprochen. -/
  interesseNichtWidersprochen : Wertung := .offen
  /-- § 10 Abs 2 lit a: Bestand eines bäuerlichen Betriebs wird gefährdet. -/
  betriebGefaehrdet : Wertung := .offen
  /-- § 10 Abs 2 lit c: ordnungsgemäße Bewirtschaftung nicht sichergestellt. -/
  bewirtschaftungUnsicher : Wertung := .offen
  /-- § 10 Abs 2 lit k: offensichtlich nur spekulative Kapitalanlage oder Weiterveräußerung mit Gewinn. -/
  spekulativ : Wertung := .offen
  /-- § 10 Abs 2 lit b: der Rechtserwerber ist kein Landwirt im Sinne des Abs 4, und es greift keine Ausnahme nach lit l. -/
  keinLandwirt : Wertung := .offen

/-- Feststehende Ausnahme nach § 8 Abs 2 und 3 (Tatsachen, daher Bool). Die Pacht-Ausnahme lit c gilt nur bei Fruchtgenuss
    und Überlassung; die Arrondierung nach Abs 3 nur bei Zweck Arrondierung und höchstens 500 m². -/
def ausnahmeFestgestellt (r : Rechtsgeschaeft) : Bool :=
  r.agrarverfahren || r.liegenschaftsteilung || r.oeffentlicherZweck
  || ((r.art == .fruchtgenuss || r.art == .ueberlassung) && r.ohneWirtschaftsgebaeude && decide (r.ueberlassungM2 ≤ 20000))
  || (r.art == .eigentum && r.arrondierungZweck && decide (r.arrondierungM2 ≤ 500))

/-- § 8 Abs 1: Genehmigungspflicht für land- oder forstwirtschaftliche Grundstücke, ohne Ausnahme nach Abs 2 und 3. -/
def genehmigungspflichtFestgestellt (r : Rechtsgeschaeft) : Bool :=
  r.landwirtschaftlich && !ausnahmeFestgestellt r

/-- Ergebnis nach § 10. -/
inductive Ergebnis where
  /-- Nach § 8 keine Genehmigung nötig (Ausnahme nach Abs 2 oder 3, oder kein land- oder forstwirtschaftliches
      Grundstück). Den Erwerb durch Ausländer an allen Grundstücken (§ 2 lit b, 3. Abschnitt) prüft das Modell nicht. -/
  | frei
  /-- § 10 Abs 2: widerspricht jedenfalls dem Interesse (ein Grund lit a, b, c oder k), oder Abs 1 ist verneint (das
      Rechtsgeschäft widerspricht dem Interesse). -/
  | versagen
  /-- § 10 Abs 1: genehmigen, weil nichts widerspricht. -/
  | genehmigen
  /-- Die Wertungen sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis: Vorrang feststehender Ausnahme, dann Versagung (ein Grund des § 10 Abs 2 reicht, oder Abs 1 ist verneint:
    „zu genehmigen, wenn es … nicht widerspricht“), dann Genehmigung, sonst offen. § 10 Abs 1 Satz 2 (vorübergehender
    Bergbau, Sand oder Schotter: „Ein Widerspruch liegt jedenfalls nicht vor“) ist nicht modelliert; `ergebnis` gibt
    für diese Fälle kein verlässliches Ergebnis. -/
def ergebnis (r : Rechtsgeschaeft) (w : Wertungen) : Ergebnis :=
  if !genehmigungspflichtFestgestellt r then .frei
  else
    let widerspruch := Wertung.oder (Wertung.oder w.betriebGefaehrdet
      (Wertung.oder w.bewirtschaftungUnsicher w.spekulativ)) w.keinLandwirt
    match widerspruch with
    | .ja => .versagen
    | .nein =>
      match w.interesseNichtWidersprochen with
      | .ja => .genehmigen
      | .nein => .versagen
      | .offen => .offen
    | .offen =>
      match w.interesseNichtWidersprochen with
      | .nein => .versagen
      | _ => .offen

/-- Ein `ja` links macht eine Oder-Verknüpfung `ja`. -/
theorem ja_oder (x : Wertung) : Wertung.oder .ja x = .ja := by
  cases x <;> rfl

/-- Ein `ja` rechts macht eine Oder-Verknüpfung `ja`. -/
theorem oder_ja_rechts (x : Wertung) : Wertung.oder x .ja = .ja := by
  cases x <;> rfl

/-! ## Satz 1: Versagung geht vor -/

/-- Eine Spekulationsabsicht (§ 10 Abs 2 lit k) schlägt die Zustimmung nach Abs 1. -/
theorem spekulation_versagt (r : Rechtsgeschaeft) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt r = true) (hs : w.spekulativ = .ja) :
    ergebnis r w = .versagen := by
  unfold ergebnis
  simp [hp, hs, oder_ja_rechts, ja_oder]

/-! ## Satz 2: Grenzen -/

/-- Arrondierung: genau 500 m² sind noch frei, 501 m² nicht mehr (nur Zweck Arrondierung). -/
example : ausnahmeFestgestellt
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := true,
      arrondierungM2 := 500 } = true := by
  decide

example : ausnahmeFestgestellt
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := true,
      arrondierungM2 := 501 } = false := by
  decide

/-- Pacht bis 2 ha ohne Wohngebäude: genau 20.000 m² frei; ein Eigentumserwerb derselben Fläche nicht. -/
example : ausnahmeFestgestellt
    { art := .ueberlassung, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := true, ueberlassungM2 := 20000,
      arrondierungZweck := false, arrondierungM2 := 0 } = true := by
  decide

example : ausnahmeFestgestellt
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := true, ueberlassungM2 := 20000,
      arrondierungZweck := false, arrondierungM2 := 0 } = false := by
  decide

/-! ## Beispiele: jeder Ausgang erreicht -/

/-- Eigentumserwerb eines Ackers durch einen Landwirt, keine Wertung entschieden: `offen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
      arrondierungM2 := 0 } {} = .offen := by
  decide

/-- Gleicher Erwerb, Abs 1 bejaht, kein Widerspruch: `genehmigen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
      arrondierungM2 := 0 }
    { interesseNichtWidersprochen := .ja, betriebGefaehrdet := .nein, bewirtschaftungUnsicher := .nein,
      spekulativ := .nein, keinLandwirt := .nein } = .genehmigen := by
  decide

/-- Gleicher Erwerb, aber kein Landwirt ohne Ausnahme (lit b): `versagen`, auch wenn Abs 1 bejaht wäre. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
      arrondierungM2 := 0 }
    { interesseNichtWidersprochen := .ja, keinLandwirt := .ja } = .versagen := by
  decide

/-- Abs 1 verneint, kein Grund nach Abs 2 bejaht: `versagen` (nicht `offen`). -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
      arrondierungM2 := 0 }
    { interesseNichtWidersprochen := .nein } = .versagen := by
  decide

/-- Ein Agrarverfahren (§ 8 Abs 2 lit a): `frei`, auch bei Spekulation (nur dieses Beispiel, kein Satz für alle Wertungen). -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, agrarverfahren := true, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
      arrondierungM2 := 0 }
    { spekulativ := .ja } = .frei := by
  decide

/-- Eine Überlassung über 2 ha (20.001 m², ohne Wohngebäude) ist genehmigungspflichtig: die Grenze ist beidseitig gesichert. -/
example : ausnahmeFestgestellt
    { art := .ueberlassung, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
      oeffentlicherZweck := false, ohneWirtschaftsgebaeude := true, ueberlassungM2 := 20001,
      arrondierungZweck := false, arrondierungM2 := 0 } = false := by
  decide

end AustrianLawLean.KGVG.Genehmigung
