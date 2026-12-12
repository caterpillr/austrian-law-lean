import AustrianLawLean.FMedG.Zulaessigkeit

/-!
# IVF-Fonds: Anspruch auf Kostentragung (§§ 1, 1a, 2, 4, 5b IVF-Fonds-Gesetz)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (IVF-Fonds-Gesetz, BGBl. I Nr. 180/1999, zuletzt geändert durch
BGBl. I Nr. 129/2021; Gesetzesnummer 10005158). § 1 (`NOR12057329`), § 1a (`NOR40168411`), § 2 (`NOR40168412`), § 4
(`NOR40235176`), § 5b (`NOR40115351`). Zum Vergleich § 4 in den Fassungen vom 18. 11. 2003 (`NOR12057332`) und vom
1. 6. 2004 (`NOR40051549`, beide historisch).
Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 1:** „Der Bund trägt nach Maßgabe der folgenden Bestimmungen Kosten der In-vitro-Fertilisation (§ 1 Abs. 2 Z 2 bis 4
  des Fortpflanzungsmedizingesetzes, BGBl. Nr. 275/1992).“
* **§ 1a Abs 1 bis 3:** „(1) Als Paar im Sinne dieses Bundesgesetzes sind zwei in Ehe, in eingetragener Partnerschaft oder in
  eheähnlicher Lebensgemeinschaft lebende Personen zu verstehen. (2) Eine im Sinne dieses Bundesgesetzes erfolgreich
  herbeigeführte Schwangerschaft besteht, wenn eine bildlich dokumentierte, der jeweiligen Schwangerschaftsdauer entsprechende,
  intakte Schwangerschaft frühestens ab der 5. Woche nach Embryotransfer nachgewiesen wird. (3) Der Beginn eines durch den
  Fonds mitfinanzierten Versuches ist die erstmalige Verordnung oder Verabreichung von Arzneimitteln an die Frau im
  Zusammenhang mit der In-vitro-Fertilisation durch einen Vertragspartner des Fonds unter Beachtung des mit dem Fonds
  geschlossenen Vertrages.“
* **§ 2 Abs 2:** „Der Fonds hat bei Vorliegen der Voraussetzungen nach § 4 70% der Kosten der In-vitro-Fertilisation zu
  tragen, wenn diese in Vertragskrankenanstalten nach § 5 durchgeführt wird.“
* **§ 4 Abs 1:** „Ein Anspruch auf Kostentragung nach § 2 Abs. 2 besteht 1. bei Sterilität der Frau a) tubaren, b) durch
  Endometriose bedingten oder c) durch polyzystisches Ovar bedingten Ursprungs oder 2. bei Sterilität des Mannes.“
* **§ 4 Abs 2:** „Der Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht für höchstens vier Versuche pro Paar. Sofern
  einer dieser Versuche erfolgreich beendet und eine Schwangerschaft im Sinne des § 1a Abs. 2 herbeigeführt wurde, besteht ab
  diesem Versuch ein Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a für vier weitere Versuche. Gleiches gilt, wenn eine
  Schwangerschaft durch einen nicht fondsfinanzierten Versuch herbeigeführt wurde, sofern das Paar eindeutig nachweist, dass
  die Schwangerschaft durch eine IVF-Methode zustande kam.“
* **§ 4 Abs 3:** „Der Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht nicht, wenn die Sterilität die beabsichtigte
  Folge eines von der Frau bzw. vom Mann gewünschten Eingriffs ist.“
* **§ 4 Abs 4:** „Voraussetzung für den Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a ist weiters, dass zum Zeitpunkt des
  Beginns eines Versuchs einer In-vitro-Fertilisation 1. die Frau, die beabsichtigt das Kind auszutragen, das 40. Lebensjahr
  und der Mann bzw. die eingetragene Partnerin oder Lebensgefährtin der Frau, die beabsichtigt das Kind auszutragen, das 50.
  Lebensjahr noch nicht vollendet haben und 2. im Krankheitsfall sowohl für die Frau als auch den Mann die
  Leistungszuständigkeit a) der gesetzlichen Krankenversicherung, b) einer Krankenfürsorgeeinrichtung, c) […] oder d) eines
  sonstigen privaten Versicherungsunternehmens und dessen Einverständnis zur Übernahme der anteilsmäßigen Kosten gemäß § 3
  Abs. 2 vorliegt und 3. zumindest ein Partner des Paares den Hauptwohnsitz in Österreich hat.“
* **§ 4 Abs 4a** (Auszug): „Ein Anspruch auf Kostentragung nach § 2 Abs. 2 und 2a besteht für 1. Österreichische
  Staatsbürger/innen, 2. Staatsbürger/innen eines EWR-Vertragsstaates, 3. Staatsbürger/innen der Schweizerischen
  Eidgenossenschaft, […] 7. Asylberechtigte gemäß § 3 Asylgesetz 2005, die über ein dauerndes Einreise- und Aufenthaltsrecht
  verfügen.“
