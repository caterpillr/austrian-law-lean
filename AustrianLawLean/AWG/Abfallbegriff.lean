/-!
# Abfallwirtschaftsgesetz 2002: Abfallbegriff, Nebenprodukt und Abfallende (§ 2 Abs 1, 3, 3a und § 5 Abs 1, 1a AWG 2002)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 2 (`NOR40239296`) und § 5 (`NOR40239299`). Beide Bestimmungen lauten in der Fassung vom
1. Jänner 2031 (Abfrage mit `--datum 2031-01-01`) gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 2 Abs 1 AWG:** „Abfälle im Sinne dieses Bundesgesetzes sind bewegliche Sachen, 1. deren sich der Besitzer entledigen will oder entledigt hat oder 2. deren Sammlung, Lagerung, Beförderung und Behandlung als Abfall erforderlich ist, um die öffentlichen Interessen (§ 1 Abs. 3) nicht zu beeinträchtigen.“
* **§ 2 Abs 3 AWG:** „Eine geordnete Sammlung, Lagerung, Beförderung und Behandlung im Sinne dieses Bundesgesetzes ist jedenfalls solange nicht im öffentlichen Interesse (§ 1 Abs. 3) erforderlich, solange 1. eine Sache nach allgemeiner Verkehrsauffassung neu ist oder 2. sie in einer nach allgemeiner Verkehrsauffassung für sie bestimmungsgemäßen Verwendung steht.“
* **§ 2 Abs 3a AWG:** „Ein Stoff oder Gegenstand, der das Ergebnis eines Herstellungsverfahrens ist, dessen Hauptziel nicht die Herstellung dieses Stoffes oder Gegenstands ist, gilt als Nebenprodukt und nicht als Abfall, wenn folgende Voraussetzungen erfüllt sind: 1. es ist sicher, dass der Stoff oder Gegenstand weiterverwendet wird; 2. der Stoff oder Gegenstand kann direkt ohne weitere Verarbeitung, die über die normalen industriellen Verfahren hinausgeht, verwendet werden; 3. der Stoff oder Gegenstand wird als integraler Bestandteil eines Herstellungsprozesses erzeugt und 4. die weitere Verwendung ist zulässig, […]. Der Besitzer des Stoffes oder Gegenstandes hat die Erfüllung aller Voraussetzungen nachzuweisen. Die Nachweise sind mindestens sieben Jahre aufzubewahren und den Behörden auf Verlangen vorzulegen.“
* **§ 5 Abs 1 AWG:** „Soweit eine Verordnung gemäß Abs. 2 oder eine Verordnung gemäß Art. 6 Abs. 2 der Richtlinie 2008/98/EG über Abfälle nicht anderes bestimmt, gelten Altstoffe so lange als Abfälle, bis sie oder die aus ihnen gewonnenen Stoffe unmittelbar als Substitution von Rohstoffen oder von aus Primärrohstoffen erzeugten Produkten verwendet werden. Im Falle einer Vorbereitung zur Wiederverwendung im Sinne von § 2 Abs. 5 Z 6 ist das Ende der Abfalleigenschaft mit dem Abschluss dieses Verwertungsverfahrens erreicht. Das Ende der Abfalleigenschaft kann nur erreicht werden, wenn die einschlägigen, für Produkte geltenden Anforderungen eingehalten werden.“
* **§ 5 Abs 1a AWG:** „Der Besitzer des Stoffes oder Produktes gemäß Abs. 1 hat das Ende der Abfalleigenschaft nachzuweisen. Die Nachweise sind mindestens sieben Jahre aufzubewahren und den Behörden auf Verlangen vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §2" --gericht Vwgh --text` (403 Treffer, die ersten zehn Rechtssätze gelesen) und `ris.py judikatur "AWG 2002 §5" --gericht Vwgh --text` (86 Treffer, die ersten zehn gelesen).
* **Entledigungswille eines Vorbesitzers genügt:** VwGH 13. 10. 2026, Ra 2025/13/0109 (ECLI:AT:VWGH:2026:RA2025130109.L01; Stammrechtssatz Ra 2024/13/0096, 11. 11. 2025, RS 3): „Eine Sache ist schon dann als Abfall zu qualifizieren, wenn bei irgendeinem Vorbesitzer die Entledigungsabsicht bestanden hat.“ Das Modell hat dafür den Eingabewert `entledigungBeiIrgendeinemBesitzer` (Ausprägung der Z 1).
* **Bauherr und Entledigungswille:** VwGH 13. 10. 2026, Ra 2025/13/0109 (ECLI:AT:VWGH:2026:RA2025130109.L02; Stammrechtssatz Ra 2023/13/0144, 21. 6. 2024, RS 2): „Beauftragt ein Bauherr einen Unternehmer etwa damit, Erdaushubarbeiten vorzunehmen und die dabei anfallenden Abfälle zu entsorgen, kann der Entledigungswille des Bauherrn nicht in Zweifel gezogen werden“. Das ist eine
  Frage der Feststellung des Entledigungswillens im Einzelfall und damit Eingabe, kein Rechenschritt.
