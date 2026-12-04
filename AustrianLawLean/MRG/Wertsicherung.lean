/-!
# Wertsicherung von Wohnungsmieten (§ 1 Mieten-Wertsicherungsgesetz; § 16 Abs 9 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Mieten-Wertsicherungsgesetz § 1
(`NOR40274266`, BGBl. I Nr. 114/2025, 5. Mietrechtliches Inflationslinderungsgesetz, in Kraft seit
1. Jänner 2026), § 2 (`NOR40274267`), § 4 (`NOR40274269`); MRG § 16 (`NOR40273694`).

Zitate:
* **§ 1 Abs 1 Satz 1 MieWeG:** „Für Wohnungsmietverträge ist die vertraglich vereinbarte
  Wertsicherung durch das in Abs. 2 festgelegte Berechnungsmodell begrenzt.“
* **§ 1 Abs 2 MieWeG:** „1. Das Entgelt erhöht oder vermindert sich am 1. April des vollen
  Kalenderjahrs nach Vertragsabschluss und in der Folge jährlich am 1. April in dem Maß, das der
  durchschnittlichen Veränderung des Verbraucherpreisindex 2020 oder des an seine Stelle tretenden
  Index in dem dem Valorisierungszeitpunkt vorangegangenen Kalenderjahr entspricht. Die
  durchschnittliche Veränderung des Verbraucherpreisindex ergibt sich aus dem Vergleich der
  aufeinanderfolgenden Jahresdurchschnittswerte. Wenn die durchschnittliche jährliche Veränderung des
  Verbraucherpreisindex 2020 oder des an seine Stelle tretenden Index drei Prozent übersteigt, ist der
  drei Prozentpunkte übersteigende Teil aber nur zur Hälfte zu berücksichtigen. 2. Bei der ersten
  Valorisierung nach Vertragsabschluss ist die nach Z 1 errechnete Veränderung nur in dem Ausmaß zu
  berücksichtigen, das dem Verhältnis der Anzahl der vollen nach Vertragsabschluss verstrichenen Monate
  des vor dem Valorisierungszeitpunkt liegenden Kalenderjahres zu zwölf Monaten entspricht. 3. Bei der
  Berechnung des neuen Entgelts sind Beträge, die einen halben Cent nicht übersteigen, auf den
  nächstniedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den
  nächsthöheren ganzen Cent aufzurunden.“
* **§ 1 Abs 3 MieWeG:** „Bei Wohnungsmietverträgen, auf die Mietzinsbeschränkungsvorschriften des
  Mietrechtsgesetzes zur Anwendung kommen, ist die vertragliche Wertsicherung überdies dadurch
  begrenzt, dass bei der Veränderung des Entgelts die durchschnittliche Veränderung des
  Verbraucherpreisindex nach Abs. 2 Z 1 für das Jahr 2025 nur mit höchstens einem Prozent und für das
  Jahr 2026 nur mit höchstens zwei Prozent zu berücksichtigen ist.“
* **§ 1 Abs 4 MieWeG:** „Wird in einem Wohnungsmietvertrag zum Nachteil der Mieterin bzw. des
  Mieters von Abs. 2 oder Abs. 3 abgewichen, so kann die Erhöhung des Entgelts nicht früher und nicht in
  größerem Umfang eintreten als nach Abs. 2 und 3 vorgesehen. Erhöhungen können demnach nur am 1. April
  eintreten, […]“
* **§ 16 Abs 9 Satz 1 MRG:** „Ergibt sich durch die Anwendung einer Wertsicherungsvereinbarung ein
  höherer Hauptmietzins als nach Abs. 1 bis 7 zu diesem Zeitpunkt zulässig ist, so ist der übersteigende
  Teil unwirksam.“
