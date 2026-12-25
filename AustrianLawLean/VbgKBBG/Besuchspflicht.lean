import AustrianLawLean.TKBG.Besuchspflicht

/-!
# Vorarlberger Kinderbildungs- und -betreuungsgesetz: Besuchspflicht und Entgeltfreiheit (§§ 26, 27)

Wortlaut aus dem RIS, Fassung vom 14. Dezember 2026 (Gesetzesnummer 20001711), CC BY 4.0. Zitiert ist mit gekürzten Stellen „[…]“:

§ 26 Abs 1, Dokumentnummer LVB40043028:

„Kinder sind, sofern sie nicht vorzeitig die Schule besuchen, im Ausmaß des Abs. 2 zum Besuch einer
Kindergartengruppe verpflichtet, wenn sie am 31. August vor Beginn des Betreuungsjahres (§ 22 Abs. 1) a) ihr
fünftes Lebensjahr vollendet haben und im Folgejahr schulpflichtig werden oder b) ihr viertes Lebensjahr vollendet
haben und nach § 25 oder im Zuge des Besuches einer Kleinkindgruppe ein Sprachförderbedarf festgestellt wurde oder
ein solcher festgestellt wird […].“

§ 26 Abs 2, Dokumentnummer LVB40043028:

„Die Besuchspflicht besteht während des gesamten Betreuungsjahres mit Ausnahme der Hauptferien und schulfreien Tage
nach dem Pflichtschulzeitgesetz im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche; […]“

§ 27 Abs 1, Dokumentnummer LVB40043029:

„Der Besuch einer Kinderbildungs- und -betreuungseinrichtung, deren Rechtsträger eine Gebietskörperschaft ist, ist
für Kinder, die am 31. August vor Beginn des Betreuungsjahres (§ 22 Abs. 1) ihr fünftes Lebensjahr vollendet haben,
im Ausmaß der Besuchspflicht (§ 26 Abs. 2), jedenfalls aber vormittags bis 12.30 Uhr entgeltfrei.“

§ 21 Abs 5 Satz 1, Dokumentnummer LVB40043023 (Auszug): „Die Art und das Ausmaß des Personaleinsatzes in den einzelnen Gruppen
sowie die Anzahl der in einer Gruppe betreuten Kinder hat die Landesregierung mit Verordnung festzulegen; […]“

§ 22 Abs 1, Dokumentnummer LVB40043024: „Das Betreuungsjahr in der Kinderbildungs- und -betreuungseinrichtung
beginnt jeweils am zweiten Montag im September und dauert bis zum Beginn des nächsten Betreuungsjahres.“

## Rechtsprechung

Abgefragt am 16.12.2026 (Reader, Landesverwaltungsgericht Vorarlberg und VwGH, Suchworte zum Gesetz): keine Treffer. Keine Rechtssätze zu §§ 26, 27.

## Lesart

* **Umfang als Mindestmaß**, wie bei Tirol (`umfangErfuellt`); § 26 Abs 2 sagt „im Ausmaß von 20 Stunden“.
* **Stichtag 31. August.** Die Vorarlberger Regel nennt den 31. August vor dem Betreuungsjahr; dieser Tag liegt
  immer vor dem zweiten Montag im September. Die Tirol-Regel nennt den 1. September; beide Stichtage sind hier als
  gleichwertig gelesen (vollendet vor dem 1. September = vollendet am 31. August).
* **Lit b ohne Altersobergrenze.** § 26 Abs 1 lit b verlangt, dass das Kind „ihr viertes Lebensjahr vollendet“ hat; das Modell
  liest das nach dem Wortlaut als *mindestens vier* vollendete Jahre (`besuchspflichtig`). Eine Obergrenze steht im
  Wortlaut nicht. Dass die Bestimmung erkennbar für Kinder vor dem Schuleintritt gedacht ist, ist keine Aussage des
  Wortlauts; das Modell prüft das Alter nach oben nicht und würde etwa ein siebenjähriges Kind mit Sprachförderbedarf
  als besuchspflichtig ausgeben (`lit_b_ohne_obergrenze` fixiert dieses Verhalten). Eingaben sind sinnvoll nur für Kinder
  vor dem Schuleintritt. Eine Entscheidung zur Frage ist nicht gefunden (Abfrage oben).
