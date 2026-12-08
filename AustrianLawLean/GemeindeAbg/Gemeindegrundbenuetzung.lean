/-!
# Kärntner Gemeindegrund-Benützungsabgabe für Gemeindeunternehmen (K-GGBG §§ 1 bis 3)

Fassung: RIS, Landesrecht Kärnten in der geltenden Fassung am 7. Dezember 2026 (Abruf am 8. 12. 2026), CC BY 4.0. Kärntner Gemeindegrund-Benützungsabgabegesetz (K-GGBG, Gesetzesnummer 10000019, LGBl. Nr. 2/1959 zuletzt geändert durch LGBl. Nr. 85/2013):
§ 1 (`LKT12000051`), § 2 (`LKT40009269`, ab 1. 1. 2014), § 3 (`LKT40005896`). Das Gesetz hat insgesamt nur diese drei Paragraphen (und die Inkrafttretensbestimmung Anl. 1, `LKT40005898`). Die Fassung ab 1. Jänner 2027
(Abruf mit `ris.py gesetz ... --land Kärnten --datum 2027-01-01`) hat dieselben Dokumente mit denselben Daten: **keine Änderung**. Das Modul liegt neben `GemeindeAbg.Gebrauchsabgabe`, das für Kärnten nur die allgemeine Gebrauchsabgabe (K-GAbgG) enthält, nicht die Abgabe der Gemeindeunternehmen;
`GemeindeAbg.Gebrauchsabgabe` führt für Oberösterreich, Salzburg, Tirol und die Steiermark die entsprechenden Abgaben gemeindeeigener Unternehmen.
Einordnung im Finanzausgleich (nicht im K-GGBG genannt): Abgaben „für den Gebrauch von öffentlichem Grund in den Gemeinden und des darüber befindlichen Luftraumes“ sind ausschließliche Gemeindeabgaben (§ 16 Abs 1 Z 14 und Abs 2 FAG 2024, `NOR40261443`).

Zitate (Wortlaut RIS):
* **§ 1 Abs 1 und 2 (`LKT12000051`):** „Die Gemeinden sind berechtigt, für die Benützung öffentlichen Gemeindegrundes und des darüber befindlichen Luftraumes durch Anlagen ihrer eigenen, der Versorgung mit Energie (z. B. Elektrizität und Wärme), Gas und Wasser dienenden Unternehmen sowie ihrer eigenen Verkehrsbetriebe eine Abgabe zu erheben. Als Gemeindeunternehmen gelten auch jene Unternehmen, an denen die Gemeinde mit mehr als 50 vH der Anteile bzw. des Kapitals beteiligt ist.“ „Die der Gemeinde nach diesem Gesetz obliegenden Aufgaben sind solche des eigenen Wirkungsbereiches.“
* **§ 2 Abs 1 bis 3 (`LKT40009269`):** „Die Abgabe ist nach einem Hundertsatz der Nettoerlöse aus den jeweiligen Versorgungsleistungen des betreffenden Unternehmens im Gemeindegebiet zu bemessen. Der Hundertsatz darf 6 v.H. der Bemessungsgrundlage jährlich nicht überschreiten. Pauschalvereinbarungen sind zulässig.“ „Die Abgabe wird für jedes Jahr mit 31. Jänner des nachfolgenden Jahres fällig. Vorauszahlungen können im Vereinbarungswege festgesetzt werden.“ „Über Streitigkeiten aus Vereinbarungen gemäß den Abs. 1 und 2 entscheidet die Abgabenbehörde mit Bescheid.“
* **§ 3 Abs 1 bis 3 (`LKT40005896`):** „Abgabepflichtiger ist das betreffende Unternehmen gemäß § 1 Abs. 1.“ „Werden über Versorgungsleitungen des Abgabepflichtigen gemäß Abs. 1 auch Versorgungsleistungen anderer Unternehmen im Gemeindegebiet erbracht, ist die Abgabe auch für diese Benützungen zu entrichten. Dabei ist die Abgabe zugrunde zu legen, welche der Abgabenpflichtige gemäß Abs. 1 für die von ihm selbst erbrachten Leistungen zu entrichten hat.“
  „Der Abgabepflichtige hat die auf der jeweiligen Versorgungsleistung lastende Abgabe zusätzlich zu den Systemnutzungstarifen und allfälligen Zuschlägen weiter zu verrechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (8. 12. 2026): `ris.py judikatur "K-GGBG"` beim VwGH, VfGH und Landesverwaltungsgericht: je 0 Treffer. **Keine Rechtsprechung** zum K-GGBG gefunden (nicht „es gibt keine“: nur die Abfrage nach der Norm; Volltextsuche mit den Suchworten `Gemeindegrund-Benützungsabgabegesetz` und `Gemeindegrund-Benützungsabgabe Kärnten` bei VfGH, VwGH und Landesverwaltungsgerichten: je 0 Treffer). **Kein Praxisfall.**