* **Reihenfolge der Prüfung:** VwGH 11. 11. 2025, Ra 2024/13/0096 (ECLI:AT:VWGH:2025:RA2024130096.L01; Stammrechtssatz Ra 2017/05/0215, 24. 4. 2018, RS 5): „Die Entscheidung, ob bestimmte Sachen als Abfall iSd § 2 Abs. 1 bis 3 AWG 2002 einzustufen sind, umfasst zwingend auch die Beantwortung der Fragen, ob die Voraussetzungen für das Vorliegen eines Nebenprodukts nach § 2 Abs. 3a AWG 2002 gegeben sind und ob ein Abfall seine Abfalleigenschaft nach § 5 AWG 2002 verloren hat.“ Das Modell prüft in genau diesem Dreischritt (`einstufung`).
* **Abfallende ohne Verordnung:** VwGH 27. 8. 2026, Ra 2024/13/0128 (ECLI:AT:VWGH:2026:RA2024130128.L09; Stammrechtssatz Ra 2021/07/0060, 7. 11. 2022, RS 4) hält fest, dass aus dem Urteil des EuGH in der Rs Sappi nicht ableitbar sei, dass „die Feststellung des Endes der Abfalleigenschaft bei Fehlen einer Abfallendeverordnung unmittelbar anhand der allgemeinen Bedingungen nach Art. 6 Abs. 1 Abfallrahmenrichtlinie (bzw. § 5 Abs. 2 AWG 2002) zu erfolgen hätte, wenn das nationale Recht eine Einzelfallentscheidung iSd. Art. 6 Abs. 4 Abfallrahmenrichtlinie gerade nicht vorsieht“.
  Das Modell wendet deshalb den Maßstab des § 5 Abs 1 an (unmittelbare Substitutionsverwendung) und hat für ein Ende nach einer Verordnung einen eigenen Ausgang (`verordnungMassgebend`).

## Befunde

* **Wer sich entledigen will, hat Abfall, auch bei einer neuen Sache (`neue_sache_mit_entledigung_abfall`).** Der Abs 3 nimmt nur die Z 2 (öffentliches Interesse) zurück, nicht die Z 1 (Entledigung). Eine nach der Verkehrsauffassung neue Sache ohne Entledigungswillen ist dagegen kein Abfall (`neue_sache_ohne_entledigung_kein_abfall`).
* **Ein Nebenprodukt ist nie Abfall (`nebenprodukt_nie_abfall`)**, wenn alle vier Voraussetzungen des Abs 3a vorliegen; fehlt eine, ist die Rechtsfolge nicht „Abfall“, sondern die Einstufung nach Abs 1 (`nebenprodukt_unvollstaendig`).
* **Abfallende nur bei Altstoffen und nur mit Produktanforderungen (`abfallende_braucht_produktanforderungen`).** Wer einen Altstoff unmittelbar als Rohstoffersatz verwendet, aber die Produktanforderungen nicht einhält, hat weiter Abfall; die Nachweispflicht (Abs 1a) liegt beim Besitzer, die Aufbewahrung beträgt mindestens sieben Jahre (`aufbewahrung_genuegt`).

**Annahmen:** (1) Die Wertungen „Entledigungswille“, „öffentliches Interesse“, „nach allgemeiner Verkehrsauffassung neu“, die bestimmungsgemäße Verwendung (Abs 3 Z 2) sowie die vier Voraussetzungen des Nebenprodukts sind **Eingaben**. (2) Beim Abfallende ohne Verordnung ist „Altstoff“ (§ 2 Abs 4 Z 1) Eingabe.
(3) Der Satz 2 von § 2 Abs 3 (Mist, Jauche, Gülle, organisch kompostierbares Material im land- und forstwirtschaftlichen Betrieb) wird als Eingabe `landwirtschaftlichVerwendet` zur Z 2 abgebildet (er nimmt nur die Z 2 zurück). (4) Der Wortlaut des Abs 3 spricht von „jedenfalls solange nicht … erforderlich“; das Modell nimmt die Z 2 für diese Fälle als nicht erfüllt.

