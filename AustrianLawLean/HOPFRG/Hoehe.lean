import AustrianLawLean.BPGG.Anpassung

/-!
# Heimopferrentengesetz: Höhe der Rente, jährliche Anpassung, Anrechnung des VOG-Ersatzes (§ 2, § 19a)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Heimopferrentengesetz (HOG), BGBl. I Nr. 69/2017,
Gesetzesnummer 20009898. § 2 (`NOR40260610`, ab 28. 3. 2024), § 19a (`NOR40198276`, ab 14. 11. 2017).

Zitate:
* **§ 2 Abs 1 HOG:** „Die monatliche Rentenleistung beträgt 300 €. Auf die Rentenleistung ist ein nach dem
  Verbrechensopfergesetz (VOG), BGBl. Nr. 288/1972, wegen einer Schädigung in einem Heim, in Pflegefamilien oder in einer
  Krankenanstalt oder vergleichbaren Einrichtung erbrachter Ersatz des Verdienstentganges samt einer einkommensabhängigen
  Zusatzleistung anzurechnen und die Rentenleistung bei Änderung der Höhe des Ersatzes des Verdienstentganges und der
  einkommensabhängigen Zusatzleistung neuzubemessen. Übergenüsse und Nachträge sind von der gebührenden Rentenleistung
  abzuziehen oder mit ihr auszuzahlen. Die Rentenleistung gilt nicht als Einkommen im Sinne der Sozialversicherungs- und
  Sozialentschädigungsgesetze sowie der sonstigen bundesgesetzlichen Regelungen und ist unpfändbar. Von der
  Rentenleistung sind keine Beiträge zur Krankenversicherung zu entrichten.“
* **§ 2 Abs 2 HOG:** „Der Leistungsbetrag ist mit Wirkung ab 1. Jänner 2018 und in der Folge mit Wirkung vom 1. Jänner
  eines jeden Jahres mit dem für den Bereich des Allgemeinen Sozialversicherungsgesetzes festgesetzten Anpassungsfaktor zu
  vervielfachen. Der vervielfachte Betrag ist auf einen Betrag von vollen 10 Cent zu runden; hiebei ist ein Betrag von
  unter 5 Cent zu vernachlässigen und ein Betrag von 5 Cent an auf 10 Cent zu ergänzen. Der gerundete Betrag ist die Basis
  der Anpassung für das jeweilige Folgejahr.“
* **§ 19a HOG:** „Abweichend von den Bestimmungen dieses Bundesgesetzes ist die Anpassung der Rentenleistung für das Jahr
  2018 mit dem Faktor 1,022 vorzunehmen.“