## Befunde

* **Das Gesetz ist eine Ermächtigung mit Obergrenze, kein Tarif (`satz_im_rahmen`):** „berechtigt“ (§ 1 Abs 1), der Hundertsatz darf 6 v.H. der Nettoerlöse nicht überschreiten (§ 2 Abs 1); den Satz selbst nennt das Gesetz nicht (Eingabe). Ohne Satz ist die Frage nach dem Rahmen weder „ja“ noch „nein“ (`imRahmen none = none`).
* **Das Gesetz kennt keine Befreiung und keinen Ermäßigungstatbestand:** Es hat nur die drei Paragraphen oben (kein „Befreiungen“-Paragraph; das ist „nicht geregelt“, nicht „nicht gefunden“).
* **Der Rahmen von 6 v.H. ist eine Obergrenze je Jahr und je Bemessungsgrundlage (`abgabe_hoechstens_6_prozent`):** Die Abgabe liegt bei jedem Hundertsatz im Rahmen und jedem Betrag der Nettoerlöse nie über sechs Hundertstel der Nettoerlöse.
* **Durchleitung: Wer fremde Leistungen durch seine Leitungen führt, zahlt auch dafür (§ 3 Abs 2).** Der Wortlaut sagt, es sei „die Abgabe zugrunde zu legen, welche der Abgabenpflichtige gemäß Abs. 1 für die von ihm selbst erbrachten Leistungen zu entrichten hat“; das Modell liest das als **Lesart** so, dass derselbe Hundertsatz auf die Nettoerlöse der fremden Leistungen angewendet wird (`durchleitung_gleicher_satz`).
  Offen bleibt, welche Nettoerlöse für die fremde Leistung maßgeblich sind (Entgelt des Dritten oder Systemnutzungsentgelt), weil der Wortlaut dazu nichts sagt.
* **Pauschalvereinbarungen sind zulässig, ihr Verhältnis zur Obergrenze ist im Wortlaut nicht geregelt:** Das Modell prüft als **Lesart**, dass auch ein Pauschalbetrag, auf die Nettoerlöse bezogen, 6 v.H. nicht überschreiten darf (`pauschale_im_rahmen`); der Wortlaut sagt, die Obergrenze gelte für „den Hundertsatz“ und „Pauschalvereinbarungen sind zulässig“, ohne die Obergrenze ausdrücklich auf sie zu erstrecken. **Frage für ein Issue:** Darf eine Pauschale rechnerisch über 6 v.H. liegen? (Frage zu Rechtsprechung oder Materialien, nicht gefunden.)
* **Für Verkehrsbetriebe nennt § 2 nur „Versorgungsleistungen“:** § 1 Abs 1 erfasst auch „eigene Verkehrsbetriebe“, aber die Bemessungsgrundlage ist nach dem Wortlaut „Nettoerlöse aus den jeweiligen Versorgungsleistungen“; ob damit bei einem Verkehrsbetrieb die Erlöse aus der Beförderung gemeint sind, sagt der Wortlaut nicht (Lesart: ja). Das Modell nimmt für alle Unternehmensarten die Nettoerlöse im Gemeindegebiet als Eingabe.