* **§ 4 Abs 5:** „Die Kostentragung nach § 2 Abs. 2 und 2a setzt weiters voraus, dass der Träger der Krankenanstalt 1. eine
  Zulassung nach § 5 Abs. 2 Fortpflanzungsmedizingesetz besitzt, 2. über einen rechtsgültigen Vertrag mit dem Fonds (§ 5)
  verfügt und 3. einen Behandlungsvertrag mit den in Abs. 4 und Abs. 4a genannten Personen geschlossen hat, dem zumindest eine
  der in Abs. 1 genannten Anspruchsvoraussetzungen zu Grunde liegt.“
* **§ 4 Abs 6** (Auszug): „[…] sofern alle anderen Anspruchsvoraussetzungen gemäß Abs. 1 bis 4a für beide Partner des Paares
  vorliegen […]“.
* **§ 5b:** „(1) Die […] sind verpflichtet, der Vertragskrankenanstalt (§ 5), die den Fonds-Versuch durchgeführt
  hat, das Ergebnis eines Versuchs sowie eine allfällige Geburt jeweils binnen drei Monaten zu melden. (2) Unterbleibt die
  Meldung gemäß Abs. 1, hat der Fonds die anteilsmäßig bezahlten Kosten von den […] zurückzufordern.“ (ausgelassen: die Bezeichnung der Patientinnen und Patienten)
* **§ 4 Abs 1 Z 2 in der Fassung vom 18. 11. 2003** (historisch, `NOR12057332`): „2. die Leistungszuständigkeit der
  gesetzlichen Krankenversicherung oder einer Krankenfürsorgeeinrichtung im Krankheitsfall vorliegt“.

## Rechtsprechung

* **OGH RS0102743** (10ObS172/03x; 10ObS58/03g; 9Ob56/12v, `ECLI:AT:OGH0002:2003:RS0102743`, Normen: „IVF-Fonds-Gesetz §4
  Abs1 Z2; IVF-Fonds-Gesetz §6“): „§ 4 Abs 1 Z 2 IVF-Fonds-Gesetz ist daher so zu verstehen, dass bei zumindest einem der
  beiden Partner die genannte Leistungszuständigkeit vorliegen muss.“ Der Rechtssatz betrifft die Fassung von 2003 (Zitat
  oben, ohne Angabe, für wen die Leistungszuständigkeit vorliegen muss). Schon die Fassung vom 1. 6. 2004 (`NOR40051549`)
  verlangt in § 4 Abs 4 Z 2 die Leistungszuständigkeit „sowohl für die Frau als auch den Mann“; zwischen den Fassungen von
  2003 und 2004 liegt nach § 0 nur die IVF-Fonds-Gesetz-Novelle 2004 (BGBl. I Nr. 42/2004). Der Rechtssatz nennt als dritte
  Entscheidung 9Ob56/12v (29. 1. 2013), also rund neun Jahre nach dieser Änderung. Das Modell folgt dem geltenden Wortlaut;
  die Rechnung des Rechtssatzes steht als `leistungszustaendigFassung2003` daneben (`fassung2003_weicht_ab`). Ob 9Ob56/12v
  den Rechtssatz auf die neue Fassung angewandt hat (dann wäre es eine Spannung), sagt der Rechtssatz nicht; der
  Entscheidungstext ist nicht gelesen (offener Punkt).
* **VwGH Ro 2025/13/0034** (29. 1. 2026, `ECLI:AT:VWGH:2026:RO2025130034.J03`, Normen: „EStG 1988 §34 Abs3; FMedG 1992“):
  „Als außergewöhnliche Belastungen sind daher Kosten für eine künstliche Befruchtung nur dann zu berücksichtigen, wenn die
  aufwandsbegründende Behandlung im Wesentlichen im Einklang mit dem FMedG steht.“ (`belastung_ausgeschlossen_wenn_unzulaessig`).
  Das Modell nimmt „im Wesentlichen im Einklang“ als Wertung; den Sachverhalt der Entscheidung gibt der Rechtssatz nicht an,
  das Beispiel ist **Anwendung**.
* Abfrage (RIS, 12. 12. 2026): `ris.py judikatur "IVF-Fonds-Gesetz"` (Justiz: RS0102743; VwGH: kein Treffer; VfGH:
  E1617/2022, nennt § 4 Abs 4a Z 6 nur in der Normenzeile, nicht gelesen), Suchworte „IVF-Fonds“ (Justiz: RS0102743,
  RS0111045 zur Krankenbehandlung nach § 133 Abs 2 ASVG, nicht modelliert).

