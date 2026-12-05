import AustrianLawLean.WEG.Frist

/-!
# Ausschließung eines Wohnungseigentümers (§ 36 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, § 36 WEG 2002 (`NOR40029921`, in Kraft seit
1. Juli 2002), CC BY 4.0.

Zitate:
* **§ 36 Abs 1 WEG 2002:** „Ein Wohnungseigentümer ist auf Klage der Mehrheit der übrigen
  Wohnungseigentümer aus der Gemeinschaft auszuschließen, wenn er 1. seinen Pflichten aus der Gemeinschaft
  nicht nachkommt, insbesondere die ihm obliegenden Zahlungen auch nicht bis zum Schluss der dem
  erstinstanzlichen Urteil vorangehenden Verhandlung leistet, 2. von seinem Wohnungseigentumsobjekt oder
  den allgemeinen Teilen der Liegenschaft einen die Interessen der übrigen Wohnungseigentümer empfindlich
  schädigenden Gebrauch macht oder 3. durch sein rücksichtsloses, anstößiges oder sonst grob
  ungehöriges Verhalten den Mitbewohnern das Zusammenwohnen verleidet oder sich gegenüber einem
  Wohnungseigentümer oder einer im Haus wohnenden Person einer strafbaren Handlung gegen das Eigentum,
  die Sittlichkeit oder die körperliche Sicherheit schuldig macht, sofern es sich nicht um den Umständen
  nach geringfügige Fälle handelt.“
* **§ 36 Abs 2 Satz 2 WEG 2002:** „Zahlt der beklagte Wohnungseigentümer vor Schluss der dem
  erstinstanzlichen Urteil vorangehenden Verhandlung den geschuldeten Betrag, so ist die Klage
  abzuweisen; der beklagte Wohnungseigentümer hat jedoch die Kosten des Verfahrens zu ersetzen, soweit ihn
  ohne Zahlung eine Kostenersatzpflicht getroffen hätte.“
* **§ 36 Abs 3 WEG 2002:** „In den Fällen des Abs. 1 Z 2 und 3 steht dem Verhalten des auszuschließenden
  Wohnungseigentümers das Verhalten seines Ehegatten und der anderen mit ihm zusammenwohnenden
  Familienangehörigen sowie der Personen gleich, die sein Wohnungseigentumsobjekt oder die von ihm sonst
  benützten allgemeinen Teile der Liegenschaft mit seiner Zustimmung oder Duldung benützen, sofern er es
  unterlässt, die ihm mögliche Abhilfe zu schaffen.“
* **§ 36 Abs 4 Satz 2 WEG 2002:** „Nach Ablauf von drei Monaten nach dem Eintritt der Rechtskraft des
  Urteils kann auf Antrag eines Wohnungseigentümers die Versteigerung des Miteigentumsanteils und des damit
  verbundenen Wohnungseigentums nach den Bestimmungen der Exekutionsordnung über die Zwangsversteigerung
  durchgeführt werden.“
* **§ 36 Abs 5 WEG 2002:** „Findet ein durch ein Verhalten nach Abs. 1 Z 2 oder 3 unmittelbar
  beeinträchtigter Wohnungseigentümer, der für dieses Verhalten keinen Anlass gegeben hat, nicht die
  Unterstützung der Mehrheit zur Ausschließung des Wohnungseigentümers, der das Verhalten an den Tag gelegt
  oder zu vertreten (Abs. 3) hat, so kann der beeinträchtigte Wohnungseigentümer den betreffenden
  Wohnungseigentümer auf Unterlassung dieses Verhaltens klagen. Wird das Verhalten trotz eines der Klage
  stattgebenden Urteils und einer darauf gegründeten Zwangsvollstreckung beharrlich fortgesetzt, so steht
  sodann die Klage auf Ausschließung auch dem beeinträchtigten Wohnungseigentümer zu.“
* **§ 36 Abs 6 WEG 2002:** „In den Fällen des Abs. 1 Z 2 und 3 sind Personen, die mit dem auszuschließenden
  Wohnungseigentümer durch ein familiäres oder wirtschaftliches Naheverhältnis verbunden sind, bei der
  Versteigerung des Miteigentumsanteils vom Bieten ausgeschlossen (§ 180 der Exekutionsordnung).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §36"` (Justiz).
* **RS0113758** (ECLI:AT:OGH0002:2000:RS0113758, zu § 22 WEG 1975, jetzt § 36 WEG 2002): „Aktiv
  legitimiert ist in diesem Prozess die Mehrheit der übrigen Miteigentümer, und zwar berechnet nach
  Anteilen, wobei der Anteil des Beklagten nicht berücksichtigt wird.“ Das Modell rechnet die Mehrheit
  danach (`klaegerMehrheit`).
