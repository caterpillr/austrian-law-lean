import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Höchstbeitragsgrundlage und Beiträge für alle Eingaben (§§ 45, 51, 108 Abs 3 ASVG)

Fassung: RIS, geltende Fassung am 15. Dezember 2026, CC BY 4.0. ASVG § 45 (`NOR12113450`), § 51 (`NOR40264337`), § 108 (`NOR40248131`, ab
1. Jänner 2027 `NOR40279633`). Dieses Modul ergänzt `ASVG.Beitragsgrundlage`, dessen Definitionen unverändert bleiben; dort stehen
Einzelwerte und wenige Sätze, hier die Sätze für **jede** Aufwertungszahl, jede Höchstbeitragsgrundlage und jedes Entgelt.

Zitate (wörtlich, Fassung im Kopf von `ASVG.Beitragsgrundlage`):
* **§ 45 Abs 1 Satz 1 und 3 ASVG:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des Beitragszeitraumes oder des Teiles des
  Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf den Kalendertag entfällt, darf die Höchstbeitragsgrundlage nicht
  überschreiten.“ Und: „Umfaßt der Beitragszeitraum einen Kalendermonat und hat für den ganzen Kalendermonat Beitragspflicht
  bestanden, so ist bei der Anwendung der Höchstbeitragsgrundlage der Beitragszeitraum jedenfalls mit 30 Tagen anzusetzen.“
* **§ 45 Abs 2 Satz 1 ASVG:** „Übt der Pflichtversicherte gleichzeitig mehrere die Versicherungspflicht begründende Beschäftigungen
  aus, so ist bei der Bemessung der Beiträge in jedem einzelnen Beschäftigungsverhältnis die Höchstbeitragsgrundlage zu
  berücksichtigen.“
* **§ 108 Abs 3 ASVG bis 31. Dezember 2026 (`NOR40248131`):** „Für jedes Folgekalenderjahr ergibt sich die Höchstbeitragsgrundlage aus
  der Vervielfachung der letztgültigen Höchstbeitragsgrundlage mit der Aufwertungszahl des jeweiligen Folgekalenderjahres.“ Und:
  „Die Höchstbeitragsgrundlage ist auf den vollen Eurobetrag zu runden.“
* **§ 108 Abs 3 ASVG ab 1. Jänner 2027 (`NOR40279633`):** „Im Jahr 2027 beläuft sich die Höchstbeitragsgrundlage für den Kalendertag
  auf 231 Euro, vervielfacht mit der Aufwertungszahl für das Jahr 2027 und zuzüglich von 5 Euro. Für das Kalenderjahr 2028 ergibt sich
  die Höchstbeitragsgrundlage aus der Vervielfachung der Höchstbeitragsbeitragsgrundlage im Jahr 2027 mit der Aufwertungszahl des
  Kalenderjahres 2028 und zuzüglich von 1,67 Euro.“
* **§ 51 Abs 1 Z 3 und Abs 3 Z 2 ASVG:** „in der Pensionsversicherung 22,8% der allgemeinen Beitragsgrundlage“; Versichertenteil 10,25 %,
  Dienstgeberteil 12,55 %. **Abs 1 Z 1 lit f:** „7,65%“ (Krankenversicherung), Teile 3,87 % und 3,78 % (Abs 3 Z 1 lit c).