## Nicht modelliert

* Verordnungen über das Ende der Abfalleigenschaft (§ 5 Abs 2 bis 6), Abfallende nach Unionsrecht (§ 5 Abs 7), Ausstufung (siehe `AWG.Ausstufung`), die Begriffe „gefährliche Abfälle“, „Problemstoffe“ u. a. (§ 2 Abs 4 und folgende), die Verbindung beweglicher Sachen mit dem Boden (§ 2 Abs 2 Satz 1),
  Entgelt für eine Sache (Abs 2 Satz 2), die Beweislast im Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Abfallbegriff

/-- Der Sachverhalt für die Einstufung einer beweglichen Sache nach § 2 Abs 1, 3 und 3a AWG; alle Wertungen sind Eingaben. -/
structure Sache where
  /-- Eine bewegliche Sache (§ 2 Abs 1). -/
  beweglich : Bool
  /-- Z 1: Bei irgendeinem Besitzer (auch einem Vorbesitzer) besteht oder bestand die Entledigungsabsicht (VwGH Ra 2025/13/0109, L01). -/
  entledigungBeiIrgendeinemBesitzer : Bool
  /-- Z 2: Sammlung, Lagerung, Beförderung und Behandlung als Abfall sind erforderlich, um die öffentlichen Interessen (§ 1 Abs 3) nicht zu beeinträchtigen. -/
  oeffentlichesInteresse : Bool
  /-- Abs 3 Z 1: Die Sache ist nach allgemeiner Verkehrsauffassung neu. -/
  neu : Bool
  /-- Abs 3 Z 2: Die Sache steht in einer nach allgemeiner Verkehrsauffassung bestimmungsgemäßen Verwendung. -/
  bestimmungsgemaesseVerwendung : Bool
  /-- Abs 3 Satz 2: Mist, Jauche, Gülle oder organisch kompostierbares Material, im land- und forstwirtschaftlichen Betrieb angefallen und dort einer zulässigen Verwendung zugeführt. -/
  landwirtschaftlichVerwendet : Bool
  deriving DecidableEq, Repr

/-- Die vier Voraussetzungen des Nebenprodukts (§ 2 Abs 3a Z 1 bis 4) und das Ergebnis eines Herstellungsverfahrens, dessen Hauptziel nicht dieser Stoff ist. -/
structure Nebenprodukt where
  /-- Ergebnis eines Herstellungsverfahrens, dessen Hauptziel nicht die Herstellung dieses Stoffes oder Gegenstands ist. -/
  ergebnisEinesHerstellungsverfahrens : Bool
  /-- Z 1: Es ist sicher, dass der Stoff oder Gegenstand weiterverwendet wird. -/
  weiterverwendungSicher : Bool
  /-- Z 2: Direkte Verwendung ohne weitere Verarbeitung über normale industrielle Verfahren hinaus. -/
  direktVerwendbar : Bool
  /-- Z 3: Integraler Bestandteil eines Herstellungsprozesses. -/
  integralerBestandteil : Bool
  /-- Z 4: Die weitere Verwendung ist zulässig. -/
  verwendungZulaessig : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 3a AWG: Alle Voraussetzungen erfüllt, also Nebenprodukt. -/
def Nebenprodukt.istNebenprodukt (n : Nebenprodukt) : Bool :=
  n.ergebnisEinesHerstellungsverfahrens && n.weiterverwendungSicher && n.direktVerwendbar && n.integralerBestandteil && n.verwendungZulaessig