* **RS0082929** (ECLI:AT:OGH0002:1986:RS0082929, zu § 22 WEG 1975, § 36 WEG 2002): Die Bestimmung „enthält
  zwingendes Recht; die in ihr vorgesehene Ausschließung eines Wohnungseigentümers aus der Gemeinschaft
  ist als Gegengewicht gegen den Ausschluss des Anspruches auf Aufhebung der Gemeinschaft des Eigentums,
  der den dauernden Bestand des Wohnungseigentums sichern soll, zu sehen.“
* **RS0042786** (ECLI:AT:OGH0002:1995:RS0042786): Ob ein gemeinschaftsschädliches oder unleidliches
  Verhalten „mit der für einen Ausschließungsgrund notwendigen Beharrlichkeit fortgesetzt wurde, bietet
  einen auf die Umstände des Einzelfalles abzustellenden Beurteilungsspielraum.“ Das Modell macht
  daraus Parameter.

## Befunde

* **Zahlen rettet vor der Ausschließung (`zahlung_rettet`):** Wer nur wegen Zahlungsrückstands geklagt
  ist und vor Schluss der erstinstanzlichen Verhandlung zahlt, wird nicht ausgeschlossen; die Klage wird
  abgewiesen, und er ersetzt die Kosten, soweit ihn ohne Zahlung eine Kostenersatzpflicht getroffen hätte
  (§ 36 Abs 2 Satz 2; die Höhe der Kosten ist nicht modelliert). Bei Verhalten nach Z 2 und 3 rettet Zahlen nicht.
* **Mehrheit der übrigen, ohne den Beklagten (`mehrheit_ohne_beklagten`):** Bei 100 Anteilen und einem
  Beklagten mit 10 Anteilen reichen 46 Anteile der Kläger (mehr als die Hälfte der übrigen 90); 45 genügen
  nicht, obwohl sie fast die Hälfte aller Anteile sind. Ohne Mehrheit der übrigen wird die Klage der
  Mehrheit abgewiesen (`ohne_mehrheit_kein_ausschluss`).
* **Wer sich nicht um die Familie kümmert (`familie_zugerechnet`):** Das Verhalten von Ehegatten,
  Familienangehörigen und Gästen wird zugerechnet, wenn der Eigentümer nicht Abhilfe schafft; schafft er
  sie, nicht. Der Geringfügigkeitsvorbehalt der Z 3 gilt auch für das zugerechnete Verhalten
  (`zugerechnet_geringfuegig`).
* **Der einzelne Betroffene kann erst spät selbst ausschließen (`beeintraechtigter_weg`):** Findet der
  unmittelbar Beeinträchtigte keine Mehrheit, kann er zuerst nur auf Unterlassung klagen; die Ausschließung
  steht ihm erst zu, wenn das Verhalten trotz Urteil und Zwangsvollstreckung beharrlich fortgesetzt wird.
  Der Weg besteht nur bei Verhalten nach Z 2 und 3; beim Zahlungsrückstand (Z 1) gibt es ihn nicht
  (`none`).
* **Versteigerung erst nach drei Monaten (`versteigerung_nach_drei_monaten`):** Nach dem Eintritt der
  Rechtskraft muss die Frist von drei Monaten abgelaufen sein.

## Annahmen und Nicht modelliert

* **Annahme:** Der Nachsatz „sofern es sich nicht um den Umständen nach geringfügige Fälle handelt“ gilt für
  beide Alternativen der Z 3 (Wortlaut und Kommasetzung lassen offen, ob nur die strafbare Handlung
  gemeint ist). Der Parameter `geringfuegig` ist ein Rechtsbegriff, den das Gericht bewertet.
* Die Rechtsbegriffe der Gründe (Pflichtverletzung, „empfindlich schädigend“, „grob ungehörig“,
  „Beharrlichkeit“) sind Parameter; die Entscheidung des Gerichts ist nach dem Wortlaut „auszuschließen“
  („ist … auszuschließen“) zwingend, wenn die Voraussetzungen erfüllt sind.
* Das Verfahren (Abs 2 Satz 1: abgesonderte Verhandlung über strittige Zahlungen; Abs 4 Satz 1:
  Anmerkung der Klage im Grundbuch), das Zusammenwirken mit dem Ausschluss von Mietern, die Klage der
  Eigentümergemeinschaft statt der Mehrheit (siehe RS0113758: Klagslegitimation bei der Mehrheit) und
  die Rechtsfolgen des Eigentumsübergangs.