## Befunde

* **Zulässig heißt nicht gefördert** (`zwei_frauen_ohne_sterilitaet`, im Fall `Faelle/Kinderwunsch.lean` mit dem FMedG
  verbunden): Der Fonds zahlt nur bei den in § 4 Abs 1 genannten Formen der Sterilität. Zwei Frauen in eingetragener
  Partnerschaft, bei denen keine davon vorliegt, haben keinen Anspruch, obwohl § 2 Abs 2 Z 3 FMedG die Behandlung ohne
  weitere Indikation zulässt. Ebenso zahlt der Fonds nie für eine Insemination (§ 1: nur § 1 Abs 2 Z 2 bis 4 FMedG,
  `insemination_nie_gefoerdert`).
* **Vier Versuche, dann vier weitere nach einer Schwangerschaft** (`hoechstens_vier_ohne_schwangerschaft`,
  `nach_schwangerschaft_vier_weitere`): Für jede regelgerechte Folge von Versuchen ohne Schwangerschaft im Sinn des § 1a
  Abs 2 zahlt der Fonds höchstens vier Versuche; der fünfte ist nie gedeckt (`fuenfter_versuch_grenze`). Nach einem
  erfolgreichen Versuch beginnt die Zählung neu (**Lesart** von „ab diesem Versuch […] für vier weitere Versuche“: der
  erfolgreiche Versuch zählt zu den ersten vier, die vier weiteren folgen ihm). Eine Schwangerschaft aus einem selbst
  bezahlten Versuch setzt die Zählung nur zurück, wenn das Paar die IVF-Methode nachweist.
* **Altersgrenzen beidseitig** (`alter_frau_grenze`, `alter_partner_grenze`): Beginnt der Versuch am Tag vor dem 40.
  Geburtstag der Frau, ist er gedeckt, am Geburtstag nicht mehr; ebenso der 50. Geburtstag des Mannes oder der Partnerin
  (Konvention `Grundlagen.Datum.vollendetAmAnfang`, **Lesart** für den Geburtstag selbst). Maßgeblich ist der Beginn des
  Versuchs (§ 1a Abs 3: erste Verordnung oder Verabreichung von Arzneimitteln), nicht der Embryotransfer.
* **70 Prozent** (`anteile_summe`, `anteil_genau`): Fonds- und Eigenanteil ergeben zusammen die Kosten; bei Kosten, die durch
  zehn Cent teilbar sind, ist der Fondsanteil genau 70 %. Wie auf ganze Cent gerundet wird, sagt § 2 Abs 2 nicht; das Modell
  rundet den Fondsanteil ab (**Lesart**).
* **Meldung binnen drei Monaten** (`meldung_grenze`): Ergebnis am 15. 1. 2027 bekannt, Meldung am 15. 4. 2027 rechtzeitig, am
  16. 4. 2027 nicht. Ab welchem Tag die drei Monate laufen, sagt § 5b nicht; das Modell nimmt den Tag des Ergebnisses
  (**Lesart**). § 5b Abs 2 knüpft die Rückforderung an „Unterbleibt die Meldung“; dass eine verspätete Meldung als
  unterblieben gilt, ist ebenfalls **Lesart**.

## Nicht modelliert

* § 2 Abs 2a (Pauschalzuschüsse nach Verordnung), § 3 (Mittel des Fonds), § 4 Abs 6 (Übernahme des Anteils eines privaten
  Versicherers durch das Paar), § 5 (Verträge, Qualitätssicherung), § 6 (Bescheid, Sozialrechtssache), § 7 (Register).
* § 4 Abs 4a im Einzelnen: Das Modell nimmt je Partner als Tatsache, ob er zu einer der Gruppen der Z 1 bis 7 gehört, und
  verlangt das für beide Partner (**Lesart** nach § 4 Abs 6: „für beide Partner des Paares“).
* § 4 Abs 4 Z 2 für zwei Frauen: Der Wortlaut nennt „die Frau“ und „den Mann“; das Modell verlangt die
  Leistungszuständigkeit für beide Partnerinnen (**Analogie**, kein Beleg gefunden). Ebenso § 4 Abs 4 Z 1: Er nennt „der Mann
  bzw. die eingetragene Partnerin oder Lebensgefährtin“, nicht die Ehefrau; das Modell wendet die 50 Jahre auch auf sie an
  (**Analogie**).
* Bei zwei Frauen: bei welcher von beiden eine Sterilität nach § 4 Abs 1 Z 1 („der Frau“) vorliegen muss. Das Modell lässt jede
  der beiden genügen (**Lesart**) und lässt die Sterilität „des Mannes“ (Z 2) bei zwei Frauen nicht gelten
  (`Sterilitaet.genanntFuer`).