* **Tatsachen statt Berechnung.** Rechtsträger, Vollendung der Lebensjahre, Schulpflicht und ein Sprachförderbedarf sind
  Tatsachen; sie sind Pflichtfelder der Struktur `Kind`, ohne Voreinstellung.

## Befunde

* **Vorarlberg verlangt die Besuchspflicht auch mit vier Jahren**, wenn ein Sprachförderbedarf festgestellt ist (Abs 1 lit b).
  In § 26 Abs 1 TKBG (Modul `AustrianLawLean.TKBG.Besuchspflicht`) steht dieser Weg nicht: dort gilt die
  Besuchspflicht erst ab fünf vollendeten Jahren. Modelliert in `besuchspflichtig` (`vier_mit_sprachbedarf`).
* **Entgeltfreiheit nach § 27 Abs 1 gilt nur für Gebietskörperschaften und erst ab fünf Jahren.** Anders als Tirol (ab vier
  Jahren, jeder Rechtsträger) ordnet § 27 Abs 1 die Entgeltfreiheit nur für Einrichtungen einer Gebietskörperschaft und
  erst für Kinder mit fünf vollendeten Lebensjahren am 31. August an (`entgeltfrei_grenze`, `vergleich_tirol_entgeltfrei`).
  Ob sonst ein Entgelt verlangt werden darf, sagt die Bestimmung nicht.
* **Vorzeitige Schule befreit.** Nach dem Wortlaut („sofern sie nicht vorzeitig die Schule besuchen“) besteht die
  Besuchspflicht für jedes Kind, das vorzeitig die Schule besucht, nicht (`vorzeitig_befreit`).
* **Gruppengröße nicht im Gesetz.** § 21 Abs 5 überlässt Anzahl der Kinder und Personaleinsatz einer Verordnung der
  Landesregierung; das Modell bildet sie nicht ab.

## Nicht modelliert

* § 26 Abs 1 letzter Halbsatz, Abs 2 (Ferien), Abs 3, 4 und 6 (Ausnahmen, Antrag, Fernbleiben), § 27 Abs 1 Satz 2 und Abs 3
  und die Strafen nach § 46: in `VbgKBBG.Besuchsausnahmen`.
* § 27 Abs 1 („jedenfalls aber vormittags bis 12.30 Uhr“) und Abs 2 (soziale Staffelung der Tarife): Die Entgeltfreiheit
  ist als Ja/Nein für den Besuch modelliert, ihr zeitlicher Umfang nicht; die Tarifhöhe ist nicht geregelt.