* Nicht modelliert ist, ob bei Eigentümerpartnerschaften beide Partner gemeinsam ausgeschlossen werden
  (§ 13) und wie sie in der Mehrheit zählen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Ausschluss

open Frist

/-- Die Gründe des Abs 1. -/
inductive Grund where
  /-- Z 1: Pflichten aus der Gemeinschaft, insbesondere Zahlungen. -/
  | zahlung
  /-- Z 2: empfindlich schädigender Gebrauch. -/
  | schaedigenderGebrauch
  /-- Z 3: rücksichtsloses Verhalten oder strafbare Handlung gegen Mitbewohner. -/
  | ungehoerigesVerhalten
  deriving DecidableEq, Repr

/-- Die Sachlage einer Ausschlussklage. Alle Wertungen sind Parameter. -/
structure Sachlage where
  /-- Anteile aller Wohnungseigentümer zusammen. -/
  gesamt : Nat
  /-- Anteil des Beklagten. -/
  beklagter : Nat
  /-- Anteile der Kläger. -/
  klaeger : Nat
  /-- Z 1: Der Beklagte kommt seinen Pflichten nicht nach (Zahlungsrückstand). -/
  zahlungsrueckstand : Bool := false
  /-- Z 1 und Abs 2: Der Beklagte hat vor Schluss der erstinstanzlichen Verhandlung gezahlt. -/
  vorSchlussGezahlt : Bool := false
  /-- Z 2: eigener schädigender Gebrauch. -/
  schaedigenderGebrauch : Bool := false
  /-- Z 3: eigenes grob ungehöriges Verhalten oder eigene strafbare Handlung. -/
  ungehoerigesVerhalten : Bool := false
  /-- Z 3 Nachsatz: Es handelt sich um geringfügige Fälle. -/
  geringfuegig : Bool := false
  /-- Abs 3 mit Z 2: Der Wohnungseigentümer unterlässt Abhilfe gegenüber einem empfindlich schädigenden
      Gebrauch durch Ehegatten, Familienangehörige oder Personen, die mit seiner Zustimmung oder Duldung
      das Objekt benützen. -/
  zurechenbarerSchaedigenderGebrauchOhneAbhilfe : Bool := false
  /-- Abs 3 mit Z 3: Der Wohnungseigentümer unterlässt Abhilfe gegenüber grob ungehörigem Verhalten oder
      einer strafbaren Handlung dieser Personen. Auch hier gilt der Nachsatz der Z 3 (`geringfuegig`). -/
  zurechenbaresUngehoerigesVerhaltenOhneAbhilfe : Bool := false
  deriving DecidableEq, Repr

/-- Abs 1 Eingang: Die Mehrheit der übrigen Wohnungseigentümer, berechnet nach Anteilen ohne den Anteil des
    Beklagten (RS0113758): mehr als die Hälfte der Anteile aller übrigen. -/
def klaegerMehrheit (gesamt beklagter klaeger : Nat) : Bool := (gesamt - beklagter) < 2 * klaeger

/-- Z 2: eigener oder nach Abs 3 zugerechneter schädigender Gebrauch (ohne Geringfügigkeitsvorbehalt,
    der nur in Z 3 steht). -/
def grundZ2 (s : Sachlage) : Bool :=
  s.schaedigenderGebrauch || s.zurechenbarerSchaedigenderGebrauchOhneAbhilfe

/-- Z 3: eigenes oder nach Abs 3 zugerechnetes ungehöriges Verhalten, nicht geringfügig. -/
def grundZ3 (s : Sachlage) : Bool :=
  (s.ungehoerigesVerhalten || s.zurechenbaresUngehoerigesVerhaltenOhneAbhilfe) && !s.geringfuegig

/-- Wie die Klage ausgeht. -/
inductive Ausgang where
  /-- Der Wohnungseigentümer ist auszuschließen. -/
  | ausschluss
  /-- Die Klage wird abgewiesen, weil die Mehrheit der übrigen fehlt. -/
  | abgewiesenOhneMehrheit
  /-- Die Klage wird abgewiesen, weil der Beklagte vor Schluss der Verhandlung gezahlt hat; er ersetzt
      die Kosten, soweit ihn ohne Zahlung eine Kostenersatzpflicht getroffen hätte (Abs 2 Satz 2). -/
  | abgewiesenWeilGezahlt
  /-- Die Klage wird abgewiesen, weil kein Ausschließungsgrund vorliegt. -/
  | abgewiesenKeinGrund
  deriving DecidableEq, Repr