* **§ 16 Abs 9 Satz 2 MRG:** „Berechtigt eine Wertsicherungsvereinbarung den Vermieter zu einer
  Erhöhung des Hauptmietzinses, so hat der Hauptmieter dem Vermieter den erhöhten Hauptmietzins von dem
  auf das Wirksamwerden der Indexveränderung folgenden Zinstermin an zu entrichten, wenn der Vermieter
  dem Hauptmieter in einem nach Wirksamwerden der Indexveränderung ergehenden Schreiben, jedoch
  spätestens 14 Tage vor dem Termin, sein darauf gerichtetes Erhöhungsbegehren bekanntgibt.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §16 Abs8"` und `"MRG §16"` (Justiz). Zum neuen Mieten-
Wertsicherungsgesetz gibt es im RIS noch keine Rechtssätze (Abfragen `MieWeG §1` und
`Mieten-WertsicherungsG §1`: 0 Treffer).
* **OGH RS0135378** (`ECLI:AT:OGH0002:2025:RS0135378`): „Der Außerstreitrichter hat in einem Verfahren
  nach § 37 Abs 1 Z 8 MRG, in dem der aufgrund einer Wertsicherungsvereinbarung erhöhte Mietzins
  Gegenstand ist, als Vorfrage zwar zu prüfen, ob eine Wertsicherungsvereinbarung (im Sinn des § 16 Abs 9
  MRG) vorliegt.“ Als Hauptfrage ist zu klären, ob der erhöhte Hauptmietzins den zwingenden
  Bestimmungen über die Mietzinsbildung entspricht (so der Rechtssatz weiter).

## Befunde

* **Die Indexierung hat zwei Grenzen, die Halbierung über drei Prozent und für 2025 und 2026
  zusätzliche Deckel:** Für Wohnungsmietverträge im MRG gilt für die VPI-Veränderung des Jahres 2025
  höchstens ein Prozent, für 2026 höchstens zwei Prozent (§ 1 Abs 3 MieWeG);
  `deckel_2025_ein_prozent` und `deckel_2026_zwei_prozent` zeigen das für jede Indexveränderung,
  `halbierung_ueber_drei_prozent` für jede Veränderung über drei Prozent.
* **Der Deckel nach Abs 3 kommt nach der Halbierung:** Bei einer Veränderung von 6 Prozent im Jahr 2025
  sind es nach Halbierung 4,5 Prozent, begrenzt auf 1 Prozent (`beispiel_sechs_prozent_2025`).
* **Rundung auf den ganzen Cent, ein halber Cent wird abgerundet:** `valorisiere_halber_cent` (Modell
  der Z 3; der Gesetzestext nennt nur die Cent-Rundung des neuen Entgelts).
* **Die Wertsicherung kann den Höchstmietzins nie überschreiten:** `wirksamer_zins_nie_ueber_hoechstzins`
  (§ 16 Abs 9 Satz 1 MRG).

## Nicht modelliert

* Die tatsächlichen VPI-Werte (Parameter: Veränderung in Hundertstel Prozent, `Int`).
* Die Abgrenzung des Abs 4 (Vertragsklauseln, die zum Nachteil abweichen) beschränkt sich im Modell auf
  das Ergebnis (Erhöhung nur nach dem Berechnungsmodell); Betragsklauseln und ihre Ausnahme („einen von
  der Wertsicherung verschiedenen Grund“) fehlen.
* Die Rundung der Halbierung (ungerade Hundertstel Prozent) und die Reihenfolge von Abs 3 und Abs 2
  Z 2 (Modell: erst Halbierung, dann Deckel, dann zeitanteilige Kürzung der ersten Valorisierung;
  der Gesetzestext regelt die Reihenfolge nicht ausdrücklich).
* Altverträge nach § 4 Abs 2 und 3 MieWeG (Rückforderung auf fünf Jahre beschränkt), Verträge im
  Anwendungsbereich des WGG (Abs 6), Raummieten außerhalb des MRG, Verbrauchergeschäft (KSchG, siehe
  `MRG.Mietvertrag`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MRG.Wertsicherung

/-- § 1 Abs 2 Z 3 MieWeG (ebenso § 16 Abs 6 MRG, § 5 Abs 2 RichtWG): Neues Entgelt in ganzen Cent
    nach einer Veränderung um `bp` Hundertstel Prozent (100 = 1 Prozent). Ein Betrag, der einen halben
    Cent nicht übersteigt, wird abgerundet, ein Betrag darüber aufgerundet. Voraussetzung ist
    `-10000 ≤ bp`; darunter wird das Entgelt null. -/
def valorisiere (alt : Nat) (bp : Int) : Nat :=
  let n : Int := (alt : Int) * (10000 + bp)
  let q : Int := n / 10000
  let r : Int := n % 10000
  (if 2 * r ≤ 10000 then q else q + 1).toNat

/-- § 1 Abs 2 Z 1 Satz 3 MieWeG: Übersteigt die durchschnittliche jährliche Veränderung drei Prozent,
    wird der übersteigende Teil nur zur Hälfte berücksichtigt (Hundertstel Prozent, ungerade Reste
    werden abgerundet). -/
def halbierung (bp : Int) : Int :=
  if 300 < bp then 300 + (bp - 300) / 2 else bp

/-- § 1 Abs 2 Z 1 und Abs 3 MieWeG: Wirksame Veränderung für die Index-Veränderung des Kalenderjahres
    `indexJahr` (das dem 1. April vorangehende Jahr): erst Halbierung über drei Prozent, bei
    Mietzinsbeschränkung des MRG (`mrgBeschraenkt`) zusätzlich höchstens 1 Prozent für das Jahr 2025
    und 2 Prozent für das Jahr 2026. -/
def wirksameVeraenderung (indexJahr : Nat) (bp : Int) (mrgBeschraenkt : Bool) : Int :=
  let h := halbierung bp
  if mrgBeschraenkt && indexJahr == 2025 then min h 100
  else if mrgBeschraenkt && indexJahr == 2026 then min h 200
  else h

/-- § 1 Abs 2 Z 2 MieWeG: Bei der ersten Valorisierung zählt die Veränderung nur im Verhältnis der
    vollen Monate (0 bis 12) nach Vertragsabschluss im Vorjahr zu zwölf Monaten. -/
def ersteValorisierung (bp : Int) (monate : Nat) : Int :=
  bp * (min monate 12 : Nat) / 12

/-- § 16 Abs 9 Satz 1 MRG: Der durch Wertsicherung erhöhte Hauptmietzins gilt nur bis zum zu diesem
    Zeitpunkt zulässigen Höchstbetrag; der übersteigende Teil ist unwirksam. -/
def wirksamerZins (indexierterZins hoechstzins : Nat) : Nat :=
  min indexierterZins hoechstzins

/-- § 16 Abs 9 Satz 2 MRG: Das Erhöhungsbegehren muss spätestens 14 Tage vor dem Zinstermin bekannt
    gegeben werden (hier: so viele Tage vor dem Zinstermin zugegangen). -/
def erhoehungWirksamZumZinstermin (tageVorZinstermin : Nat) : Bool :=
  14 ≤ tageVorZinstermin

/-! ## Sätze -/

/-- § 1 Abs 3 MieWeG: Bei Mietzinsbeschränkung steigt das Entgelt für die Index-Veränderung des
    Jahres 2025 um höchstens ein Prozent, wie hoch die Veränderung auch war. -/
theorem deckel_2025_ein_prozent (bp : Int) :
    wirksameVeraenderung 2025 bp true ≤ 100 := by
  unfold wirksameVeraenderung; simp; omega

/-- § 1 Abs 3 MieWeG: Für das Jahr 2026 höchstens zwei Prozent. -/
theorem deckel_2026_zwei_prozent (bp : Int) :
    wirksameVeraenderung 2026 bp true ≤ 200 := by
  unfold wirksameVeraenderung; simp; omega

/-- § 1 Abs 2 Z 1 Satz 3 MieWeG: Über drei Prozent wird nur die Hälfte des Überschusses
    berücksichtigt, die wirksame Veränderung liegt also nicht unter 3 Prozent und nicht über der
    tatsächlichen Veränderung. -/
theorem halbierung_ueber_drei_prozent (bp : Int) (h : 300 < bp) :
    300 ≤ halbierung bp ∧ halbierung bp ≤ bp := by
  unfold halbierung; simp [h]; omega

/-- Ohne Mietzinsbeschränkung und für andere Jahre greift nur die Halbierung. -/
theorem ohne_beschraenkung_nur_halbierung (jahr : Nat) (bp : Int) :
    wirksameVeraenderung jahr bp false = halbierung bp := by
  simp [wirksameVeraenderung]

/-- Eine Valorisierung um null Prozent ändert das Entgelt nicht. -/
theorem valorisiere_null (alt : Nat) : valorisiere alt 0 = alt := by
  unfold valorisiere; simp

/-- § 16 Abs 9 Satz 1 MRG: Der wirksame Zins übersteigt nie den zulässigen Höchstzins. -/
theorem wirksamer_zins_nie_ueber_hoechstzins (z h : Nat) :
    wirksamerZins z h ≤ h := by
  unfold wirksamerZins; omega

/-- Ein Erhöhungsbegehren 14 Tage vor dem Zinstermin reicht, 13 Tage nicht. -/
theorem begehren_14_tage :
    erhoehungWirksamZumZinstermin 14 = true ∧ erhoehungWirksamZumZinstermin 13 = false := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Veränderung von 6 Prozent im Jahr 2025: Halbierung gibt 4,5 Prozent (450), der Deckel nach Abs 3
    begrenzt auf 1 Prozent (100); ohne Mietzinsbeschränkung bleiben 4,5 Prozent. -/
theorem beispiel_sechs_prozent_2025 :
    halbierung 600 = 450 ∧ wirksameVeraenderung 2025 600 true = 100 ∧
    wirksameVeraenderung 2025 600 false = 450 := by
  decide

/-- Für 2026 gilt der Deckel von 2 Prozent; unter 2 Prozent wirkt er nicht (1,5 Prozent bleibt). -/
theorem beispiel_2026 :
    wirksameVeraenderung 2026 350 true = 200 ∧ wirksameVeraenderung 2026 150 true = 150 := by
  decide

/-- Ein Entgelt von 100,00 Euro (10 000 Cent) steigt um 1 Prozent auf 101,00 Euro. Bei 0,5 Cent
    Überschuss wird abgerundet, bei mehr aufgerundet: 33 Cent mal 1,5 Prozent sind 0,495 Cent (ab:
    33), 34 Cent mal 1,5 Prozent sind 0,51 Cent (auf: 35). Genau ein halber Cent: 100 Cent mal 0,5
    Prozent sind 0,5 Cent, der Betrag übersteigt den halben Cent nicht (ab: 100); 300 Cent mal 0,5
    Prozent sind 1,5 Cent (ab: 301). -/
theorem valorisiere_halber_cent :
    valorisiere 10000 100 = 10100 ∧ valorisiere 33 150 = 33 ∧ valorisiere 34 150 = 35 ∧
    valorisiere 100 50 = 100 ∧ valorisiere 300 50 = 301 ∧
    valorisiere 10000 (-100) = 9900 := by
  decide

/-- Erste Valorisierung: Vertrag im Mai 2023, im Jahr 2023 sind 7 volle Monate verstrichen. -/
theorem beispiel_erste_valorisierung :
    ersteValorisierung 360 7 = 210 ∧ ersteValorisierung 360 12 = 360 := by
  decide

/-- Wertsicherung erhöht auf 820 Euro, der zulässige Höchstzins beträgt 800 Euro. -/
theorem beispiel_hoechstzins_deckel :
    wirksamerZins 82000 80000 = 80000 ∧ wirksamerZins 79000 80000 = 79000 := by
  decide

end AustrianLawLean.MRG.Wertsicherung