* Die Arten der Leistungszuständigkeit (lit a bis d) einzeln: im Modell eine Tatsache je Partner.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IVFFondsG.Anspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FMedG.Zulaessigkeit (Methode Paarung)

/-! ## Gegenstand und Kostenanteil (§§ 1, 2 Abs 2) -/

/-- § 1: Der Fonds trägt Kosten der In-vitro-Fertilisation nach § 1 Abs 2 Z 2 bis 4 FMedG, nicht der Insemination (Z 1). -/
def istIvf : Methode → Bool
  | .samenEinbringen => false
  | _ => true

/-- **Satz:** Eine Insemination (§ 1 Abs 2 Z 1 FMedG) fördert der Fonds nie; jede andere genannte Methode fällt unter § 1. -/
theorem insemination_nie_gefoerdert (m : Methode) : istIvf m = false ↔ m = .samenEinbringen := by
  cases m <;> decide

/-- § 2 Abs 2: Anteil des Fonds, 70 % der Kosten (Cent; **Lesart**: abgerundet). -/
def fondsanteil (kosten : Nat) : Nat := kosten * 70 / 100

/-- Der Rest, den das Paar trägt. -/
def eigenanteil (kosten : Nat) : Nat := kosten - fondsanteil kosten

/-- **Satz (alle Beträge):** Fonds- und Eigenanteil ergeben die Kosten, der Fondsanteil übersteigt sie nie. -/
theorem anteile_summe (k : Nat) : fondsanteil k + eigenanteil k = k ∧ fondsanteil k ≤ k := by
  simp only [eigenanteil, fondsanteil]
  constructor <;> omega

/-- **Satz (alle durch zehn Cent teilbaren Beträge):** Dann ist der Fondsanteil genau 70 % (keine Rundung). -/
theorem anteil_genau (k : Nat) (h : k % 10 = 0) : fondsanteil k * 10 = 7 * k := by
  simp only [fondsanteil]
  omega

/-- Beispiel: Kosten 3 000 € ergeben 2 100 € Fonds- und 900 € Eigenanteil. -/
theorem anteil_beispiel : fondsanteil 300000 = 210000 ∧ eigenanteil 300000 = 90000 := by decide

/-! ## Erfolgreiche Schwangerschaft und Versuche (§ 1a Abs 2, § 4 Abs 2) -/

/-- § 1a Abs 2: Eine erfolgreich herbeigeführte Schwangerschaft ist bildlich dokumentiert und intakt und „frühestens ab der
    5. Woche nach Embryotransfer“ nachgewiesen (**Lesart**: die 5. Woche beginnt nach 28 Tagen, also Nachweis frühestens am
    28. Tag nach dem Transfer). -/
def schwangerschaftErfolgreich (intaktDokumentiert : Bool) (tageNachTransfer : Nat) : Bool :=
  intaktDokumentiert && decide (28 ≤ tageNachTransfer)

/-- **Satz (Grenze, beidseitig):** Nachweis am 28. Tag zählt, am 27. Tag nicht. -/
theorem schwangerschaft_grenze :
    schwangerschaftErfolgreich true 28 = true ∧ schwangerschaftErfolgreich true 27 = false := by decide

/-- Ein früherer Versuch des Paares. -/
structure Versuch where
  /-- Vom Fonds mitfinanziert. -/
  fondsfinanziert : Bool
  /-- Er hat eine Schwangerschaft im Sinn des § 1a Abs 2 herbeigeführt. -/
  schwangerschaft : Bool
  /-- Bei einem nicht fondsfinanzierten Versuch: Das Paar weist eindeutig nach, dass die Schwangerschaft durch eine
      IVF-Methode zustande kam (§ 4 Abs 2 Satz 3). -/
  ivfNachgewiesen : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Satz 2 und 3: Der Versuch eröffnet vier weitere Versuche (fondsfinanziert mit Schwangerschaft, oder selbst
    bezahlt mit Schwangerschaft und Nachweis der IVF-Methode). -/
def eroeffnetNeu (v : Versuch) : Bool :=
  v.schwangerschaft && (v.fondsfinanziert || v.ivfNachgewiesen)

/-- § 4 Abs 2: die seit der letzten Schwangerschaft verbrauchten Fondsversuche. Die Liste ist **neueste zuerst**; ein
    Versuch, der neu eröffnet, setzt die Zählung zurück (**Lesart**, siehe Kopf). -/
def verbraucht : List Versuch → Nat
  | [] => 0
  | v :: rest => if eroeffnetNeu v then 0 else if v.fondsfinanziert then verbraucht rest + 1 else verbraucht rest