**Lesarten dieses Moduls** (das Gesetz sagt es nicht ausdrücklich): Die Rundung auf den vollen Eurobetrag ist kaufmännisch
(`ASVG.Beitragsgrundlage.hbgFolgejahrEuro`); die Beiträge werden je Teil auf Cent abgerundet (`ASVG.Beitragsgrundlage.beitrag`, der Normtext regelt es nicht); die Aufwertungszahl ist ein Parameter in Tausendsteln, die Zahl für 2027 ist seit BGBl. II Nr. 386/2026 kundgemacht (1,046), die für 2028
nicht, und sie wird nie hochgerechnet; das Entgelt eines Beitragszeitraums ist das laufende Entgelt ohne Sonderzahlungen;
die Summe über mehrere Beschäftigungen ist die Summe der je Beschäftigung gedeckelten Grundlagen (`summeBeitragsgrundlagen`).

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "ASVG §45" --gericht Vwgh --text` (13 Treffer, 10 gezeigt, 15. Dezember 2026). Die beiden Rechtssätze gehen nicht über den
Gesetzestext hinaus und sind deshalb Quellen, keine Rechtsprechungssätze:
* VwGH 25. 6. 2013, 2012/08/0064 (ECLI:AT:VWGH:2013:2012080064.X03): Der Rechtssatz ergeht zu § 33c BSVG (Mehrfachversicherung nach dem BSVG), nicht zu § 45 ASVG.
  § 45 Abs 2 ASVG kommt nur nebenbei vor, als Gegensatz (»eine entsprechende Regelung findet sich im BSVG nicht«): »Dass hingegen nach der ausdrücklichen Regelung des § 45 Abs. 2
  ASVG« »dann, wenn der Pflichtversicherte gleichzeitig mehrere die Versicherungspflicht begründende Beschäftigungen ausübt, bei der
  Bemessung der Beiträge in jedem einzelnen Beschäftigungsverhältnis die Höchstbeitragsgrundlage zu berücksichtigen ist«. Der Rechtssatz führt diese ASVG-Regel auf
  »Erwägungen praktischer Natur« zurück. Er gibt also nur wieder, was § 45 Abs 2 ASVG sagt (zur Summe der Beschäftigungen, `summeBeitragsgrundlagen`), und legt ihn nicht aus.
* VwGH 26. 1. 2012, 2011/09/0207 (ECLI:AT:VWGH:2012:2011090207.X02): »Der Monat ist gemäß § 45 Abs. 1 ASVG mit 30 Tagen
  anzusetzen« (zum Monat mit 30 Tagen, `beitragsgrundlageMonat`).
Zur Rundung der Höchstbeitragsgrundlage und zur Aufwertung (§ 108 Abs 3) fand die Abfrage keinen Rechtssatz.

## Befunde

(Alle Befunde gelten unter den Lesarten oben und für die Fassungen im Kopf; die Sätze gelten für jede Aufwertungszahl; kundgemacht ist sie bisher bis 2027, BGBl. II Nr. 386/2026.)

* **Aufwertung ohne Rückgang (`hbgFolgejahr_nie_kleiner`):** Bei einer Aufwertungszahl von mindestens 1,000
  sinkt die Höchstbeitragsgrundlage nie. Allgemein sinkt sie genau dann, wenn `vorjahr * az + 500 < vorjahr * 1000` gilt (`hbgFolgejahr_sinkt_gdw`, ausgewiesen: entfaltet die Definition); für 231 Euro
  also genau bei einer Aufwertungszahl von höchstens 0,997 (`hbgFolgejahr_231_sinkt_gdw`).
* **Der Zuschlag 2027 hält die Grenze bei mindestens 231 Euro bei Aufwertungszahlen von 0,977 bis 0,997 (`hbg2027_unter_231_gdw`):** Ohne Zuschlag sänke die
  Höchstbeitragsgrundlage dort unter 231 Euro (`hbgFolgejahr_231_sinkt_gdw`); mit Zuschlag liegt sie erst bei einer Aufwertungszahl
  2027 von höchstens 0,976 unter den 231 Euro von 2026.
* **2028: ein bis zwei Euro mehr als nach der alten Regel (`hbg2028_gegen_alte_regel`)** und bei Aufwertungszahl mindestens 1,000
  mindestens zwei Euro mehr als 2027 (`hbg2028_mindestens_plus_2`, scharf bei genau 1,000).
* **Kette 2027 und 2028 (`hbg_kette_mindestens_238`):** Sind beide Aufwertungszahlen mindestens 1,000, beträgt die
  Höchstbeitragsgrundlage 2028 mindestens 238 Euro.
* **Eine Höchstbeitragsgrundlage wirkt gedeckelt und genau (`beitragsgrundlage_gdw`, `beitragsgrundlage_ab_grenze`; ausgewiesen: entfalten `min`):** Die
  Beitragsgrundlage ist das laufende Entgelt genau dann, wenn es die Höchstbeitragsgrundlage mal Tage nicht übersteigt; darüber ist sie
  genau diese Grenze. Sie wächst mit der Höchstbeitragsgrundlage und mit den Tagen (`beitragsgrundlage_monoton_hbg`).
* **Mehrere Beschäftigungen (`summe_cons`, `summe_hoechstens`, `zwei_jobs_nie_weniger`):** Die Summe der Beitragsgrundlagen ist höchstens
  die Zahl der Beschäftigungen mal 30 Tage mal Höchstbeitragsgrundlage. Wird ein Entgelt auf zwei Beschäftigungen verteilt, ist die
  Summe nie kleiner als bei einer Beschäftigung mit dem gesamten Entgelt; gleich ist sie, solange das gesamte Entgelt die Grenze nicht
  übersteigt (`zwei_jobs_gleich_unter_grenze`). Das folgt aus § 45 Abs 2 Satz 1 in der Lesart des Modells; ob später eine
  Beitragserstattung für die Summe greift (andere Bestimmungen), ist nicht modelliert.
* **Höchstbeitrag eines Monats aus laufendem Entgelt (`beitrag_monat_hoechstens`, `beitrag_ab_grenze_gleich`; ohne Sonderzahlungen):** Der Beitrag aus einem Monatsentgelt ist nie
  höher als der Beitrag aus 30 mal der täglichen Höchstbeitragsgrundlage und erreicht ihn bei jedem laufenden Entgelt ab dieser Grenze.
  2026 beträgt dieser Höchstbeitrag der Pensionsversicherung im Modell (abgerundete Cent, Lesart) für die versicherte Person 710,32 Euro, für den Dienstgeber 869,71 Euro
  (`hoechstbeitrag_pv_2026`).
* **Rundung (`rundung_hoechstens_ein_cent`):** Die auf Cent abgerundeten Teile von versicherter Person und Dienstgeber bleiben je
  Versicherungszweig um höchstens einen Cent hinter dem abgerundeten Gesamtbeitrag zurück (ergänzt `anteile_nie_mehr_als_ganzes`).

## Nicht modelliert

* Sonderzahlungen (§ 54 ASVG), Beitragszeiträume unter einem Monat mit Teilen von Tagen, Beitragserstattung bei mehreren
  Beschäftigungen, Arbeitslosenversicherungs- und sonstige Nebenbeiträge: siehe `ASVG.Beitragsgrundlage`.
* Die Aufwertungszahlen ab 2028 (nicht kundgemacht; 2027: 1,046 nach BGBl. II Nr. 386/2026) und eine gesetzliche Vorschrift zur Art der Rundung (das Gesetz sagt nur
  „auf den vollen Eurobetrag zu runden“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 51, 108 Abs 3 ASVG (Höchstbeitragsgrundlage und Beiträge für jede Aufwertungszahl und jedes Entgelt) | `hbgFolgejahr_monoton`, `hbgFolgejahr_nie_kleiner`, `hbgFolgejahr_231_sinkt_gdw`, `hbg2027_unter_231_gdw`

namespace AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen

open AustrianLawLean.ASVG.Beitragsgrundlage

/-! ## Aufwertung der Höchstbeitragsgrundlage -/

/-- Die Höchstbeitragsgrundlage des Folgejahres ist monoton im Vorjahr und in der Aufwertungszahl (§ 108 Abs 3,
    `hbgFolgejahrEuro`). -/
theorem hbgFolgejahr_monoton (v v' az az' : Nat) (hv : v ≤ v') (ha : az ≤ az') :
    hbgFolgejahrEuro v az ≤ hbgFolgejahrEuro v' az' := by
  unfold hbgFolgejahrEuro
  apply Nat.div_le_div_right
  have := Nat.mul_le_mul hv ha
  omega

/-- Beispiel zu `hbgFolgejahr_monoton`: 215 Euro und 1,073 gegen 220 Euro und 1,080. -/
example : hbgFolgejahrEuro 215 1073 ≤ hbgFolgejahrEuro 220 1080 :=
  hbgFolgejahr_monoton 215 220 1073 1080 (by decide) (by decide)

/-- Bei einer Aufwertungszahl von mindestens 1,000 sinkt die Höchstbeitragsgrundlage nie (Lesart: kaufmännische Rundung). -/
theorem hbgFolgejahr_nie_kleiner (v az : Nat) (h : 1000 ≤ az) : v ≤ hbgFolgejahrEuro v az := by
  unfold hbgFolgejahrEuro
  have := Nat.mul_le_mul_left v h
  rw [Nat.le_div_iff_mul_le (by omega)]
  omega

/-- Beispiel zu `hbgFolgejahr_nie_kleiner`: 231 Euro bei 1,000 bleiben 231 Euro, bei 1,001 wird es 231 Euro (231,231 gerundet). -/
example : hbgFolgejahrEuro 231 1000 = 231 ∧ hbgFolgejahrEuro 231 1001 = 231 := by decide

/-- Die Höchstbeitragsgrundlage sinkt (bei jeder Aufwertungszahl) genau dann, wenn `v * az + 500 < v * 1000`
    (kaufmännische Rundung, siehe Kopf; ausgewiesen: entfaltet `hbgFolgejahrEuro` mit einer Rechenregel der Division). -/
theorem hbgFolgejahr_sinkt_gdw (v az : Nat) :
    hbgFolgejahrEuro v az < v ↔ v * az + 500 < v * 1000 := by
  unfold hbgFolgejahrEuro
  rw [Nat.div_lt_iff_lt_mul (by omega)]

/-- Für 231 Euro (die Höchstbeitragsgrundlage 2026) gilt: Die Höchstbeitragsgrundlage sinkt bei jeder Aufwertungszahl genau
    dann, wenn diese höchstens 0,997 beträgt (über 1,000 sinkt sie nie). Beispiele auf beiden Seiten: 0,997 ergibt 230 Euro, 0,998 ergibt 231 Euro. -/
theorem hbgFolgejahr_231_sinkt_gdw (az : Nat) :
    hbgFolgejahrEuro 231 az < 231 ↔ az ≤ 997 := by
  unfold hbgFolgejahrEuro
  rw [Nat.div_lt_iff_lt_mul (by omega)]
  omega

/-- Beispiel zu `hbgFolgejahr_231_sinkt_gdw`: beide Seiten der Grenze. -/
example : hbgFolgejahrEuro 231 997 = 230 ∧ hbgFolgejahrEuro 231 998 = 231 := by decide

/-- § 108 Abs 3 Satz 1 ab 1. Jänner 2027: Die Höchstbeitragsgrundlage 2027 liegt unter den 231 Euro von 2026 genau dann, wenn die
    Aufwertungszahl 2027 höchstens 0,976 beträgt (der Zuschlag von 5 Euro hält sie bei 0,977 bis 0,997 bei mindestens 231 Euro, wo sie ohne Zuschlag sänke). -/
theorem hbg2027_unter_231_gdw (az : Nat) : hbg2027Euro az < 231 ↔ az ≤ 976 := by
  unfold hbg2027Euro
  rw [Nat.div_lt_iff_lt_mul (by omega)]
  omega

/-- Beispiel zu `hbg2027_unter_231_gdw`: 0,976 ergibt 230 Euro, 0,977 ergibt 231 Euro. -/
example : hbg2027Euro 976 = 230 ∧ hbg2027Euro 977 = 231 := by decide

/-- § 108 Abs 3 Satz 2 ab 1. Jänner 2027: Die Höchstbeitragsgrundlage 2028 ist monoton in der von 2027 und in der Aufwertungszahl. -/
theorem hbg2028_monoton (h h' az az' : Nat) (hh : h ≤ h') (ha : az ≤ az') :
    hbg2028Euro h az ≤ hbg2028Euro h' az' := by
  unfold hbg2028Euro
  apply Nat.div_le_div_right
  have := Nat.mul_le_mul hh ha
  omega

/-- Beispiel zu `hbg2028_monoton`: 248 Euro und 1,020 gegen 250 Euro und 1,030. -/
example : hbg2028Euro 248 1020 ≤ hbg2028Euro 250 1030 :=
  hbg2028_monoton 248 250 1020 1030 (by decide) (by decide)

/-- Der Zuschlag 1,67 Euro (§ 108 Abs 3 Satz 2 ab 2027) macht gegenüber der alten Regel (`hbgFolgejahrEuro`, Vervielfachung allein)
    ein bis zwei Euro aus: nie weniger als einen, nie mehr als zwei Euro. -/
theorem hbg2028_gegen_alte_regel (h az : Nat) :
    hbgFolgejahrEuro h az + 1 ≤ hbg2028Euro h az ∧ hbg2028Euro h az ≤ hbgFolgejahrEuro h az + 2 := by
  unfold hbgFolgejahrEuro hbg2028Euro
  omega

/-- Beispiel zu `hbg2028_gegen_alte_regel`: beide Enden werden erreicht (ein Euro mehr bei 248 Euro und 1,003, zwei Euro mehr bei
    248 Euro und 1,500). -/
example : hbg2028Euro 248 1003 = hbgFolgejahrEuro 248 1003 + 1 ∧
    hbg2028Euro 248 1500 = hbgFolgejahrEuro 248 1500 + 2 := by decide

/-- Bei einer Aufwertungszahl 2028 von mindestens 1,000 ist die Höchstbeitragsgrundlage 2028 mindestens zwei Euro höher als die von
    2027; bei genau 1,000 sind es genau zwei Euro (scharf). -/
theorem hbg2028_mindestens_plus_2 (h az : Nat) (ha : 1000 ≤ az) :
    h + 2 ≤ hbg2028Euro h az ∧ hbg2028Euro h 1000 = h + 2 := by
  unfold hbg2028Euro
  have := Nat.mul_le_mul_left h ha
  omega

/-- Beispiel zu `hbg2028_mindestens_plus_2`: 236 Euro 2027 und 1,000 ergeben 238 Euro, bei 1,030 ergeben sie 245 Euro. -/
example : hbg2028Euro 236 1000 = 238 ∧ hbg2028Euro 236 1030 = 245 := by decide

/-- Kette 2027 und 2028 ab den 231 Euro von 2026: Sind beide Aufwertungszahlen mindestens 1,000, beträgt die Höchstbeitragsgrundlage
    2028 mindestens 238 Euro. -/
theorem hbg_kette_mindestens_238 (az27 az28 : Nat) (h27 : 1000 ≤ az27) (h28 : 1000 ≤ az28) :
    238 ≤ hbg2028Euro (hbg2027Euro az27) az28 := by
  have a := hbg2027_mindestens_236 az27 az27 h27 (Nat.le_refl _)
  have b := hbg2028_mindestens_plus_2 (hbg2027Euro az27) az28 h28
  omega

/-- Beispiel zu `hbg_kette_mindestens_238`: bei 1,000 und 1,000 genau 238 Euro (scharf). -/
example : hbg2028Euro (hbg2027Euro 1000) 1000 = 238 := by decide

/-! ## Beitragsgrundlage mit Höchstbeitragsgrundlage -/

/-- § 45 Abs 1 Satz 1: Die Beitragsgrundlage ist das laufende Entgelt genau dann, wenn es die Höchstbeitragsgrundlage mal Tage nicht
    übersteigt (ausgewiesen: entfaltet `min` in `ASVG.Beitragsgrundlage.beitragsgrundlage`). -/
theorem beitragsgrundlage_gdw (hbgTag tage : Nat) (e : Entgelt) :
    beitragsgrundlage hbgTag tage e = e.laufend ↔ e.laufend ≤ hbgTag * tage := by
  unfold beitragsgrundlage
  omega

/-- Über der Grenze ist die Beitragsgrundlage genau die Höchstbeitragsgrundlage mal Tage (verallgemeinert
    `ASVG.Beitragsgrundlage.ueber_hoechstgrundlage_gleich` auf jede Höchstbeitragsgrundlage und jede Tageszahl). -/
theorem beitragsgrundlage_ab_grenze (hbgTag tage : Nat) (e : Entgelt) (h : hbgTag * tage ≤ e.laufend) :
    beitragsgrundlage hbgTag tage e = hbgTag * tage := by
  unfold beitragsgrundlage
  omega

/-- Die Beitragsgrundlage wächst mit der Höchstbeitragsgrundlage und mit den Tagen der Beitragspflicht. -/
theorem beitragsgrundlage_monoton_hbg (h h' t t' : Nat) (e : Entgelt) (hh : h ≤ h') (ht : t ≤ t') :
    beitragsgrundlage h t e ≤ beitragsgrundlage h' t' e := by
  unfold beitragsgrundlage
  have := Nat.mul_le_mul hh ht
  omega

/-- Beispiel zu den drei Sätzen: 2026, 10 Tage, 4 000 Euro: Grenze 2 310 Euro (Beitragsgrundlage = Grenze); bei 30 Tagen 4 000 Euro
    (unter der Grenze 6 930 Euro, Beitragsgrundlage = Entgelt); mit der Höchstbeitragsgrundlage 2027 bei 1,000 (236 Euro) bei zehn Tagen
    2 360 Euro. -/
example :
    beitragsgrundlage hbgTag2026 10 ⟨400000, 0⟩ = 231000 ∧ beitragsgrundlage hbgTag2026 30 ⟨400000, 0⟩ = 400000 ∧
    beitragsgrundlage (100 * hbg2027Euro 1000) 10 ⟨400000, 0⟩ = 236000 := by decide

/-! ## Mehrere Beschäftigungen (§ 45 Abs 2 Satz 1, Lesart des Modells) -/

/-- Hilfssatz: Summenanfang einer `foldl`-Addition. -/
theorem foldl_add_anfang (a : Nat) (l : List Nat) : l.foldl (· + ·) a = a + l.foldl (· + ·) 0 := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, Nat.zero_add]
    rw [ih (a + x), ih x]
    omega

/-- Die Summe der Beitragsgrundlagen zerfällt: erste Beschäftigung plus Rest. -/
theorem summe_cons (h : Nat) (e : Entgelt) (es : List Entgelt) :
    summeBeitragsgrundlagen h (e :: es) = beitragsgrundlageMonat h e + summeBeitragsgrundlagen h es := by
  unfold summeBeitragsgrundlagen
  simp only [List.map_cons, List.foldl_cons, Nat.zero_add]
  rw [foldl_add_anfang]

/-- Die Summe der Beitragsgrundlagen ist höchstens die Zahl der Beschäftigungen mal 30 Tage mal Höchstbeitragsgrundlage. -/
theorem summe_hoechstens (h : Nat) (es : List Entgelt) :
    summeBeitragsgrundlagen h es ≤ es.length * (h * 30) := by
  induction es with
  | nil => simp [summeBeitragsgrundlagen]
  | cons e es ih =>
    rw [summe_cons]
    have : beitragsgrundlageMonat h e ≤ h * 30 := by
      unfold beitragsgrundlageMonat beitragsgrundlage; omega
    simp only [List.length_cons, Nat.succ_mul]
    omega

/-- Beispiel zu `summe_hoechstens`: Drei Beschäftigungen zu je 5 000 Euro 2026: 15 000 Euro (Grenze 3 mal 6 930 Euro = 20 790 Euro). -/
example :
    summeBeitragsgrundlagen hbgTag2026 [⟨500000, 0⟩, ⟨500000, 0⟩, ⟨500000, 0⟩] = 1500000 ∧ 1500000 ≤ 3 * (hbgTag2026 * 30) := by
  decide

/-- Wird ein Monatsentgelt auf zwei Beschäftigungen verteilt, ist die Summe der Beitragsgrundlagen nie kleiner als bei einer
    Beschäftigung mit dem gesamten Entgelt. -/
theorem zwei_jobs_nie_weniger (h a b : Nat) :
    beitragsgrundlageMonat h ⟨a + b, 0⟩ ≤ summeBeitragsgrundlagen h [⟨a, 0⟩, ⟨b, 0⟩] := by
  unfold summeBeitragsgrundlagen beitragsgrundlageMonat beitragsgrundlage
  simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil]
  omega

/-- Solange das gesamte Entgelt die Grenze nicht übersteigt, ändert die Verteilung auf zwei Beschäftigungen nichts. -/
theorem zwei_jobs_gleich_unter_grenze (h a b : Nat) (hg : a + b ≤ h * 30) :
    summeBeitragsgrundlagen h [⟨a, 0⟩, ⟨b, 0⟩] = beitragsgrundlageMonat h ⟨a + b, 0⟩ := by
  unfold summeBeitragsgrundlagen beitragsgrundlageMonat beitragsgrundlage
  simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil]
  omega

/-- Beispiel zu beiden Sätzen: 2026, 4 000 plus 2 000 Euro (zusammen unter 6 930 Euro): gleich; 5 000 plus 5 000 Euro: Summe
    10 000 Euro statt 6 930 Euro bei einer Beschäftigung. -/
example :
    summeBeitragsgrundlagen hbgTag2026 [⟨400000, 0⟩, ⟨200000, 0⟩] = beitragsgrundlageMonat hbgTag2026 ⟨600000, 0⟩ ∧
    summeBeitragsgrundlagen hbgTag2026 [⟨500000, 0⟩, ⟨500000, 0⟩] = 1000000 ∧
    beitragsgrundlageMonat hbgTag2026 ⟨1000000, 0⟩ = 693000 := by decide

/-! ## Beiträge -/

/-- Der Beitrag wächst mit der Beitragsgrundlage und mit dem Satz. -/
theorem beitrag_monoton (g g' bp bp' : Nat) (hg : g ≤ g') (hb : bp ≤ bp') : beitrag g bp ≤ beitrag g' bp' := by
  unfold beitrag
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul hg hb

/-- Der Beitrag eines Monatsentgelts ist nie höher als der Beitrag aus 30 mal der täglichen Höchstbeitragsgrundlage. -/
theorem beitrag_monat_hoechstens (h bp : Nat) (e : Entgelt) :
    beitrag (beitragsgrundlageMonat h e) bp ≤ beitrag (h * 30) bp := by
  apply beitrag_monoton _ _ _ _ _ (Nat.le_refl _)
  unfold beitragsgrundlageMonat beitragsgrundlage
  omega

/-- Ab dem Entgelt `h * 30` ist der Beitrag genau der Höchstbeitrag (also bei jedem höheren Entgelt gleich hoch). -/
theorem beitrag_ab_grenze_gleich (h bp : Nat) (e : Entgelt) (hg : h * 30 ≤ e.laufend) :
    beitrag (beitragsgrundlageMonat h e) bp = beitrag (h * 30) bp := by
  unfold beitragsgrundlageMonat
  rw [beitragsgrundlage_ab_grenze h 30 e (by omega)]

/-- Der Höchstbeitrag der Pensionsversicherung eines Monats 2026: 710,32 Euro für die versicherte Person (10,25 % von 6 930 Euro,
    abgerundet), 869,71 Euro für den Dienstgeber (12,55 %), 1 580,04 Euro gesamt (22,8 %). Beispiel: Ein Monatsentgelt von 8 000 Euro
    ergibt dasselbe wie eines von 6 930 Euro. -/
theorem hoechstbeitrag_pv_2026 :
    beitrag (hbgTag2026 * 30) pvDn = 71032 ∧ beitrag (hbgTag2026 * 30) pvDg = 86971 ∧
    beitrag (hbgTag2026 * 30) pvGesamt = 158004 ∧
    beitrag (beitragsgrundlageMonat hbgTag2026 ⟨800000, 0⟩) pvDn = 71032 ∧
    beitrag (beitragsgrundlageMonat hbgTag2026 ⟨693000, 0⟩) pvDn = 71032 ∧
    beitrag (beitragsgrundlageMonat hbgTag2026 ⟨692900, 0⟩) pvDn < 71032 := by
  decide

/-- Die abgerundeten Teile von versicherter Person und Dienstgeber bleiben je Versicherungszweig um höchstens einen Cent hinter dem
    abgerundeten Gesamtbeitrag zurück. -/
theorem rundung_hoechstens_ein_cent (g : Nat) :
    beitrag g kvGesamt ≤ beitrag g kvDn + beitrag g kvDg + 1 ∧
    beitrag g pvGesamt ≤ beitrag g pvDn + beitrag g pvDg + 1 := by
  unfold beitrag kvGesamt kvDn kvDg pvGesamt pvDn pvDg
  omega

/-- Beispiel zu `rundung_hoechstens_ein_cent`: Bei 1 Euro fehlt in der Krankenversicherung ein Cent, bei 100 Euro keiner. -/
example : beitrag 100 kvGesamt = beitrag 100 kvDn + beitrag 100 kvDg + 1 ∧
    beitrag 10000 kvGesamt = beitrag 10000 kvDn + beitrag 10000 kvDg := by decide

end AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen
