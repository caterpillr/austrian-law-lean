import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fachhochschulgesetz: Anerkennung von Prüfungen und Kompetenzen (§ 12 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer 10009895), § 12 (`NOR40282394`, BGBl. I Nr. 133/2026; davor `NOR40278446`), gelesen am 13.
Dezember 2026. Zum Verweis auf das Universitätsgesetz: UG 2002 § 78 (`NOR40269711`), gelesen am 13. Dezember 2026.

Zitate:
* **§ 12 Abs 1 FHG:** „Bezüglich der Anerkennung von Prüfungen, anderen Studienleistungen und Kompetenzen gilt das Prinzip der
  lehrveranstaltungsbezogenen Anerkennung oder der modulbezogenen Anerkennung von Lernergebnissen. Auf Antrag der oder des
  Studierenden sind Prüfungen, andere Studienleistungen und Kompetenzen anzuerkennen, wenn keine wesentlichen Unterschiede mit
  dem Anforderungsprofil hinsichtlich Inhalt und Umfang der zu erlassenden Lehrveranstaltungen oder den zu erlassenden Modulen
  bestehen. Eine Wissensüberprüfung ist in diesen Fällen nicht vorzusehen.“
* **§ 12 Abs 3 FHG:** „Die Fachhochschule kann absolvierte Prüfungen im Sinne des § 78 Abs. 1 Z 2 lit. b bis d UG anerkennen, wobei sie absolvierte Prüfungen im Sinne
  des § 78 Abs. 1 Z 2 lit b und c bis zu einem Höchstausmaß von 60 ECTS-Anrechnungspunkten sowie berufliche oder außerberufliche Kompetenzen bis zu einem Höchstausmaß von 60
  ECTS-Anrechnungspunkten anerkennen kann. Diese Anerkennungen sind bis zu einem Höchstausmaß von insgesamt 90 ECTS-Anrechnungspunkten
  zulässig.“
* **§ 78 Abs 1 Z 2 UG:** „sie an einer der folgenden Bildungseinrichtungen abgelegt wurden: a) einer anerkannten postsekundären
  Bildungseinrichtung gemäß § 51 Abs. 2 Z 1; b) einer berufsbildenden höheren Schule in den für die künftige Berufstätigkeit
  erforderlichen berufsqualifizierenden Fächern; c) einer allgemeinbildenden höheren Schule unter besonderer Berücksichtigung der
  musischen oder der sportlichen Ausbildung in künstlerischen und künstlerisch-wissenschaftlichen sowie in sportlichen und
  sportlich-wissenschaftlichen Fächern; d) einem österreichischen Konservatorium mit Öffentlichkeitsrecht.“
* **§ 3 Abs 2 Z 2 FHG** (Umfang der Studien, `NOR40278442`): „Der Arbeitsaufwand für Fachhochschul-Bachelorstudiengänge hat 180
  ECTS-Anrechnungspunkte und für Fachhochschul-Masterstudiengänge 60, 90 oder 120 ECTS-Anrechnungspunkte zu betragen […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "FHStG"` bei VwGH (25 Treffer, 10 angesehen), VfGH (0 Treffer) und Justiz (2 Treffer,
beide zu § 18 FHStG, siehe `FHG/Pruefungen.lean`). Keine Entscheidung betrifft die Obergrenzen des § 12 Abs 3 FHG. Eine Suche nach
`FHStG §12` (alte Zählung) wurde nicht eigens gemacht.

## Befunde

* **Die Obergrenze gilt nur für zwei Herkunftsarten (`Herkunft`, `zaehltFuerDeckel`):** § 12 Abs 3 verweist auf § 78 Abs 1 Z 2 lit b
  und c UG, also auf Prüfungen an berufsbildenden höheren Schulen und an allgemeinbildenden höheren Schulen mit musischer oder
  sportlicher Ausbildung. Prüfungen einer anerkannten postsekundären Einrichtung (lit a, etwa einer Universität) und eines
  Konservatoriums (lit d) stehen nicht in Abs 3; das Modell zählt sie nicht auf die Höchstausmaße. Das ist die Lesung des Wortlauts
  von Abs 3 (Anwendung des Verweises); das Modell sagt nicht, dass für lit a und d unbegrenzt anerkannt wird, sondern nur, dass Abs 3
  für sie keine Grenze setzt.
* **Die 60 und 60 ergeben nicht 120 (`hoechstausmass_summe`, `gesamt_hoechstens_90`):** Wer die Grenzen beider Arten voll nutzt, kommt
  auf höchstens 90 ECTS, nicht auf 120 (`beispiel_sechzig_sechzig`). Die Summengrenze bindet erst, wenn beide Arten zusammen mehr als 90
  ausmachen (`summe_bindet_erst_ueber_90`).
* **Monotonie (`zulaessig_mono`):** Wer weniger anerkennen will, bleibt innerhalb der Grenzen, wenn mehr es war.
* **Grenzen beidseitig (`grenze_schulpruefungen`, `grenze_kompetenzen`, `grenze_gesamt`):** 60 und 90 ECTS sind zulässig, 61 und 91 nicht.
* **Die Obergrenze bindet bei kleinen Studien nicht (`deckel_master60_nicht_bindend`):** Ein Masterstudium hat nach § 3 Abs 2 Z 2 FHG
  mindestens 60 ECTS; die Grenze von 90 liegt darüber. Abs 3 enthält keine Mindestleistung, die im Studium zu erbringen bleibt; ob
  andere Bestimmungen (Abs 1 „wesentliche Unterschiede“, Abschlussarbeit und Gesamtprüfung nach § 3 Abs 2 Z 6) das begrenzen, ist nicht modelliert.
* **Abs 1 ist eine Wertung (`pflicht`):** „Keine wesentlichen Unterschiede“ ist ein unbestimmter Rechtsbegriff; fehlt der Antrag, gibt
  es keine Pflicht (`pflicht_ohne_antrag`), steht ein wesentlicher Unterschied fest, gibt es sie nicht (`pflicht_unterschied`), steht fest, dass keiner besteht, gibt es sie (`pflicht_beispiele`), sonst ist das Ergebnis offen.

## Nicht modelliert

* Das Verfahren (wer entscheidet, Frist, Bescheid oder nicht), die Validierung nach Abs 4, die berufliche Anerkennung nach Abs 2.
* Ob eine Fachhochschule außerhalb der Grenzen des Abs 3 überhaupt nach Abs 1 anerkennen muss: Das Modell führt Abs 1 als
  Wertung, ohne zu klären, wie sich die „kann“-Formulierung des Abs 3 und die Pflicht des Abs 1 zueinander verhalten (Auslegungsfrage, nicht entschieden).
* Die Zuordnung einer Leistung zu einer Herkunftsart (`Herkunft`) und die Zahl ihrer ECTS sind Eingaben.
* Die Einschränkung auf Fächer innerhalb von lit b („in den für die künftige Berufstätigkeit erforderlichen berufsqualifizierenden Fächern“) und lit c („in künstlerischen und
  künstlerisch-wissenschaftlichen sowie in sportlichen und sportlich-wissenschaftlichen Fächern“): `Herkunft.bhs` und `Herkunft.ahsMusischSportlich` bilden nur den Schultyp ab; ob die Fächer passen, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 FHG, § 78 UG: Anerkennung bis 60, 60 und insgesamt 90 ECTS | `hoechstausmass_summe`, `gesamt_hoechstens_90`, `postsekundaer_zaehlt_nicht`, `pflicht_monoton`

namespace AustrianLawLean.FHG.Anerkennung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Herkunft einer anzuerkennenden Prüfung nach § 78 Abs 1 Z 2 UG, auf den § 12 Abs 3 FHG verweist. -/
inductive Herkunft where
  /-- lit a: anerkannte postsekundäre Bildungseinrichtung. -/
  | postsekundaer
  /-- lit b: berufsbildende höhere Schule. -/
  | bhs
  /-- lit c: allgemeinbildende höhere Schule mit musischer oder sportlicher Ausbildung. -/
  | ahsMusischSportlich
  /-- lit d: österreichisches Konservatorium mit Öffentlichkeitsrecht. -/
  | konservatorium
  deriving DecidableEq, Repr

/-- § 12 Abs 3 Satz 1 FHG: Prüfungen „im Sinne des § 78 Abs. 1 Z 2 lit. b und c UG“ zählen zum Höchstausmaß von 60 ECTS. -/
def zaehltFuerDeckel : Herkunft → Bool
  | .bhs => true
  | .ahsMusischSportlich => true
  | .postsekundaer => false
  | .konservatorium => false

/-- Eine Anerkennung, die die Fachhochschule erwägt (Eingabe, Anzahl ECTS-Anrechnungspunkte). -/
structure Anerkennung where
  /-- Herkunft der Prüfungen, aus der die ECTS stammen. -/
  herkunft : Herkunft
  /-- ECTS-Anrechnungspunkte dieser Prüfungen. -/
  ects : Nat
  deriving DecidableEq, Repr

/-- ECTS der Prüfungen, die zum Höchstausmaß nach Abs 3 Satz 1 erste Hälfte zählen (lit b und c). -/
def schulpruefungenEcts (l : List Anerkennung) : Nat :=
  (l.filter fun a => zaehltFuerDeckel a.herkunft).foldr (fun a s => a.ects + s) 0

/-- § 12 Abs 3 FHG: Ob die Anerkennung innerhalb der Höchstausmaße liegt. `schulpruefungen` sind die ECTS der Prüfungen
    nach lit b und c UG (höchstens 60), `kompetenzen` die der beruflichen oder außerberuflichen Kompetenzen (höchstens 60), beide
    zusammen höchstens 90. -/
def zulaessig (schulpruefungen kompetenzen : Nat) : Bool :=
  decide (schulpruefungen ≤ 60) && decide (kompetenzen ≤ 60) && decide (schulpruefungen + kompetenzen ≤ 90)

/-- Dasselbe für eine Liste von Prüfungen und die Kompetenzen: Prüfungen aus lit a und d bleiben außerhalb der Rechnung. -/
def liegtImRahmen (l : List Anerkennung) (kompetenzen : Nat) : Bool :=
  zulaessig (schulpruefungenEcts l) kompetenzen

/-- Grenzen beidseitig: 60 ECTS aus Schulprüfungen sind zulässig, 61 nicht. -/
theorem grenze_schulpruefungen :
    zulaessig 60 0 = true ∧ zulaessig 61 0 = false := by decide

/-- Grenzen beidseitig: 60 ECTS aus Kompetenzen sind zulässig, 61 nicht. -/
theorem grenze_kompetenzen :
    zulaessig 0 60 = true ∧ zulaessig 0 61 = false := by decide

/-- Grenzen beidseitig: zusammen 90 sind zulässig (30 und 60), 91 nicht (31 und 60). -/
theorem grenze_gesamt :
    zulaessig 30 60 = true ∧ zulaessig 31 60 = false := by decide

/-- 60 und 60 zusammen ergeben 120 und sind unzulässig: Die Summengrenze von 90 greift. -/
theorem beispiel_sechzig_sechzig : zulaessig 60 60 = false := by decide

/-- Ausgewiesen (liest die Konjunktionsglieder von `zulaessig` zurück) (`gesamt_hoechstens_90`): Was zulässig ist, ist insgesamt höchstens 90 ECTS und je Art höchstens 60. -/
theorem gesamt_hoechstens_90 (s k : Nat) (h : zulaessig s k = true) :
    s + k ≤ 90 ∧ s ≤ 60 ∧ k ≤ 60 := by
  simp [zulaessig] at h
  omega

/-- Satz: Liegt jede Art innerhalb ihrer Einzelgrenze von 60 ECTS, entscheidet allein die Summengrenze: zulässig genau dann, wenn
    beide zusammen höchstens 90 ECTS ausmachen. -/
theorem hoechstausmass_summe (s k : Nat) (hs : s ≤ 60) (hk : k ≤ 60) :
    zulaessig s k = true ↔ s + k ≤ 90 := by
  simp [zulaessig]
  omega

/-- Die Summengrenze bindet erst, wenn beide Arten zusammen mehr als 90 ausmachen: Bis 90 entscheiden allein die Einzelgrenzen. -/
theorem summe_bindet_erst_ueber_90 (s k : Nat) (h : s + k ≤ 90) :
    zulaessig s k = true ↔ s ≤ 60 ∧ k ≤ 60 := by
  simp [zulaessig]
  omega

/-- Monotonie: Wer weniger anerkennt, bleibt innerhalb der Grenzen, wenn mehr es war. -/
theorem zulaessig_mono (s k s' k' : Nat) (hs : s ≤ s') (hk : k ≤ k') (h : zulaessig s' k' = true) :
    zulaessig s k = true := by
  simp [zulaessig] at h ⊢
  omega

/-- Beispiel: 40 ECTS aus einer HTL und 50 aus beruflicher Kompetenz (zusammen 90) sind zulässig, mit 51 nicht mehr. -/
example : zulaessig 40 50 = true ∧ zulaessig 40 51 = false := by decide

/-- Beispiel (Anwendung des Verweises): 120 ECTS aus Universitätsprüfungen (lit a UG) zählen für Abs 3 nicht mit;
    mit 60 ECTS aus einer HTL liegt die Anerkennung im Rahmen (Lesung des Wortlauts von Abs 3, siehe Dateikopf). -/
example :
    liegtImRahmen [⟨.postsekundaer, 120⟩, ⟨.bhs, 60⟩] 0 = true ∧
    liegtImRahmen [⟨.postsekundaer, 120⟩, ⟨.bhs, 61⟩] 0 = false ∧
    liegtImRahmen [⟨.konservatorium, 100⟩, ⟨.ahsMusischSportlich, 30⟩] 60 = true ∧
    liegtImRahmen [⟨.konservatorium, 100⟩, ⟨.ahsMusischSportlich, 31⟩] 60 = false := by decide

/-- Ausgewiesen (folgt aus der Definition `zaehltFuerDeckel`): Prüfungen aus lit a ändern die Rechnung nach Abs 3 nicht (lit d: `konservatorium_zaehlt_nicht`). -/
theorem postsekundaer_zaehlt_nicht (n : Nat) (l : List Anerkennung) :
    schulpruefungenEcts (⟨.postsekundaer, n⟩ :: l) = schulpruefungenEcts l := by
  simp [schulpruefungenEcts, zaehltFuerDeckel]

/-- Ausgewiesen (folgt aus der Definition `zaehltFuerDeckel`): Konservatoriumsprüfungen (lit d) ändern die Rechnung nach Abs 3 ebenfalls nicht. -/
theorem konservatorium_zaehlt_nicht (n : Nat) (l : List Anerkennung) :
    schulpruefungenEcts (⟨.konservatorium, n⟩ :: l) = schulpruefungenEcts l := by
  simp [schulpruefungenEcts, zaehltFuerDeckel]

/-- Ausgewiesen (folgt aus der Definition `zaehltFuerDeckel`): Eine Prüfung aus einer HTL (lit b) zählt mit ihren ECTS. -/
theorem bhs_zaehlt (n : Nat) (l : List Anerkennung) :
    schulpruefungenEcts (⟨.bhs, n⟩ :: l) = n + schulpruefungenEcts l := by
  simp [schulpruefungenEcts, zaehltFuerDeckel]

/-- Befund: Ein Masterstudium mit 60 ECTS (§ 3 Abs 2 Z 2 FHG, kleinster Umfang) liegt unter der Gesamtgrenze von 90: Die Grenze
    des Abs 3 allein hindert nicht, dass der gesamte Umfang des Studiums anerkannt wird (60 aus Schulprüfungen sind
    zulässig); ob andere Bestimmungen das hindern, ist nicht modelliert. -/
theorem deckel_master60_nicht_bindend : zulaessig 60 0 = true ∧ 60 < 90 := by decide

/-- § 12 Abs 1 Satz 2 FHG: Ob die Fachhochschule auf Antrag anerkennen muss. `antrag`: der Antrag liegt vor (Tatsache);
    `wesentlicheUnterschiede`: ob „wesentlichen Unterschiede mit dem Anforderungsprofil hinsichtlich Inhalt und Umfang“
    bestehen (Wertung; `.ja` heißt: Es bestehen solche). Ergebnis `.ja`: Pflicht zur Anerkennung; `.nein`: keine; `.offen`: von der Wertung abhängig. -/
def pflicht (antrag : Bool) (wesentlicheUnterschiede : Wertung) : Wertung :=
  if !antrag then .nein else Wertung.nicht wesentlicheUnterschiede

/-- Ohne Antrag keine Pflicht, gleich wie die Wertung ausfällt (auch bei `offen`): Die feststehende Tatsache geht der offenen Wertung vor. -/
theorem pflicht_ohne_antrag (w : Wertung) : pflicht false w = .nein := by
  simp [pflicht]

/-- Mit Antrag und feststehendem wesentlichen Unterschied keine Pflicht. -/
theorem pflicht_unterschied : pflicht true .ja = .nein := by
  decide

/-- Mit Antrag und feststehend fehlendem wesentlichen Unterschied besteht die Pflicht; bei offener Wertung bleibt das Ergebnis offen. -/
theorem pflicht_beispiele :
    pflicht true .nein = .ja ∧ pflicht true .offen = .offen ∧ pflicht false .offen = .nein := by
  decide

open AustrianLawLean.Grundlagen.WertungSchnittstelle in
/-- Satz (Monotonie, Schnittstelle): Entscheidet man die Wertung zu den wesentlichen Unterschieden, verfeinert sich das Ergebnis
    von `pflicht` (aus `Wertung.nicht_mono`). -/
theorem pflicht_monoton (antrag : Bool) :
    Monoton (fun w : Wertung => pflicht antrag w) := by
  intro a a' h
  unfold pflicht
  cases antrag
  · exact Or.inr rfl
  · exact Wertung.nicht_mono h

end AustrianLawLean.FHG.Anerkennung