/-- § 4 Abs 2: Der nächste Versuch ist gedeckt, wenn weniger als vier verbraucht sind. -/
def versuchGedeckt (bisher : List Versuch) : Bool := decide (verbraucht bisher < 4)

/-- Eine Folge von Versuchen (neueste zuerst), in der jeder fondsfinanzierte Versuch bei seinem Beginn gedeckt war. -/
def Regelgerecht : List Versuch → Prop
  | [] => True
  | v :: rest => Regelgerecht rest ∧ (v.fondsfinanziert = true → versuchGedeckt rest = true)

/-- Zahl der fondsfinanzierten Versuche einer Folge. -/
def anzahlFonds : List Versuch → Nat
  | [] => 0
  | v :: rest => (if v.fondsfinanziert then 1 else 0) + anzahlFonds rest

/-- Hilfssatz: In einer regelgerechten Folge sind nie mehr als vier Versuche verbraucht. -/
theorem verbraucht_hoechstens_vier : ∀ (h : List Versuch), Regelgerecht h → verbraucht h ≤ 4
  | [], _ => by simp [verbraucht]
  | v :: rest, ⟨hr, hv⟩ => by
    have ih := verbraucht_hoechstens_vier rest hr
    unfold verbraucht
    split
    · omega
    · split
      · rename_i _ hf
        have := hv hf
        simp [versuchGedeckt] at this
        omega
      · exact ih

/-- Hilfssatz: Ohne Versuch, der neu eröffnet, ist „verbraucht“ die Zahl der Fondsversuche. -/
theorem verbraucht_ohne_neu : ∀ (h : List Versuch), (∀ v ∈ h, eroeffnetNeu v = false) → verbraucht h = anzahlFonds h
  | [], _ => rfl
  | v :: rest, hn => by
    have hv : eroeffnetNeu v = false := hn v (by simp)
    have ih := verbraucht_ohne_neu rest (fun w hw => hn w (by simp [hw]))
    simp only [verbraucht, anzahlFonds, hv, ih]
    cases v.fondsfinanziert <;> simp <;> omega

/-- **Satz (höchstens vier, alle Folgen):** In jeder regelgerechten Folge von Versuchen ohne Schwangerschaft, die vier weitere
    eröffnet, zahlt der Fonds höchstens vier Versuche. -/
theorem hoechstens_vier_ohne_schwangerschaft (h : List Versuch) (hr : Regelgerecht h)
    (hn : ∀ v ∈ h, eroeffnetNeu v = false) : anzahlFonds h ≤ 4 := by
  rw [← verbraucht_ohne_neu h hn]
  exact verbraucht_hoechstens_vier h hr

/-- Ein Fondsversuch ohne Schwangerschaft. -/
def erfolglos : Versuch := { fondsfinanziert := true, schwangerschaft := false, ivfNachgewiesen := false }

/-- **Satz (Grenze, beidseitig):** Nach drei erfolglosen Fondsversuchen ist der vierte gedeckt, nach vier der fünfte nicht. -/
theorem fuenfter_versuch_grenze :
    versuchGedeckt [erfolglos, erfolglos, erfolglos] = true ∧
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolglos] = false := by decide

/-- **Satz (vier weitere):** War der dritte Fondsversuch erfolgreich, sind danach wieder vier gedeckt: nach drei weiteren
    erfolglosen noch einer, nach vier nicht mehr. Eine Schwangerschaft aus einem selbst bezahlten Versuch ohne Nachweis der
    IVF-Methode eröffnet nichts. -/
theorem nach_schwangerschaft_vier_weitere :
    let erfolg : Versuch := { fondsfinanziert := true, schwangerschaft := true, ivfNachgewiesen := false }
    let privatOhneNachweis : Versuch := { fondsfinanziert := false, schwangerschaft := true, ivfNachgewiesen := false }
    let privatMitNachweis : Versuch := { fondsfinanziert := false, schwangerschaft := true, ivfNachgewiesen := true }
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolg, erfolglos, erfolglos] = true ∧
    versuchGedeckt [erfolglos, erfolglos, erfolglos, erfolglos, erfolg, erfolglos, erfolglos] = false ∧
    versuchGedeckt [privatOhneNachweis, erfolglos, erfolglos, erfolglos, erfolglos] = false ∧
    versuchGedeckt [privatMitNachweis, erfolglos, erfolglos, erfolglos, erfolglos] = true := by decide

/-! ## Anspruchsvoraussetzungen (§ 4) -/

/-- § 4 Abs 1: Ursache der Sterilität. -/
inductive Sterilitaet where
  /-- Abs 1 Z 1 lit a: der Frau, tubaren Ursprungs. -/
  | tubar
  /-- Abs 1 Z 1 lit b: der Frau, durch Endometriose bedingt. -/
  | endometriose
  /-- Abs 1 Z 1 lit c: der Frau, durch polyzystisches Ovar bedingt. -/
  | polyzystischesOvar
  /-- Abs 1 Z 2: des Mannes. -/
  | mann
  /-- Eine andere Ursache, die Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 4 Abs 1: in der Liste genannt und zur Paarung passend (Sterilität „des Mannes“ nur, wenn ein Mann zum Paar gehört). -/
def Sterilitaet.genanntFuer (p : Paarung) : Sterilitaet → Bool
  | .andere => false
  | .mann => p == .frauUndMann
  | _ => true

/-- Die Tatsachen eines Antrags auf Kostentragung für den nächsten Versuch. -/
structure Antrag where
  paarung : Paarung
  /-- Festgestellte Ursachen der Sterilität. -/
  sterilitaet : List Sterilitaet
  /-- § 4 Abs 3: Die Sterilität ist die beabsichtigte Folge eines gewünschten Eingriffs. -/
  gewuenschteFolge : Bool
  /-- Geburtstag der Frau, die das Kind austragen will. -/
  geburtFrau : Datum
  /-- Geburtstag des Mannes oder der Partnerin. -/
  geburtPartner : Datum
  /-- § 1a Abs 3: Beginn des Versuchs. -/
  beginn : Datum
  /-- § 4 Abs 4 Z 2: Leistungszuständigkeit für die Frau. -/
  leistungFrau : Bool
  /-- § 4 Abs 4 Z 2: Leistungszuständigkeit für den Mann oder die Partnerin. -/
  leistungPartner : Bool
  /-- § 4 Abs 4 Z 3: zumindest ein Partner hat den Hauptwohnsitz in Österreich. -/
  hauptwohnsitzInOesterreich : Bool
  /-- § 4 Abs 4a: Die Frau gehört zu einer der Gruppen der Z 1 bis 7. -/
  statusFrau : Bool
  /-- § 4 Abs 4a: Der Mann oder die Partnerin gehört zu einer dieser Gruppen. -/
  statusPartner : Bool
  /-- § 4 Abs 5: Zulassung nach § 5 Abs 2 FMedG, Vertrag mit dem Fonds und Behandlungsvertrag. -/
  krankenanstaltPasst : Bool
  /-- Frühere Versuche, neueste zuerst. -/
  bisher : List Versuch
  deriving DecidableEq, Repr

/-- Warum kein Anspruch besteht (der erste fehlende Punkt in der Reihenfolge des § 4). -/
inductive Grund where
  | keineGenannteSterilitaet
  | gewuenschteSterilitaet
  | versucheVerbraucht
  | frauZuAlt
  | partnerZuAlt
  | keineLeistungszustaendigkeit
  | keinHauptwohnsitz
  | statusFehlt
  | krankenanstalt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | anspruch
  | keinAnspruch (g : Grund)
  deriving DecidableEq, Repr

/-- § 4 Abs 4 Z 1: Die Frau hat bei Beginn das 40. Lebensjahr noch nicht vollendet. -/
def frauJungGenug (a : Antrag) : Bool := !Datum.vollendetAmAnfang a.geburtFrau a.beginn 40

/-- § 4 Abs 4 Z 1: Der Mann oder die Partnerin hat bei Beginn das 50. Lebensjahr noch nicht vollendet (für die Ehefrau der
    Frau **Analogie**: der Wortlaut nennt „die eingetragene Partnerin oder Lebensgefährtin“). -/
def partnerJungGenug (a : Antrag) : Bool := !Datum.vollendetAmAnfang a.geburtPartner a.beginn 50

/-- § 4 Abs 4 Z 2 (geltender Wortlaut): „sowohl für die Frau als auch den Mann“. -/
def leistungszustaendig (a : Antrag) : Bool := a.leistungFrau && a.leistungPartner

/-- Zum Vergleich: § 4 Abs 1 Z 2 in der Fassung 2003 nach OGH RS0102743: „bei zumindest einem der beiden Partner“
    (historisch). -/
def leistungszustaendigFassung2003 (a : Antrag) : Bool := a.leistungFrau || a.leistungPartner