* **Anpassungsfaktoren** (Verordnungen „Festsetzung des Anpassungsfaktors für das Jahr …“, jeweils Art. 1: „Unter
  Bedachtnahme auf den Richtwert nach § 108f Abs. 2 und 3 ASVG wird der Anpassungsfaktor für das Jahr … mit … festgesetzt.“):
  2018 mit 1,016 (BGBl. II Nr. 327/2017, `NOR40199104`; für das HOG durch § 19a ersetzt), 2019 mit 1,020 (BGBl. II Nr. 282/2018,
  `NOR40209362`), 2020 mit 1,018 (BGBl. II Nr. 308/2019, `NOR40218744`), 2021 mit 1,015 (BGBl. II Nr. 481/2020, `NOR40227364`),
  2022 mit 1,018 (BGBl. II Nr. 485/2021, `NOR40239062`), 2023 mit 1,058 (BGBl. II Nr. 371/2022, `NOR40247433`), 2024 mit 1,097
  (BGBl. II Nr. 309/2023, `NOR40256378`), 2025 mit 1,046 (BGBl. II Nr. 291/2024, `NOR40265962`), 2026 mit 1,027
  (BGBl. II Nr. 226/2025, `NOR40272341`), 2027 mit 1,034 (BGBl. II Nr. 308/2026, `NOR40281407`). Alle zehn stehen am 13. Dezember
  2026 im RIS als geltende Fassung.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "HOG §2" --gericht Justiz` und `"HOG §19a"`: keine Treffer; zu den Normen des Gesetzes insgesamt siehe
`HOPFRG/Anspruch.lean`. Zur Anpassung, Rundung oder Anrechnung ist keine Rechtsprechung gefunden.

## Befunde

* **Die Beträge sind Rechnung, keine Kundmachung (`betrag_nach_regel`):** Die Beträge der Jahre 2017 bis 2027 (300,00; 306,60; 312,70; 318,30;
  323,10; 328,90; 348,00; 381,80; 399,40; 410,20; 424,10 Euro) folgen aus den 300 Euro, den Faktoren und der Rundung auf 10 Cent,
  jedes Jahr vom gerundeten Vorjahresbetrag aus. Eine Kundmachung der Jahresbeträge ist im RIS nicht gefunden; die Beträge
  sind daher nur Anwendung des Wortlauts (Anwendung, keine Feststellung).
* **§ 19a ersetzt den Faktor 2018 (`faktor_2018_abweichend`, `betrag_2018_bei_asvg_faktor`):** Mit dem ASVG-Faktor 1,016 ergäben sich
  304,80 Euro, mit dem Faktor 1,022 des § 19a sind es 306,60 Euro.
* **Die Rente sinkt durch die Anpassung nie, wenn kein Faktor unter 1 liegt (`kette_nie_unter_start`, `kette_waechst`):** Für jede Folge von Faktoren
  ab 1,000 liegt der Betrag nie unter 300 Euro, und ein weiterer Faktor ab 1,000 senkt ihn nie (Allaussage über alle
  Folgen, nicht nur die zehn Jahre des Modells). Die zehn Faktoren des Modells betragen alle mindestens 1,000 (`faktoren_ueber_eins`).
* **Die Rundung Jahr für Jahr ist nicht belanglos (`einmal_runden_2026`, `einmal_runden_anders_2026`):** Wer die Faktoren 2018 bis 2026
  zuerst multipliziert und nur einmal rundet, kommt auf 410,10 Euro, die Rechnung des Satzes 3 ergibt 410,20 Euro (nachgerechnet, nicht als Satz bewiesen: ebenso
  2020 und 2022 um 10 Cent).
* **Anrechnung des VOG-Ersatzes (Lesart, `rente_plus_vog`):** Das Modell zieht den monatlichen Ersatz des Verdienstentganges samt
  einkommensabhängiger Zusatzleistung vom Betrag ab und lässt ihn nicht unter null sinken. Dann liegt die Summe aus Rente und
  VOG-Leistung nie unter dem Betrag der Rente und ist, wenn der VOG-Ersatz den Betrag nicht übersteigt, gleich dem Betrag.
  Der Wortlaut sagt nur „anzurechnen“; ob ein Überhang des VOG-Ersatzes irgendwo weiterwirkt, sagt er nicht.

## Nicht modelliert

* **Teilmonate und der Beginn im Juli 2017:** Der Betrag von 300 Euro gilt ab Inkrafttreten am 1. Juli 2017 (§ 20 Abs 2); das
  Modell kennt Jahresbeträge, keine Tagesanteile.
* **Übergenüsse und Nachträge** (§ 2 Abs 1 Satz 3), **Neubemessung** bei Änderung des VOG-Ersatzes ist nur als Rechnung
  `rente` abgebildet (keine Fristen); **Unpfändbarkeit, Einkommensbegriff, Beitragsfreiheit** und die Verfassungsbestimmung des Abs 3
  sind als Aussagen nicht modelliert; **Steuerfreiheit** (§ 13) ebenfalls.
* Jahre ab 2028: kein Anpassungsfaktor im RIS (`betrag_jahr_ohne_faktor`), das Modell liefert `none`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HOPFRG.Hoehe

open AustrianLawLean.BPGG.Anpassung (anpassen)

/-- § 2 Abs 1 Satz 1 HOG: 300 Euro monatlich, in Cent. -/
def grundbetragCent : Nat := 30000

/-- Die Anpassungsfaktoren in Tausendsteln nach § 19a HOG (2018) und den Verordnungen „Festsetzung des Anpassungsfaktors für
    das Jahr …“, Art. 1 (2019 bis 2027, Fundstellen im Kopf); `none`: kein Faktor im RIS. -/
def faktor (jahr : Nat) : Option Nat :=
  [(2018, 1022), (2019, 1020), (2020, 1018), (2021, 1015), (2022, 1018), (2023, 1058), (2024, 1097), (2025, 1046),
    (2026, 1027), (2027, 1034)].lookup jahr

/-- Der Anpassungsfaktor des ASVG für 2018 (Verordnung BGBl. II Nr. 327/2017, `NOR40199104`): 1,016, den § 19a HOG für 2018
    durch 1,022 ersetzt. -/
def asvgFaktor2018 : Nat := 1016

/-- § 2 Abs 2 HOG: Betrag in Cent im Jahr `2017 + n`. Für `n = 0` die 300 Euro (ab 1. Juli 2017), danach jedes Jahr
    der gerundete Vorjahresbetrag mal dem Faktor des Jahres, gerundet auf volle 10 Cent (Satz 2 und 3). `none`, wenn ein
    Faktor fehlt. -/
def betrag : Nat → Option Nat
  | 0 => some grundbetragCent
  | n + 1 =>
    match betrag n, faktor (2018 + n) with
    | some b, some f => some (anpassen f b)
    | _, _ => none

/-- Der Betrag im Kalenderjahr `jahr` (ab 2017). -/
def betragJahr (jahr : Nat) : Option Nat :=
  if 2017 ≤ jahr then betrag (jahr - 2017) else none

/-- Anrechnung nach § 2 Abs 1 Satz 2 HOG (Lesart): Von der monatlichen Rente `b` wird der monatliche Ersatz des
    Verdienstentganges samt einkommensabhängiger Zusatzleistung `vog` nach dem VOG abgezogen, nicht unter null. -/
def rente (b vog : Nat) : Nat := b - vog

/-! ## Beträge -/

/-- Die Beträge 2017 bis 2027 in Cent. -/
theorem betrag_nach_regel :
    (List.range 11).map (fun n => betrag n) =
      [some 30000, some 30660, some 31270, some 31830, some 32310, some 32890, some 34800, some 38180, some 39940,
        some 41020, some 42410] := by decide

/-- Ohne Faktor im RIS kein Betrag: für 2028 und für Jahre vor 2017. -/
theorem betrag_jahr_ohne_faktor : betragJahr 2028 = none ∧ betragJahr 2016 = none := by decide

/-- Das Beispiel 2026: 410,20 Euro im Monat. -/
example : betragJahr 2026 = some 41020 := by decide

/-- Im Jahr 2017 gilt der Grundbetrag (der Betrag vor der ersten Anpassung). -/
theorem betrag_2017 : betragJahr 2017 = some 30000 := by decide

/-- **Satz (§ 19a):** Für 2018 gilt der Faktor 1,022 statt des ASVG-Faktors 1,016; der Betrag 2018 ist 306,60 Euro (304,80 Euro beim ASVG-Faktor: `betrag_2018_bei_asvg_faktor`). -/
theorem faktor_2018_abweichend :
    faktor 2018 = some 1022 ∧ faktor 2018 ≠ some asvgFaktor2018 ∧ betragJahr 2018 = some 30660 := by decide

/-- Mit dem ASVG-Faktor wären es für 2018 nur 304,80 Euro; § 19a hebt die Rente also um 1,80 Euro im Monat. -/
theorem betrag_2018_bei_asvg_faktor :
    anpassen asvgFaktor2018 grundbetragCent = 30480 ∧ anpassen 1022 grundbetragCent = 30660 := by decide

/-- Die Faktoren von 2020 bis 2027 sind dieselben wie in der Pflegegeldanpassung (`BPGG.Anpassung.faktor`, § 108f ASVG);
    sie kommen aus denselben Verordnungen. -/
theorem faktor_wie_pflegegeld :
    (List.range 8).all (fun n => faktor (2020 + n) == AustrianLawLean.BPGG.Anpassung.faktor (2020 + n)) = true := by decide

/-- Alle zehn Faktoren des Modells betragen mindestens 1,000. -/
theorem faktoren_ueber_eins : ∀ j ∈ List.range 10, ∃ f, faktor (2018 + j) = some f ∧ 1000 ≤ f := by decide

/-! ## Allaussagen über beliebige Faktorfolgen -/

/-- Der Betrag nach einer beliebigen Folge von Faktoren: jeweils vom gerundeten Vorbetrag aus (§ 2 Abs 2 Satz 3). -/
def kette (fs : List Nat) : Nat := fs.foldl (fun b f => anpassen f b) grundbetragCent

/-- Die Rechnung des Modells ist die Kette der zehn Faktoren (Nicht-Leerheit der Allaussagen). -/
theorem kette_wie_betrag :
    some (kette [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027, 1034]) = betrag 10 := by decide

/-- Jede Anpassung liefert volle 10 Cent. -/
theorem anpassen_zehnfach (f b : Nat) : 10 ∣ anpassen f b := by
  unfold anpassen AustrianLawLean.BPGG.Anpassung.runden10
  exact Nat.dvd_mul_left 10 _

/-- Eine Hilfsaussage über die Faltung: Beginnt die Folge bei einem Vielfachen von 10 Cent, liegt das Ergebnis nicht darunter,
    solange kein Faktor unter 1,000 liegt. -/
theorem foldl_nicht_unter (fs : List Nat) (hfs : ∀ f ∈ fs, 1000 ≤ f) :
    ∀ b : Nat, 10 ∣ b → b ≤ fs.foldl (fun b f => anpassen f b) b := by
  induction fs with
  | nil => intro b _; exact Nat.le_refl _
  | cons f fs ih =>
    intro b hb
    obtain ⟨k, rfl⟩ := hb
    have h1 : 1000 ≤ f := hfs f (List.mem_cons_self ..)
    have h2 := AustrianLawLean.BPGG.Anpassung.anpassen_sinkt_nicht k h1
    exact Nat.le_trans h2
      (ih (fun g hg => hfs g (List.mem_cons_of_mem _ hg)) _ (anpassen_zehnfach f (10 * k)))

/-- **Satz (Allaussage):** Für jede Folge von Faktoren, die alle mindestens 1,000 betragen, liegt der Betrag nicht unter den
    300 Euro (§ 2 Abs 1 Satz 1). -/
theorem kette_nie_unter_start (fs : List Nat) (hfs : ∀ f ∈ fs, 1000 ≤ f) : grundbetragCent ≤ kette fs :=
  foldl_nicht_unter fs hfs grundbetragCent (by decide)

/-- **Satz (Allaussage, die Rente sinkt von Jahr zu Jahr nicht):** Hängt man an eine beliebige Folge von Faktoren einen weiteren
    Faktor von mindestens 1,000 an, sinkt der Betrag nicht (die Faktoren davor dürfen beliebig sein). -/
theorem kette_waechst (fs : List Nat) (f : Nat) (hf : 1000 ≤ f) :
    kette fs ≤ kette (fs ++ [f]) := by
  unfold kette
  rw [List.foldl_append]
  simp only [List.foldl]
  have hk : 10 ∣ fs.foldl (fun b f => anpassen f b) grundbetragCent := by
    clear hf
    have : ∀ (gs : List Nat) (b : Nat), 10 ∣ b → 10 ∣ gs.foldl (fun b f => anpassen f b) b := by
      intro gs
      induction gs with
      | nil => intro b hb; exact hb
      | cons g gs ih => intro b _; exact ih _ (anpassen_zehnfach g b)
    exact this fs _ (by decide)
  obtain ⟨k, hk'⟩ := hk
  rw [hk']
  exact AustrianLawLean.BPGG.Anpassung.anpassen_sinkt_nicht k hf

/-- **Beispiel (Anwendung von `kette_waechst` und `kette_nie_unter_start`):** Von 2026 auf 2027 (Faktor 1,034) steigt der Betrag
    von 410,20 auf 424,10 Euro; der Betrag liegt über den 300 Euro (letzteres wird hier nicht mitbewiesen, siehe `kette_nie_unter_start`). -/
example :
    kette [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] ≤ kette ([1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] ++ [1034]) ∧
    kette [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] = 41020 ∧
    kette ([1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] ++ [1034]) = 42410 :=
  ⟨kette_waechst _ _ (by decide), by decide, by decide⟩

/-! ## Einmal runden statt jährlich -/

/-- Rechnung mit nur einer Rundung am Ende (nicht die Rechnung des Gesetzes): Grundbetrag mal dem Produkt der Faktoren. -/
def einmalGerundet (fs : List Nat) : Nat :=
  let p := fs.foldl (· * ·) 1
  let zaehler := grundbetragCent * p
  let nenner := 1000 ^ fs.length
  -- Rundung auf volle 10 Cent, ab 5 Cent aufwärts
  (zaehler * 1 + 5 * nenner) / (10 * nenner) * 10

/-- **Satz:** Einmal runden gibt 2026 410,10 Euro, die Jahr-für-Jahr-Rechnung des Satzes 3 des § 2 Abs 2 410,20 Euro. Dass auch 2020
    (318,40 statt 318,30 Euro) und 2022 (329,00 statt 328,90 Euro) abweichen, ist hier nicht mitbewiesen (Nachrechnung, nicht Satz). -/
theorem einmal_runden_2026 :
    einmalGerundet [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] = 41010 ∧ betragJahr 2026 = some 41020 := by decide

/-- Die beiden Rechnungen sind verschieden. -/
theorem einmal_runden_anders_2026 :
    some (einmalGerundet [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027]) ≠ betragJahr 2026 := by decide

/-! ## Anrechnung des VOG-Ersatzes -/

/-- **Satz (Lesart):** Rente und VOG-Leistung zusammen liegen nie unter dem Betrag; ist der VOG-Ersatz nicht größer als der
    Betrag, sind sie genau gleich dem Betrag, sonst ist die Rente null. -/
theorem rente_plus_vog (b v : Nat) :
    b ≤ rente b v + v ∧ (v ≤ b → rente b v + v = b) ∧ (b ≤ v → rente b v = 0) := by
  unfold rente
  omega

/-- Die Rente ist nie größer als der Betrag. -/
theorem rente_hoechstens_betrag (b v : Nat) : rente b v ≤ b := by
  unfold rente
  omega

/-- **Satz (Grenze beidseitig, Lesart):** Übersteigt der VOG-Ersatz den Betrag um einen Cent nicht (genau gleich), bleibt nichts;
    liegt er einen Cent darunter, bleibt ein Cent. -/
theorem rente_grenze (b : Nat) (hb : 1 ≤ b) : rente b b = 0 ∧ rente b (b - 1) = 1 := by
  unfold rente
  omega

/-- Beispiel: Im Jahr 2026 (410,20 Euro) und bei einem VOG-Ersatz von 150 Euro bleiben 260,20 Euro; bei 410,20 oder mehr null. -/
theorem rente_beispiel :
    rente 41020 15000 = 26020 ∧ rente 41020 41020 = 0 ∧ rente 41020 41019 = 1 ∧ rente 41020 50000 = 0 := by decide

end AustrianLawLean.HOPFRG.Hoehe