* § 26 Abs 5: Auskunftspflichten.
* § 21 Abs 2 bis 5: Gruppenführung und Gruppengrößen (Verordnung nach Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 27 Vbg. KBBG: Besuchspflicht auch mit vier Jahren und Sprachbedarf, vorzeitige Schule befreit, Entgeltfreiheit nach § 27 Abs 1 nur für Einrichtungen von Gebietskörperschaften und ab fünf Jahren | `besuchspflichtig`, `vorzeitig_befreit`, `entgeltfrei_grenze`

namespace AustrianLawLean.VbgKBBG.Besuchspflicht

/-- Die Tatsachen, aus denen § 26 Abs 1 die Besuchspflicht ableitet. Jedes Feld ist Pflicht; es gibt bewusst keine
Voreinstellung. -/
structure Kind where
  /-- Zahl der am 31. August vor Beginn des Betreuungsjahres vollendeten Lebensjahre (§ 26 Abs 1 lit a: mindestens fünf;
  lit b: mindestens vier, ohne Obergrenze, siehe Lesart im Kopf). -/
  vollendeteJahre : Nat
  /-- Im Folgejahr schulpflichtig (§ 26 Abs 1 lit a). -/
  schulpflichtImFolgejahr : Bool
  /-- Sprachförderbedarf festgestellt oder wird festgestellt (§ 26 Abs 1 lit b). -/
  sprachfoerderbedarf : Bool
  /-- Das Kind besucht vorzeitig die Schule („sofern sie nicht vorzeitig die Schule besuchen“, § 26 Abs 1). -/
  vorzeitigSchule : Bool

/-- § 26 Abs 1: Besteht die Besuchspflicht? Nur wenn das Kind nicht vorzeitig die Schule besucht, und entweder fünf
vollendete Jahre und Schulpflicht im Folgejahr (lit a), oder vier vollendete Jahre und ein Sprachförderbedarf (lit b).
Ausnahmen nach § 26 Abs 3 sind nicht berücksichtigt. -/
def besuchspflichtig (k : Kind) : Bool :=
  !k.vorzeitigSchule && ((decide (5 ≤ k.vollendeteJahre) && k.schulpflichtImFolgejahr) || (decide (4 ≤ k.vollendeteJahre) && k.sprachfoerderbedarf))

/-- § 26 Abs 2: Umfang, als Mindestmaß gelesen (Lesart, siehe Kopf): mindestens 20 Stunden in der Woche an mindestens
vier Werktagen. -/
def umfangErfuellt (stundenProWoche werktage : Nat) : Bool :=
  decide (20 ≤ stundenProWoche ∧ 4 ≤ werktage)

/-- § 27 Abs 1: entgeltfrei, wenn der Rechtsträger eine Gebietskörperschaft ist und am 31. August vor Beginn des
Betreuungsjahres das fünfte Lebensjahr vollendet ist. `alterAm31August` ist die Zahl der vollendeten Lebensjahre. -/
def entgeltfreiImAusmass (gebietskoerperschaft : Bool) (alterAm31August : Nat) : Bool :=
  gebietskoerperschaft && decide (5 ≤ alterAm31August)

/-! ## Grenzen (beidseitig) -/

/-- § 27 Abs 1: Das Ergebnis `true` heißt: im Ausmaß der Besuchspflicht entgeltfrei (der Zeitumfang nach § 27 Abs 1 Satz 1 ist nicht geprüft). Mit fünf vollendeten Jahren entgeltfrei, mit vier Jahren nicht, und das auch nur bei einer
Gebietskörperschaft als Rechtsträger. -/
theorem entgeltfrei_grenze :
    entgeltfreiImAusmass true 4 = false ∧ entgeltfreiImAusmass true 5 = true ∧ entgeltfreiImAusmass false 5 = false := by
  decide

/-- § 26 Abs 2: 20 Stunden an vier Werktagen erfüllen den Umfang, 19 Stunden oder drei Werktage nicht. -/
theorem umfang_grenze :
    umfangErfuellt 20 4 = true ∧ umfangErfuellt 19 4 = false ∧ umfangErfuellt 20 3 = false := by
  decide

/-! ## Besuchspflicht: beide Wege von § 26 Abs 1 -/

/-- § 26 Abs 1 lit a: Ein Kind mit fünf vollendeten Jahren und Schulpflicht im Folgejahr ist besuchspflichtig. -/
example : besuchspflichtig ⟨5, true, false, false⟩ = true := by decide

/-- § 26 Abs 1 lit b: Ein Kind mit vier vollendeten Jahren und festgestelltem Sprachförderbedarf ist besuchspflichtig,
auch ohne Schulpflicht im Folgejahr. Beispiel: vier Jahre, Sprachförderbedarf, kein Schuleintritt. -/
theorem vier_mit_sprachbedarf :
    besuchspflichtig ⟨4, false, true, false⟩ = true ∧
      besuchspflichtig ⟨4, false, false, false⟩ = false := by
  decide

/-- Der Sprachförderbedarf allein genügt nicht: Für jedes Kind mit weniger als vier vollendeten Jahren entsteht keine
Pflicht nach lit a oder lit b, auch nicht mit festgestelltem Sprachförderbedarf. -/
theorem sprachbedarf_allein_genuegt_nicht (k : Kind) (h : k.vollendeteJahre < 4) : besuchspflichtig k = false := by
  unfold besuchspflichtig
  have h5 : ¬ (5 ≤ k.vollendeteJahre) := by omega
  have h4 : ¬ (4 ≤ k.vollendeteJahre) := by omega
  simp [h5, h4]

/-- § 26 Abs 1 („sofern sie nicht vorzeitig die Schule besuchen“): Ein Kind, das vorzeitig die Schule besucht, ist nie
besuchspflichtig, auch nicht mit fünf Jahren und Schulpflicht im Folgejahr oder mit vier Jahren und Sprachförderbedarf. -/
theorem vorzeitig_befreit (k : Kind) (h : k.vorzeitigSchule = true) : besuchspflichtig k = false := by
  unfold besuchspflichtig
  simp [h]

example :
    besuchspflichtig ⟨5, true, false, true⟩ = false ∧ besuchspflichtig ⟨4, false, true, true⟩ = false := by
  decide

/-- § 26 Abs 1: Gegenbeispiele zu lit a und lit b. Ein vierjähriges, im Folgejahr schulpflichtiges Kind ohne
Sprachförderbedarf ist nicht besuchspflichtig (lit a verlangt fünf Jahre, lit b den Sprachförderbedarf). Ein fünfjähriges
Kind ohne Schulpflicht im Folgejahr und ohne Sprachförderbedarf ist ebenfalls nicht besuchspflichtig. -/
theorem lit_a_gegenbeispiele :
    besuchspflichtig ⟨4, true, false, false⟩ = false ∧ besuchspflichtig ⟨5, false, false, false⟩ = false := by
  decide

/-- § 26 Abs 1 lit b, Lesart „mindestens vier“ (siehe Kopf): Der Wortlaut nennt keine Altersobergrenze, das Modell prüft
sie nicht. Ein siebenjähriges Kind mit Sprachförderbedarf ist deshalb im Modell besuchspflichtig. Der Satz fixiert dieses
Verhalten und ist kein Befund über das Recht; die Bestimmung ist erkennbar für Kinder vor dem Schuleintritt gedacht. -/
theorem lit_b_ohne_obergrenze :
    besuchspflichtig ⟨7, false, true, false⟩ = true ∧ besuchspflichtig ⟨5, false, true, false⟩ = true := by
  decide

/-! ## Vergleich mit Tirol -/

/-- Vergleich mit Tirol (§ 40 Abs 1 TKBG): In Tirol ist der Besuch ab vier vollendeten Jahren im Ausmaß der Besuchspflicht (20 Stunden) entgeltfrei, in
Vorarlberg erst ab fünf, und nur bei Gebietskörperschaften. Beispiel: ein vierjähriges Kind in einer privaten
Einrichtung in Tirol ist nach § 40 Abs 1 TKBG entgeltfrei; in Vorarlberg folgt aus § 27 Abs 1 keine Entgeltfreiheit (ob sonst ein Entgelt verlangt werden darf, sagt die Bestimmung nicht). -/
theorem vergleich_tirol_entgeltfrei :
    AustrianLawLean.TKBG.Besuchspflicht.entgeltfreiImAusmass 4 = true ∧ entgeltfreiImAusmass false 4 = false ∧
      entgeltfreiImAusmass true 4 = false := by
  decide

end AustrianLawLean.VbgKBBG.Besuchspflicht