/-- § 4 IVF-Fonds-Gesetz: die Voraussetzungen der Abs 1 bis 5 in ihrer Reihenfolge. -/
def pruefen (a : Antrag) : Ergebnis :=
  if !a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) then .keinAnspruch .keineGenannteSterilitaet
  else if a.gewuenschteFolge then .keinAnspruch .gewuenschteSterilitaet
  else if !versuchGedeckt a.bisher then .keinAnspruch .versucheVerbraucht
  else if !frauJungGenug a then .keinAnspruch .frauZuAlt
  else if !partnerJungGenug a then .keinAnspruch .partnerZuAlt
  else if !leistungszustaendig a then .keinAnspruch .keineLeistungszustaendigkeit
  else if !a.hauptwohnsitzInOesterreich then .keinAnspruch .keinHauptwohnsitz
  else if !(a.statusFrau && a.statusPartner) then .keinAnspruch .statusFehlt
  else if !a.krankenanstaltPasst then .keinAnspruch .krankenanstalt
  else .anspruch

/-- Musterantrag: Ehe aus Frau (geboren 15. 6. 1988) und Mann (geboren 2. 2. 1985), tubare Sterilität, erster Versuch am
    1. 3. 2027, alles andere erfüllt. -/
def muster : Antrag where
  paarung := .frauUndMann
  sterilitaet := [.tubar]
  gewuenschteFolge := false
  geburtFrau := ⟨1988, 6, 15⟩
  geburtPartner := ⟨1985, 2, 2⟩
  beginn := ⟨2027, 3, 1⟩
  leistungFrau := true
  leistungPartner := true
  hauptwohnsitzInOesterreich := true
  statusFrau := true
  statusPartner := true
  krankenanstaltPasst := true
  bisher := []

/-- Nicht-Leerheit: jeder Ausgang von `pruefen`. -/
theorem pruefen_beispiele :
    pruefen muster = .anspruch ∧
    pruefen { muster with sterilitaet := [.andere] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with gewuenschteFolge := true } = .keinAnspruch .gewuenschteSterilitaet ∧
    pruefen { muster with bisher := [erfolglos, erfolglos, erfolglos, erfolglos] } = .keinAnspruch .versucheVerbraucht ∧
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩ } = .keinAnspruch .frauZuAlt ∧
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩ } = .keinAnspruch .partnerZuAlt ∧
    pruefen { muster with leistungPartner := false } = .keinAnspruch .keineLeistungszustaendigkeit ∧
    pruefen { muster with hauptwohnsitzInOesterreich := false } = .keinAnspruch .keinHauptwohnsitz ∧
    pruefen { muster with statusPartner := false } = .keinAnspruch .statusFehlt ∧
    pruefen { muster with krankenanstaltPasst := false } = .keinAnspruch .krankenanstalt := by
  decide

/-- **Satz (Alter der Frau, beidseitig):** Geboren am 1. 3. 1987: Beginn am 28. 2. 2027 gedeckt, am 1. 3. 2027 (40.
    Geburtstag) nicht mehr. -/
theorem alter_frau_grenze :
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 2, 28⟩ } = .anspruch ∧
    pruefen { muster with geburtFrau := ⟨1987, 3, 1⟩, beginn := ⟨2027, 3, 1⟩ } = .keinAnspruch .frauZuAlt := by
  decide

/-- **Satz (Alter des Partners, beidseitig):** Geboren am 1. 3. 1977: Beginn am 28. 2. 2027 gedeckt, am 1. 3. 2027 (50.
    Geburtstag) nicht mehr. -/
theorem alter_partner_grenze :
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩, beginn := ⟨2027, 2, 28⟩ } = .anspruch ∧
    pruefen { muster with geburtPartner := ⟨1977, 3, 1⟩, beginn := ⟨2027, 3, 1⟩ } = .keinAnspruch .partnerZuAlt := by
  decide

/-- **Satz (Indikation, alle Anträge):** Ohne eine in § 4 Abs 1 genannte Sterilität gibt es keinen Anspruch, wie immer die
    übrigen Tatsachen liegen. Ausgewiesen. -/
theorem ohne_genannte_sterilitaet_nie (a : Antrag) (h : a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) = false) :
    pruefen a = .keinAnspruch .keineGenannteSterilitaet := by
  simp [pruefen, h]

/-- **Satz (zwei Frauen):** Zwei Frauen ohne festgestellte Sterilität (oder nur mit einer nicht genannten oder nicht
    passenden Ursache) haben keinen Anspruch, auch wenn sonst alles erfüllt ist. -/
theorem zwei_frauen_ohne_sterilitaet :
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.andere] } =
      .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.mann] } = .keinAnspruch .keineGenannteSterilitaet ∧
    pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.endometriose] } = .anspruch := by
  decide

/-- **Satz (alle Anträge):** Besteht ein Anspruch, liegen Leistungszuständigkeit für beide Partner und eine genannte
    Sterilität vor, und die Frau hat das 40. Lebensjahr bei Beginn nicht vollendet. -/