/-- § 36 Abs 1 bis 3: Der Ausgang der Klage der Mehrheit. Die Reihenfolge der Prüfung: Mehrheit der
    übrigen, dann die Gründe Z 2 und Z 3 (Zahlung heilt sie nicht), dann Z 1 (Zahlung vor Schluss der
    Verhandlung führt zur Abweisung der Klage). -/
def ausgang (s : Sachlage) : Ausgang :=
  if !klaegerMehrheit s.gesamt s.beklagter s.klaeger then .abgewiesenOhneMehrheit
  else if grundZ2 s || grundZ3 s then .ausschluss
  else if s.zahlungsrueckstand && s.vorSchlussGezahlt then .abgewiesenWeilGezahlt
  else if s.zahlungsrueckstand then .ausschluss
  else .abgewiesenKeinGrund

/-- Eine Klage der Mehrheit gegen einen Beklagten mit 10 von 100 Anteilen; die Kläger haben 60 Anteile. -/
def klageBasis : Sachlage := { gesamt := 100, beklagter := 10, klaeger := 60 }

/-- Bei Zahlungsrückstand ist ausgeschlossen, wer nicht bis zum Schluss der Verhandlung zahlt; wer zahlt,
    wird nicht ausgeschlossen. -/
theorem zahlung_rettet :
    ausgang { klageBasis with zahlungsrueckstand := true } = .ausschluss ∧
    ausgang { klageBasis with zahlungsrueckstand := true, vorSchlussGezahlt := true }
      = .abgewiesenWeilGezahlt ∧
    ausgang { klageBasis with schaedigenderGebrauch := true, zahlungsrueckstand := true, vorSchlussGezahlt := true }
      = .ausschluss := by decide

/-- Alle vier Ausgänge sind erreichbar; mit zu wenig Anteilen oder ohne Grund wird abgewiesen, ein
    geringfügiges Verhalten genügt nicht. -/
theorem ausgaenge_erreichbar :
    ausgang { klageBasis with ungehoerigesVerhalten := true } = .ausschluss ∧
    ausgang { klageBasis with ungehoerigesVerhalten := true, geringfuegig := true } = .abgewiesenKeinGrund ∧
    ausgang { klageBasis with klaeger := 40, zahlungsrueckstand := true } = .abgewiesenOhneMehrheit ∧
    ausgang klageBasis = .abgewiesenKeinGrund := by decide

/-- Beklagter mit 10 von 100 Anteilen: 46 Anteile der Kläger sind die Mehrheit der übrigen 90, 45 nicht. -/
theorem mehrheit_ohne_beklagten :
    klaegerMehrheit 100 10 46 = true ∧ klaegerMehrheit 100 10 45 = false ∧
    klaegerMehrheit 100 0 50 = false ∧ klaegerMehrheit 100 0 51 = true := by decide

/-- Ohne die Mehrheit der übrigen kommt es nie zum Ausschluss, gleich wie schwer der Grund wiegt. -/
theorem ohne_mehrheit_kein_ausschluss (s : Sachlage) (h : klaegerMehrheit s.gesamt s.beklagter s.klaeger = false) :
    ausgang s ≠ .ausschluss := by
  simp [ausgang, h]

/-- Dem Beklagten wird das Verhalten von Familienangehörigen nur zugerechnet, wenn er keine Abhilfe
    schafft: ohne Abhilfe wird ausgeschlossen, bei Abhilfe (der Parameter ist dann `false`) nicht. -/
theorem familie_zugerechnet :
    ausgang { klageBasis with zurechenbaresUngehoerigesVerhaltenOhneAbhilfe := true } = .ausschluss ∧
    ausgang { klageBasis with zurechenbarerSchaedigenderGebrauchOhneAbhilfe := true } = .ausschluss ∧
    ausgang { klageBasis with zurechenbaresUngehoerigesVerhaltenOhneAbhilfe := false } =
      .abgewiesenKeinGrund := by
  decide

/-- Der Geringfügigkeitsvorbehalt der Z 3 gilt auch für zugerechnetes Verhalten (Abs 3); der
    zugerechnete schädigende Gebrauch der Z 2 kennt ihn nicht. -/
theorem zugerechnet_geringfuegig :
    ausgang { klageBasis with zurechenbaresUngehoerigesVerhaltenOhneAbhilfe := true, geringfuegig := true }
      = .abgewiesenKeinGrund ∧
    ausgang { klageBasis with zurechenbarerSchaedigenderGebrauchOhneAbhilfe := true, geringfuegig := true }
      = .ausschluss := by decide

/-- Ohne Zahlungsrückstand und ohne schädigenden Gebrauch oder ungehöriges Verhalten (auch ohne
    zurechenbares Verhalten anderer) wird nie ausgeschlossen. -/
theorem ohne_grund_kein_ausschluss (s : Sachlage) (h1 : s.zahlungsrueckstand = false)
    (h2 : s.schaedigenderGebrauch = false) (h3 : s.ungehoerigesVerhalten = false)
    (h4 : s.zurechenbarerSchaedigenderGebrauchOhneAbhilfe = false)
    (h5 : s.zurechenbaresUngehoerigesVerhaltenOhneAbhilfe = false) : ausgang s ≠ .ausschluss := by
  simp only [ausgang, grundZ2, grundZ3, h1, h2, h3, h4, h5]
  split <;> simp

/-- Welcher Weg einem unmittelbar beeinträchtigten Wohnungseigentümer offensteht (Abs 5), der für das
    Verhalten keinen Anlass gegeben hat. -/
inductive Weg where
  /-- Die Mehrheit unterstützt: Klage der Mehrheit auf Ausschließung (Abs 1). -/
  | ausschlussklageDerMehrheit
  /-- Keine Mehrheit: Er kann auf Unterlassung klagen. -/
  | unterlassungsklage
  /-- Das Verhalten wurde trotz Urteil und Zwangsvollstreckung beharrlich fortgesetzt: Er kann selbst auf
      Ausschließung klagen. -/
  | eigeneAusschlussklage
  deriving DecidableEq, Repr

/-- § 36 Abs 5: gilt nur für ein Verhalten nach Abs 1 Z 2 oder 3. Beim Zahlungsrückstand (Z 1) gibt es
    diesen Weg nicht (`none`). -/
def beeintraechtigterWeg (grund : Grund)
    (mehrheitUnterstuetzt unterlassungsurteilUndVollstreckung beharrlichFortgesetzt : Bool) : Option Weg :=
  if grund = .zahlung then none
  else if mehrheitUnterstuetzt then some .ausschlussklageDerMehrheit
  else if unterlassungsurteilUndVollstreckung && beharrlichFortgesetzt then some .eigeneAusschlussklage
  else some .unterlassungsklage

/-- Ohne Mehrheit zuerst nur Unterlassung; Ausschließung erst nach Urteil, Zwangsvollstreckung und
    beharrlicher Fortsetzung. -/
theorem beeintraechtigter_weg :
    beeintraechtigterWeg .ungehoerigesVerhalten true false false = some .ausschlussklageDerMehrheit ∧
    beeintraechtigterWeg .ungehoerigesVerhalten false false false = some .unterlassungsklage ∧
    beeintraechtigterWeg .schaedigenderGebrauch false true false = some .unterlassungsklage ∧
    beeintraechtigterWeg .schaedigenderGebrauch false true true = some .eigeneAusschlussklage ∧
    beeintraechtigterWeg .zahlung false true true = none := by decide

/-- § 36 Abs 4 Satz 2: Die Versteigerung ist erst nach Ablauf von drei Monaten nach Eintritt der
    Rechtskraft möglich: `heute` liegt nach dem Fristende. -/
def versteigerungMoeglich (rechtskraft heute : Tag) : Bool :=
  !(heute.hoechstens (rechtskraft.plusMonateRoh 3))

/-- Rechtskraft am 10. Jänner 2027: Am 10. April ist die Frist noch nicht abgelaufen, am 11. April ja. -/
theorem versteigerung_nach_drei_monaten :
    versteigerungMoeglich ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = false ∧
    versteigerungMoeglich ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ = true := by decide

/-- § 36 Abs 6: Wer dem auszuschließenden Wohnungseigentümer familiär oder wirtschaftlich nahesteht,
    darf in den Fällen der Z 2 und 3 bei der Versteigerung nicht bieten. -/
def darfBieten (naheverhaeltnis : Bool) (grund : Grund) : Bool :=
  !(naheverhaeltnis && (grund = .schaedigenderGebrauch || grund = .ungehoerigesVerhalten))

/-- Der Schwager darf bei einem Ausschluss wegen Z 2 oder 3 nicht bieten, bei Z 1 schon. -/
theorem bieten_beispiele :
    darfBieten true .schaedigenderGebrauch = false ∧ darfBieten true .ungehoerigesVerhalten = false ∧
    darfBieten true .zahlung = true ∧ darfBieten false .ungehoerigesVerhalten = true := by decide

end AustrianLawLean.WEG.Ausschluss