**Annahmen:** (1) Beträge in Cent; Hundertsatz in Promille, damit auch halbe Hundertstel darstellbar sind (6 v.H. sind 60 Promille). (2) Die Abgabe wird auf ganze Cent abgerundet (der Wortlaut regelt keine Rundung); die Nettoerlöse sind Eingabe ohne Umsatzsteuer (§ 16 Abs 3 FAG 2024: Die Umsatzsteuer gehört nicht zur Bemessungsgrundlage, wenn sie vom Entgelt bemessen wird). (3) Der Hundertsatz ist Eingabe; Form seiner Festsetzung (Verordnung oder Vereinbarung) regelt das Gesetz nicht.
(4) Beteiligung in Promille des Kapitals: „mehr als 50 vH“ ist `500 < Promille`. (5) Lesarten zu Durchleitung, Pauschale und Verkehrsbetrieb siehe Befunde.

## Nicht modelliert

* Die Feststellung, ob eine Anlage dem Unternehmen dient, der Versorgung mit „Energie, Gas und Wasser“ (Art der Leistung) und ob öffentlicher Gemeindegrund benützt wird; Pauschalvereinbarungen im Einzelnen und Vorauszahlungen (§ 2 Abs 2), das Verfahren (Bescheid, § 2 Abs 3), die Weiterverrechnung an Kunden (Pflicht nach § 3 Abs 3), die Aufteilung auf mehrere Gemeinden und die Beteiligung der Gemeinde über mehrere Stufen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Gemeindegrundbenuetzung

/-- Die Art des Unternehmens nach § 1 Abs 1: Versorgung (Energie, Gas, Wasser) oder Verkehr. -/
inductive Unternehmensart where
  /-- Versorgung mit Energie (Elektrizität, Wärme), Gas und Wasser. -/
  | versorgung
  /-- Verkehrsbetrieb der Gemeinde. -/
  | verkehr
  /-- Eine andere Tätigkeit (nicht erfasst). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 1 zweiter Satz: Gemeindeunternehmen ist ein eigenes Unternehmen der Gemeinde oder ein Unternehmen, an dem die Gemeinde mit mehr als 50 vH der Anteile oder des Kapitals beteiligt ist (Beteiligung in Promille). -/
def istGemeindeunternehmen (eigen : Bool) (beteiligungPromille : Nat) : Bool := eigen || decide (500 < beteiligungPromille)

/-- § 1 Abs 1: Erfasst sind Versorgungsunternehmen (Energie, Gas, Wasser) und Verkehrsbetriebe der Gemeinde (eigene oder mit mehr als 50 vH beteiligte), nicht sonstige Unternehmen. -/
def erfasst (art : Unternehmensart) (eigen : Bool) (beteiligungPromille : Nat) : Bool :=
  istGemeindeunternehmen eigen beteiligungPromille && (art == .versorgung || art == .verkehr)

/-- § 2 Abs 1: Der Höchstsatz in Promille der Nettoerlöse (6 v.H.). -/
def hoechstsatzPromille : Nat := 60

/-- § 2 Abs 1: Ist der Hundertsatz der Gemeinde (Promille) im Rahmen, also höchstens 6 v.H.? `none`, wenn kein Satz gegeben ist (nicht gelesen oder nicht festgesetzt). -/
def imRahmen (satzPromille : Option Nat) : Option Bool := satzPromille.map (fun s => decide (s ≤ hoechstsatzPromille))

/-- § 2 Abs 1: Die Abgabe in Cent: Hundertsatz (Promille) mal Nettoerlöse im Gemeindegebiet (Cent), abgerundet (Annahme 2). -/
def abgabe (satzPromille nettoerloese : Nat) : Nat := nettoerloese * satzPromille / 1000

/-- § 3 Abs 2 (Lesart): Für Versorgungsleistungen anderer Unternehmen über die Leitungen des Abgabepflichtigen derselbe Hundertsatz auf die Nettoerlöse der fremden Leistungen. -/
def durchleitung (satzPromille fremdeNettoerloese : Nat) : Nat := abgabe satzPromille fremdeNettoerloese

/-- § 2 Abs 1 (Lesart): Auch eine Pauschale (Cent) darf, auf die Nettoerlöse (Cent) bezogen, 6 v.H. nicht überschreiten: `100 * pauschale ≤ 6 * nettoerloese`. -/
def pauschaleImRahmen (pauschale nettoerloese : Nat) : Bool := decide (100 * pauschale ≤ 6 * nettoerloese)