theorem anspruch_voraussetzungen (a : Antrag) (h : pruefen a = .anspruch) :
    a.leistungFrau = true ∧ a.leistungPartner = true ∧ a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) = true ∧
    Datum.vollendetAmAnfang a.geburtFrau a.beginn 40 = false := by
  unfold pruefen at h
  cases h1 : a.sterilitaet.any (Sterilitaet.genanntFuer a.paarung) <;> cases h2 : a.gewuenschteFolge <;>
    cases h3 : versuchGedeckt a.bisher <;> cases h4 : frauJungGenug a <;> cases h5 : partnerJungGenug a <;>
    cases h6 : leistungszustaendig a <;> simp_all [leistungszustaendig, frauJungGenug] <;>
    (split at h <;> simp_all) <;> (split at h <;> simp_all) <;> (split at h <;> simp_all)

/-- **Satz (Fassung 2003 nach RS0102743 gegen geltenden Wortlaut):** Ist nur die Frau leistungszuständig, genügte das nach dem
    Rechtssatz zur Fassung 2003, nach dem geltenden Wortlaut nicht. -/
theorem fassung2003_weicht_ab :
    leistungszustaendigFassung2003 { muster with leistungPartner := false } = true ∧
    leistungszustaendig { muster with leistungPartner := false } = false := by
  decide

/-- **Satz (alle Anträge):** Der geltende Wortlaut ist strenger als die Fassung 2003 nach RS0102743. -/
theorem geltend_strenger (a : Antrag) (h : leistungszustaendig a = true) : leistungszustaendigFassung2003 a = true := by
  simp only [leistungszustaendig, leistungszustaendigFassung2003, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  exact Or.inl h.1

/-! ## Meldung (§ 5b) und Steuer (VwGH Ro 2025/13/0034) -/

/-- § 5b Abs 1: Meldung „binnen drei Monaten“ (Ende nach § 902 Abs 2 ABGB mit Klemmregel; **Lesart**: Beginn mit dem Tag des
    Ergebnisses). -/
def meldungRechtzeitig (ergebnis meldung : Datum) : Bool := Datum.le meldung (Datum.plusMonate ergebnis 3)

/-- § 5b Abs 2: Rückforderung, wenn die Meldung unterbleibt (im Modell: nicht rechtzeitig erstattet). -/
def rueckforderung (ergebnis meldung : Datum) : Bool := !meldungRechtzeitig ergebnis meldung

/-- **Satz (Grenze, beidseitig):** Ergebnis am 15. 1. 2027: Meldung am 15. 4. 2027 rechtzeitig, am 16. 4. 2027 nicht; dann
    Rückforderung. Ergebnis am 30. 11. 2026: Ende am 28. 2. 2027 (Klemmregel). -/
theorem meldung_grenze :
    meldungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = true ∧ rueckforderung ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = true ∧
    meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧ meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- VwGH Ro 2025/13/0034: Kosten einer künstlichen Befruchtung sind nur dann außergewöhnliche Belastung (§ 34 Abs 3 EStG
    1988), wenn die Behandlung „im Wesentlichen im Einklang mit dem FMedG steht“. Die Funktion sagt nur, wann das
    **feststeht**: Ist der Einklang verneint, ist die Berücksichtigung ausgeschlossen; `false` heißt nicht „abzugsfähig“
    (die übrigen Voraussetzungen des § 34 EStG sind nicht modelliert). -/
def belastungAusgeschlossenFestgestellt (imEinklangMitFMedG : Wertung) : Bool :=
  match imEinklangMitFMedG with
  | .nein => true
  | _ => false

/-- **Rechtsprechungssatz (VwGH Ro 2025/13/0034), Anwendung:** Eizellen einer dritten Person für eine Frau, die bei
    Behandlungsbeginn das 45. Lebensjahr vollendet hat, sind nach § 3 Abs 3 FMedG unzulässig; wer daraus den fehlenden Einklang
    mit dem FMedG ableitet (Wertung `nein`, Annahme des Beispiels), kann die Kosten nicht als außergewöhnliche Belastung
    berücksichtigen. Bei offener Wertung steht nichts fest. Ausgewiesen: zwei getrennte Auswertungen; dass aus der
    Unzulässigkeit der fehlende Einklang folgt, ist die Annahme des Beispiels, nicht bewiesen. -/
theorem belastung_ausgeschlossen_wenn_unzulaessig :
    FMedG.Zulaessigkeit.eizellenDritterZulaessig false ⟨1980, 5, 1⟩ ⟨2026, 6, 1⟩ = false ∧
    belastungAusgeschlossenFestgestellt .nein = true ∧
    belastungAusgeschlossenFestgestellt .offen = false ∧ belastungAusgeschlossenFestgestellt .ja = false := by
  decide

end AustrianLawLean.IVFFondsG.Anspruch