/-- Die Angaben zum Ende der Abfalleigenschaft nach § 5 Abs 1 AWG. -/
structure Abfallende where
  /-- Altstoff im Sinn des § 2 Abs 4 Z 1 (getrennt gesammelter Abfall oder aus Abfall gewonnener Stoff für eine zulässige Verwertung). -/
  altstoff : Bool
  /-- Es besteht eine Verordnung nach § 5 Abs 2 oder nach Art. 6 Abs. 2 der Richtlinie 2008/98/EG, die das Abfallende abweichend regelt. -/
  verordnungVorhanden : Bool
  /-- Satz 1: Der Stoff oder die daraus gewonnenen Stoffe werden unmittelbar als Substitution von Rohstoffen oder von aus Primärrohstoffen erzeugten Produkten verwendet. -/
  unmittelbarAlsRohstoffersatz : Bool
  /-- Satz 2: Vorbereitung zur Wiederverwendung (§ 2 Abs 5 Z 6) abgeschlossen. -/
  vorbereitungWiederverwendungAbgeschlossen : Bool
  /-- Satz 3: Die einschlägigen, für Produkte geltenden Anforderungen werden eingehalten. -/
  produktanforderungenEingehalten : Bool
  deriving DecidableEq, Repr

/-- Der Ausgang der Einstufung. -/
inductive Einstufung where
  /-- Weder Z 1 noch Z 2 des § 2 Abs 1 treffen zu (oder die Sache ist nicht beweglich). -/
  | keinAbfallBegriffNichtErfuellt
  /-- Nebenprodukt nach § 2 Abs 3a: gilt nicht als Abfall. -/
  | nebenprodukt
  /-- Abfall im Sinn des § 2 Abs 1 AWG. -/
  | abfall
  /-- Die Abfalleigenschaft ist nach § 5 Abs 1 beendet. -/
  | abfallEnde
  /-- Für das Ende der Abfalleigenschaft ist eine Verordnung maßgebend (§ 5 Abs 1 Satz 1 „soweit eine Verordnung … nicht anderes bestimmt“), das Modell entscheidet nicht. -/
  | verordnungMassgebend
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 2 mit Abs 3: Die Z 2 gilt nicht, solange die Sache nach der Verkehrsauffassung neu ist, bestimmungsgemäß verwendet wird oder (Satz 2) im land- und forstwirtschaftlichen Betrieb zulässig verwendet wird. -/
def z2Erfuellt (s : Sache) : Bool :=
  s.oeffentlichesInteresse && !(s.neu || s.bestimmungsgemaesseVerwendung || s.landwirtschaftlichVerwendet)

/-- § 2 Abs 1 AWG: bewegliche Sache und (Entledigung nach Z 1 oder öffentliches Interesse nach Z 2, soweit Abs 3 sie nicht zurücknimmt). -/
def abfallNachAbs1 (s : Sache) : Bool :=
  s.beweglich && (s.entledigungBeiIrgendeinemBesitzer || z2Erfuellt s)

/-- § 5 Abs 1 AWG: Bei Altstoffen endet die Abfalleigenschaft, wenn der Stoff unmittelbar als Rohstoffersatz verwendet wird (oder die Vorbereitung zur Wiederverwendung abgeschlossen ist) und die Produktanforderungen
    eingehalten werden. Nur Altstoffe gelten nach Satz 1 so lange als Abfälle; andere Abfälle behalten die Eigenschaft in diesem Modell. -/
def abfallEndeErreicht (a : Abfallende) : Bool :=
  a.altstoff && (a.unmittelbarAlsRohstoffersatz || a.vorbereitungWiederverwendungAbgeschlossen) && a.produktanforderungenEingehalten

/-- Die Einstufung in der Reihenfolge der Rechtsprechung (VwGH Ra 2024/13/0096, L01): erst Abfallbegriff (§ 2 Abs 1 bis 3), dann Nebenprodukt (Abs 3a), dann Abfallende (§ 5). -/
def einstufung (s : Sache) (n : Nebenprodukt) (a : Abfallende) : Einstufung :=
  if n.istNebenprodukt then .nebenprodukt
  else if !(abfallNachAbs1 s) then .keinAbfallBegriffNichtErfuellt
  else if a.verordnungVorhanden then .verordnungMassgebend
  else if abfallEndeErreicht a then .abfallEnde
  else .abfall

/-- Aufbewahrung der Nachweise (§ 2 Abs 3a Satz 3 und 4, § 5 Abs 1a Satz 2 AWG): mindestens sieben Jahre. -/
def aufbewahrungGenuegt (jahre : Nat) : Bool := decide (7 ≤ jahre)

/-- (Definitionssatz, ausgewiesen: entfaltet `einstufung`.) Ein Nebenprodukt im Sinn des Abs 3a ist nie Abfall. -/
theorem nebenprodukt_nie_abfall (s : Sache) (n : Nebenprodukt) (a : Abfallende) (h : n.istNebenprodukt = true) :
    einstufung s n a = .nebenprodukt := by
  simp [einstufung, h]

/-- Fehlt eine Voraussetzung des Abs 3a, ist die Rechtsfolge nicht „Nebenprodukt“. -/
theorem nebenprodukt_unvollstaendig (s : Sache) (n : Nebenprodukt) (a : Abfallende) (h : n.istNebenprodukt = false) :
    einstufung s n a ≠ .nebenprodukt := by
  unfold einstufung
  simp only [h]
  by_cases h1 : abfallNachAbs1 s = true <;> by_cases h2 : a.verordnungVorhanden = true <;>
    by_cases h3 : abfallEndeErreicht a = true <;> simp [h1, h2, h3]

/-- (Definitionssatz, ausgewiesen: entfaltet `abfallNachAbs1`.) Eine neue Sache ohne Entledigungswillen ist kein Abfall (Abs 3 Z 1 nimmt die Z 2 zurück). -/
theorem neue_sache_ohne_entledigung_kein_abfall (s : Sache) (hn : s.neu = true) (he : s.entledigungBeiIrgendeinemBesitzer = false) :
    abfallNachAbs1 s = false := by
  simp [abfallNachAbs1, z2Erfuellt, hn, he]

/-- (Definitionssatz, ausgewiesen: entfaltet `abfallNachAbs1`.) Wer sich einer neuen Sache entledigen will, hat Abfall: Abs 3 nimmt nur die Z 2 zurück, nicht die Z 1. -/
theorem neue_sache_mit_entledigung_abfall (s : Sache) (hb : s.beweglich = true) (_hn : s.neu = true)
    (he : s.entledigungBeiIrgendeinemBesitzer = true) : abfallNachAbs1 s = true := by
  simp [abfallNachAbs1, hb, he]

/-- (Definitionssatz, ausgewiesen: entfaltet `abfallEndeErreicht`.) Ohne Produktanforderungen endet die Abfalleigenschaft nicht (§ 5 Abs 1 Satz 3), auch wenn der Stoff als Rohstoffersatz verwendet wird. -/
theorem abfallende_braucht_produktanforderungen (a : Abfallende) (h : a.produktanforderungenEingehalten = false) :
    abfallEndeErreicht a = false := by
  simp [abfallEndeErreicht, h]

/-- Sieben Jahre genügen, sechs nicht. -/
theorem aufbewahrung_genuegt : aufbewahrungGenuegt 7 = true ∧ aufbewahrungGenuegt 6 = false ∧ aufbewahrungGenuegt 10 = true := by
  decide

/-- Beispielsache: bewegliche Sache, deren sich der Besitzer entledigen will. -/
def altesSofa : Sache := ⟨true, true, false, false, false, false⟩

/-- Beispielsache: Neuware im Regal, ohne Entledigungswillen. -/
def neuware : Sache := ⟨true, false, true, true, false, false⟩

/-- Kein Nebenprodukt (Beispiel). -/
def keinNebenprodukt : Nebenprodukt := ⟨true, true, true, true, false⟩

/-- Alle vier Voraussetzungen erfüllt (Beispiel). -/
def sagespaene : Nebenprodukt := ⟨true, true, true, true, true⟩

/-- Altstoff, der als Rohstoffersatz verwendet wird und die Produktanforderungen einhält (Beispiel). -/
def recyclatEingesetzt : Abfallende := ⟨true, false, true, false, true⟩

/-- Altstoff, noch nicht verwendet (Beispiel). -/
def recyclatLager : Abfallende := ⟨true, false, false, false, true⟩

/-- Nicht-Leerheit: Alle fünf Ausgänge der Einstufung werden erreicht. -/
theorem alle_ausgaenge :
    einstufung altesSofa keinNebenprodukt recyclatLager = .abfall ∧
    einstufung neuware keinNebenprodukt recyclatLager = .keinAbfallBegriffNichtErfuellt ∧
    einstufung altesSofa sagespaene recyclatLager = .nebenprodukt ∧
    einstufung altesSofa keinNebenprodukt recyclatEingesetzt = .abfallEnde ∧
    einstufung altesSofa keinNebenprodukt { recyclatEingesetzt with verordnungVorhanden := true } = .verordnungMassgebend := by
  decide

end AustrianLawLean.AWG.Abfallbegriff