/-- § 2 Abs 2: Die Abgabe für ein Jahr wird am 31. Jänner des nachfolgenden Jahres fällig (Jahr, Monat, Tag). -/
def faelligkeit (jahr : Nat) : Nat × Nat × Nat := (jahr + 1, 1, 31)

/-! ## Beispiele und Sätze -/

/-- Rahmen: genau 6 v.H. (60 Promille) ist zulässig, 6,1 v.H. (61 Promille) nicht; ohne Satz keine Aussage (`none`); alle drei Ausgänge. -/
theorem satz_im_rahmen :
    imRahmen (some 60) = some true ∧ imRahmen (some 61) = some false ∧ imRahmen (some 0) = some true ∧ imRahmen none = none := by decide

/-- Befund: Die Abgabe liegt bei jedem zulässigen Hundertsatz (höchstens 60 Promille) nie über sechs Hundertsteln der Nettoerlöse (für alle Nettoerlöse). -/
theorem abgabe_hoechstens_6_prozent (s n : Nat) (h : s ≤ hoechstsatzPromille) : 100 * abgabe s n ≤ 6 * n := by
  unfold abgabe hoechstsatzPromille at *
  have h1 : n * s / 1000 * 1000 ≤ n * s := Nat.div_mul_le_self _ _
  have h2 : n * s ≤ n * 60 := Nat.mul_le_mul_left _ h
  omega

/-- Zahlenbeispiel (erfundene Zahlen): Nettoerlöse im Gemeindegebiet von 2 Mio. Euro (200 000 000 Cent) und 5 v.H.: 100 000 Euro (10 000 000 Cent); bei 6 v.H. 120 000 Euro; bei 6,1 v.H. wäre der Satz unzulässig. -/
theorem abgabe_beispiel :
    abgabe 50 200000000 = 10000000 ∧ abgabe 60 200000000 = 12000000 ∧ abgabe 0 200000000 = 0 ∧ abgabe 33 1000 = 33 ∧ abgabe 33 1 = 0 := by decide

/-- Die Abgabe wächst mit dem Hundertsatz und den Nettoerlösen (schwach monoton). -/
theorem abgabe_monoton {s s' n n' : Nat} (hs : s ≤ s') (hn : n ≤ n') : abgabe s n ≤ abgabe s' n' := by
  unfold abgabe
  exact Nat.div_le_div_right (Nat.mul_le_mul hn hs)

/-- Lesart (Durchleitung, § 3 Abs 2): Derselbe Hundertsatz wie für die eigenen Leistungen: bei 5 v.H. und fremden Nettoerlösen von 100 000 Euro (10 000 000 Cent) sind es 5 000 Euro (500 000 Cent). -/
theorem durchleitung_gleicher_satz :
    durchleitung 50 10000000 = 500000 ∧ durchleitung 50 10000000 = abgabe 50 10000000 := by decide

/-- Lesart (Pauschale): Eine Pauschale von 120 000 Euro bei Nettoerlösen von 2 Mio. Euro (genau 6 v.H.) ist im Rahmen, ein Cent mehr nicht. -/
theorem pauschale_im_rahmen :
    pauschaleImRahmen 12000000 200000000 = true ∧ pauschaleImRahmen 12000001 200000000 = false ∧ pauschaleImRahmen 0 0 = true := by decide

/-- § 1 Abs 1: Gemeindeunternehmen und Unternehmensarten: ein Unternehmen mit 51 vH Beteiligung ist erfasst, eines mit genau 50 vH nicht (mehr als 50 vH), eigene Betriebe immer; eine sonstige Tätigkeit nicht. Alle Ausgänge. -/
theorem erfasst_beispiele :
    erfasst .versorgung false 510 = true ∧ erfasst .versorgung false 500 = false ∧ erfasst .verkehr true 0 = true ∧
    erfasst .sonstige true 1000 = false ∧ erfasst .versorgung false 0 = false := by decide

/-- § 2 Abs 2: Fällig am 31. Jänner des Folgejahres. -/
theorem faelligkeit_beispiel : faelligkeit 2026 = (2027, 1, 31) := by decide

end AustrianLawLean.GemeindeAbg.Gemeindegrundbenuetzung
