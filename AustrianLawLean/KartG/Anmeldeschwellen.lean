import AustrianLawLean.KartG.Zusammenschluss

/-!
# Kartellgesetz 2005: Anmeldepflicht und Umsatzberechnung (§§ 9, 22 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 9 (`NOR40277132`, in dieser Fassung seit
24. April 2026) und § 22 (`NOR40065807`). Vor dem 24. April 2026 galt § 9 in der Fassung `NOR40236031`: Abs 1, 2 und 4 lauteten gleich,
Abs 3 hatte den zweiten Satz (einseitige Medienzusammenschlüsse) nicht. Eine Abfrage mit `--datum 2028-01-01` liefert für § 9 und § 22 die
Dokumentnummern der geltenden Fassung; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 9 Abs 1 KartG:** „Zusammenschlüsse bedürfen der Anmeldung bei der Bundeswettbewerbsbehörde, wenn die beteiligten Unternehmen im
  letzten Geschäftsjahr vor dem Zusammenschluss die folgenden Umsatzerlöse erzielten: 1. weltweit insgesamt mehr als 300 Millionen Euro,
  2. im Inland insgesamt mehr als 30 Millionen Euro, davon mindestens zwei Unternehmen jeweils mehr als eine Million Euro, und
  3. mindestens zwei Unternehmen weltweit jeweils mehr als fünf Millionen Euro.“
* **§ 9 Abs 2 KartG:** „Ausgenommen von Abs. 1 sind Zusammenschlüsse, wenn die beteiligten Unternehmen im letzten Geschäftsjahr vor dem
  Zusammenschluss die folgenden Umsatzerlöse erzielten: 1. nur eines der beteiligten Unternehmen im Inland mehr als fünf Millionen Euro und
  2. die übrigen beteiligten Unternehmen weltweit insgesamt nicht mehr als 30 Millionen Euro.“
* **§ 9 Abs 3 KartG:** „Bei der Anwendung der Abs. 1 Z 1 und 2 sowie des Abs. 2 Z 2 auf Medienzusammenschlüsse nach § 8 Abs. 1 bis 3 sind
  die Umsatzerlöse von Medienunternehmen und Mediendiensten mit 200, die Umsatzerlöse von Medienhilfsunternehmen mit 20 zu multiplizieren.
  Bei einseitigen Medienzusammenschlüssen gemäß § 8 Abs. 4 sind die Umsatzerlöse des beteiligten Mediendiensteanbieters oder Anbieters
  einer beteiligten Online-Plattform, die Zugang zu Medieninhalten bietet, nicht zu multiplizieren.“
* **§ 9 Abs 4 KartG:** „Zusammenschlüsse, auf die Abs. 1 nicht anwendbar ist, bedürfen auch der Anmeldung bei der Bundeswettbewerbsbehörde,
  wenn 1. die beteiligten Unternehmen im letzten Geschäftsjahr vor dem Zusammenschluss Umsatzerlöse von weltweit insgesamt mehr als 300
  Millionen Euro erzielten, 2. die beteiligten Unternehmen im letzten Geschäftsjahr vor dem Zusammenschluss im Inland Umsatzerlöse von
  insgesamt mehr als 15 Millionen Euro erzielten, 3. der Wert der Gegenleistung für den Zusammenschluss mehr als 200 Millionen Euro beträgt
  und 4. das zu erwerbende Unternehmen in erheblichem Umfang im Inland tätig ist.“
* **§ 22 KartG:** „Bei der Anwendung dieses Bundesgesetzes sind Umsatzerlöse nach den folgenden Grundsätzen zu berechnen: 1. Unternehmen, die
  in der im § 7 beschriebenen Form miteinander verbunden sind, gelten als ein einziges Unternehmen; Umsätze aus Lieferungen und Leistungen
  zwischen diesen Unternehmen (Innenumsätze) sind in die Berechnung nicht einzubeziehen; 2. bei Kreditinstituten tritt an die Stelle der
  Umsatzerlöse die Summe der folgenden Ertragsposten: a) Zinserträge und ähnliche Erträge, b) Erträge aus Aktien, anderen Anteilsrechten und
  nicht festverzinslichen Wertpapieren, Erträge aus Beteiligungen und Erträge aus Anteilen an verbundenen Unternehmen, c) Provisionserträge,
  d) Nettoerträge aus Finanzgeschäften und e) sonstige betriebliche Erträge; 3. bei Versicherungsunternehmungen treten an die Stelle der
  Umsatzerlöse die Prämieneinnahmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §9" --gericht Justiz --text` (sieben Rechtssätze). Wörtlich:
* **OGH RS0135347** (zu § 9 Abs 4 Z 4 KartG 2005): »Die Inlandstätigkeit ist anhand der marktbezogenen Tätigkeit zu messen. Es sind nur
  Tätigkeiten relevant, die sich auf die Marktstruktur auswirken können.«
* **OGH RS0135348:** »Für die Erheblichkeitsschwelle genügen Inlandsaktivitäten relativ geringen Umfangs.« Das Modell nimmt das
  „erhebliche“ Tätigsein im Inland als Eingabe (inlandErheblich).
* **OGH RS0135346:** »Ungeachtet des Schwerpunkts auf digitale Bereiche ist der Tatbestand des § 9 Abs 4 KartG auf alle Wirtschaftsbereiche
  anwendbar.«
* **OGH RS0128932:** »Welche Unternehmen als Normadressaten des § 9 KartG anzusehen sind, hängt von dem jeweiligen Zusammenschlusstatbestand
  und vom Normzweck ab.« Und **RS0128934:** »Bei der Gründung eines Gemeinschaftsunternehmens gelten alle Gründer als Beteiligte, nicht aber das
  Gemeinschaftsunternehmen, besteht dieses doch noch nicht und erzielt auch noch keinen Umsatz.« Wer „beteiligt“ ist, bestimmt der
  Aufrufer (die Liste `Beteiligter`).

## Modellannahmen

* Beträge in Cent (300 Millionen Euro sind 30 000 000 000 Cent). Die Umsatzerlöse sind die des letzten Geschäftsjahrs vor dem
  Zusammenschluss und stehen für jeden Beteiligten fertig als **Konzernumsatz** (`konzernumsatz`: § 22 Z 1, ohne Innenumsätze) und
  nach der Branche (§ 22 Z 2 und 3: `umsatzNachBranche`) in der Liste.
* Der Faktor des § 9 Abs 3 (200 für Medienunternehmen und Mediendienste, 20 für Medienhilfsunternehmen) gilt nach dem Wortlaut „bei der
  Anwendung der Abs. 1 Z 1 und 2 sowie des Abs. 2 Z 2“. Das Modell wendet ihn an auf: die weltweite Summe (Abs 1 Z 1), die Inlandssumme
  samt der Prüfung „davon mindestens zwei Unternehmen jeweils mehr als eine Million Euro“ (Abs 1 Z 2; Lesart, dass der Nachsatz zur Z 2
  gehört) und die weltweite Summe der übrigen Unternehmen (Abs 2 Z 2). **Nicht** vervielfacht werden Abs 1 Z 3 (zwei Unternehmen je mehr als
  fünf Millionen Euro weltweit), Abs 2 Z 1 (nur eines mit mehr als fünf Millionen Euro im Inland) und Abs 4.
* Bei einseitigen Medienzusammenschlüssen (§ 8 Abs 4) wird nicht vervielfacht (Abs 3 Satz 2). Für die Art der Zusammenschlüsse siehe
  `Zusammenschluss.klassifiziere`.
* § 9 Abs 4 gilt für Zusammenschlüsse, „auf die Abs. 1 nicht anwendbar ist“. Das Modell liest das so, dass auch ein nach Abs 2 von Abs 1
  ausgenommener Zusammenschluss darunter fällt (Lesart; der Wortlaut „Ausgenommen von Abs. 1 sind“ spricht dafür, entschieden ist es im Modell
  nicht). **Beleg (Leitlinie, keine Entscheidung):** Der Leitfaden Transaktionswert-Schwellen für die Anmeldepflicht von Zusammenschlussvorhaben (§ 35 Abs. 1a GWB und § 9 Abs. 4 KartG), Jänner 2022
  (Bundeskartellamt und Bundeswettbewerbsbehörde), sagt in Rz 7: „Die Schwellen des § 35 Abs. 1a GWB und des § 9 Abs. 4 KartG sind subsidiär zu den umsatzbasierten Kriterien des § 35 Abs. 1 GWB und
  § 9 Abs. 1 bis 3 KartG anzuwenden. An der Anwendungspraxis der letztgenannten Kriterien ändern die Schwellen des § 35 Abs. 1a GWB und des § 9 Abs. 4 KartG nichts.“ Der Leitfaden bindet weder die Gerichte noch den
  Bundeskartellanwalt (Fußnote 1: „In Österreich kann er auch die Amtspartei Bundeskartellanwalt nicht binden.“); er stützt nur die Modellannahme, dass Abs 4 hinter Abs 1 bis 3 zurücktritt und sonst greift. (Ein Hinweis vom August 2025 im
  Leitfaden betrifft die deutsche Schwelle nach dem Beschluss des Bundesgerichtshofs vom 17. 6. 2025, KVR 77/22.) Der Wert der Gegenleistung steht in Cent in der Eingabe. Auch der Wert 200 Millionen Euro genau genügt nicht („mehr als“).
* Dass ein Zusammenschluss im Sinn des § 7 vorliegt, ist die erste Eingabe von `anmeldepflicht`.

## Befunde

* Medienunternehmen zählen nach Abs 3 für die weltweite und die Inlandssumme 200-fach, aber die Mindestumsätze je Unternehmen in Abs 1 Z 3 (fünf
  Millionen Euro weltweit) bleiben ungemildert: Zwei kleine Zeitungen mit je 2 Millionen Euro Umsatz sind trotz Faktor 200 nicht anmeldepflichtig
  nach Abs 1 (`medien_z3_nicht_vervielfacht`).
* Der Faktor 200 hilft: Dieselben zwei Beteiligten mit je 6 Millionen Euro weltweit sind als Medienunternehmen anmeldepflichtig, als gewöhnliche
  Unternehmen nicht (`medien_faktor_beispiel`).
* Die Anmeldung nach Abs 4 (Transaktionswert) kommt nur in Betracht, wenn Abs 1 nicht gilt (`abs4_nur_ohne_abs1`); sie ist monoton im Wert der
  Gegenleistung (`abs4_monoton_gegenleistung`).
* Die Ausnahme des Abs 2 braucht genau ein Unternehmen über 5 Millionen Euro im Inland; haben zwei mehr, gilt die Anmeldepflicht (soweit die
  Schwellen des Abs 1 erreicht sind, `ausnahme_beispiele`).
* **Ausgewiesen:** `abs4_nur_ohne_abs1` und `ohne_zusammenschluss_keine_pflicht` entfalten die Reihenfolge in `anmeldepflicht`; die Aussage, dass Abs 4 nur ohne Abs 1 gilt, steht im Wortlaut. Inhalt haben die Schwellen und der Faktor
  (`schwellen_beispiele`, `ausnahme_beispiele`, `medien_faktor_beispiel`, `medien_z3_nicht_vervielfacht`) und die Monotonie `abs4_monoton_gegenleistung`.

## Nicht modelliert

* @nicht-modelliert 20004174/p22/t1: Einleitungssatz.
* Wer „beteiligtes Unternehmen“ ist (RS0128932, RS0128934), die Berücksichtigung von Umsätzen verbundener Unternehmen im Einzelnen, die Verordnung
  nach § 18 (Faktoren für bestimmte Märkte: siehe `KartG.Geltung`), Umrechnung von Währungen, Umsätze im Geschäftsjahr nach Rumpfgeschäftsjahren, die Anmeldung selbst
  (siehe `KartG.Pruefverfahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 22 KartG, OGH RS0135346, RS0135347, RS0135348, RS0128932, RS0128934 | `abs4_nur_ohne_abs1`, `abs4_monoton_gegenleistung`, `ohne_zusammenschluss_keine_pflicht`, `schwellen_beispiele`, `ausnahme_beispiele`, `medien_z3_nicht_vervielfacht`

namespace AustrianLawLean.KartG.Anmeldeschwellen

open Zusammenschluss

/-- Ein Beteiligter am Zusammenschluss mit seinen Umsatzerlösen im letzten Geschäftsjahr vor dem Zusammenschluss (Cent, nach § 22 berechnet). -/
structure Beteiligter where
  /-- Weltweite Umsatzerlöse in Cent. -/
  weltweitCent : Nat
  /-- Umsatzerlöse im Inland in Cent. -/
  inlandCent : Nat
  /-- Art für den Faktor des § 9 Abs 3 (Medienunternehmen, Medienhilfsunternehmen oder keine). -/
  art : MedienArt := .keine
  deriving DecidableEq, Repr

/-- § 22 Z 1 KartG: Ein Mitglied eines Konzerns (verbundene Unternehmen gelten als ein einziges). -/
structure Konzernmitglied where
  /-- Umsatzerlöse weltweit in Cent. -/
  weltweitCent : Nat
  /-- Umsatzerlöse im Inland in Cent. -/
  inlandCent : Nat
  /-- Davon Innenumsätze (Lieferungen und Leistungen an andere Mitglieder des Konzerns) weltweit in Cent. -/
  innenWeltweitCent : Nat := 0
  /-- Davon Innenumsätze im Inland in Cent. -/
  innenInlandCent : Nat := 0
  deriving DecidableEq, Repr

/-- § 22 Z 1 KartG: Der Konzern als ein einziges Unternehmen: Summe der Umsatzerlöse aller Mitglieder ohne die Innenumsätze (weltweit, Inland).
    * @key 20004174/p22/z1 -/def konzernumsatz (ms : List Konzernmitglied) : Nat × Nat :=
  ((ms.map fun m => m.weltweitCent - m.innenWeltweitCent).sum,
   (ms.map fun m => m.inlandCent - m.innenInlandCent).sum)

/-- § 22 Z 2 und 3 KartG: Die Branche, nach der sich bestimmt, was „Umsatzerlös“ ist. -/
inductive Branche where
  /-- Sonstiges Unternehmen: Umsatzerlöse. -/
  | sonstige
  /-- Kreditinstitut: Summe der Ertragsposten a) bis e). -/
  | kreditinstitut
  /-- Versicherungsunternehmen: Prämieneinnahmen. -/
  | versicherung
  deriving DecidableEq, Repr

/-- Die Posten, aus denen sich der Umsatz nach der Branche zusammensetzt (Cent). -/
structure Posten where
  /-- Umsatzerlöse. -/
  umsatz : Nat := 0
  /-- Zinserträge und ähnliche Erträge (§ 22 Z 2 lit a). -/
  zinsertraege : Nat := 0
  /-- Erträge aus Aktien, Anteilsrechten, nicht festverzinslichen Wertpapieren, Beteiligungen und verbundenen Unternehmen (lit b). -/
  ertraegeAnteile : Nat := 0
  /-- Provisionserträge (lit c). -/
  provisionen : Nat := 0
  /-- Nettoerträge aus Finanzgeschäften (lit d). -/
  nettoFinanz : Nat := 0
  /-- Sonstige betriebliche Erträge (lit e). -/
  sonstigeBetrieblich : Nat := 0
  /-- Prämieneinnahmen (Z 3). -/
  praemien : Nat := 0
  deriving DecidableEq, Repr

/-- § 22 Z 2 und 3 KartG: Der maßgebliche „Umsatzerlös“ nach der Branche.
    * @key 20004174/p22/z2, 20004174/p22/z3 -/def umsatzNachBranche (b : Branche) (p : Posten) : Nat :=
  match b with
  | .sonstige => p.umsatz
  | .kreditinstitut => p.zinsertraege + p.ertraegeAnteile + p.provisionen + p.nettoFinanz + p.sonstigeBetrieblich
  | .versicherung => p.praemien

/-- Eine Million Euro in Cent. -/
def millionen (n : Nat) : Nat := n * 100000000

/-- § 9 Abs 3 KartG: Der Faktor für die Umsatzerlöse eines Beteiligten: 200 für Medienunternehmen und Mediendienste, 20 für Medienhilfsunternehmen; bei
    Medienzusammenschlüssen nach § 8 Abs 1 bis 3. Sonst (kein Medienzusammenschluss, einseitiger Medienzusammenschluss) 1.
    * @key 20004174/p9/abs3 -/def faktor (z : Medienzusammenschluss) (b : Beteiligter) : Nat :=
  match z with
  | .abs1bis3 =>
    match b.art with
    | .medienunternehmen => 200
    | .medienhilfsunternehmen => 20
    | .keine => 1
  | _ => 1

/-- Weltweiter Umsatz des Beteiligten mit dem Faktor des Abs 3. -/
def weltweitF (z : Medienzusammenschluss) (b : Beteiligter) : Nat := faktor z b * b.weltweitCent

/-- Inlandsumsatz des Beteiligten mit dem Faktor des Abs 3. -/
def inlandF (z : Medienzusammenschluss) (b : Beteiligter) : Nat := faktor z b * b.inlandCent

/-- § 9 Abs 1 KartG: Die Umsatzschwellen. Z 1: weltweit insgesamt (mit Faktor) mehr als 300 Millionen Euro. Z 2: Inland insgesamt (mit Faktor) mehr als 30
    Millionen Euro, davon mindestens zwei Unternehmen (mit Faktor) jeweils mehr als eine Million Euro. Z 3: mindestens zwei Unternehmen weltweit (ohne Faktor)
    jeweils mehr als fünf Millionen Euro.
    * @key 20004174/p9/abs1 -/def abs1Schwellen (z : Medienzusammenschluss) (bs : List Beteiligter) : Bool :=
  decide (millionen 300 < (bs.map (weltweitF z)).sum) &&
  decide (millionen 30 < (bs.map (inlandF z)).sum) &&
  decide (2 ≤ (bs.filter fun b => millionen 1 < inlandF z b).length) &&
  decide (2 ≤ (bs.filter fun b => millionen 5 < b.weltweitCent).length)

/-- § 9 Abs 2 KartG: Die Ausnahme von Abs 1. Z 1: nur eines der Unternehmen hat im Inland (ohne Faktor) mehr als fünf Millionen Euro. Z 2: die übrigen haben weltweit
    (mit Faktor) zusammen nicht mehr als 30 Millionen Euro.
    * @key 20004174/p9/abs2 -/def abs2Ausnahme (z : Medienzusammenschluss) (bs : List Beteiligter) : Bool :=
  decide ((bs.filter fun b => millionen 5 < b.inlandCent).length = 1) &&
  decide (((bs.filter fun b => !decide (millionen 5 < b.inlandCent)).map (weltweitF z)).sum ≤ millionen 30)

/-- § 9 Abs 1 und 2 KartG: Abs 1 ist anwendbar, wenn die Schwellen erreicht sind und die Ausnahme des Abs 2 nicht greift. -/
def abs1Anwendbar (z : Medienzusammenschluss) (bs : List Beteiligter) : Bool :=
  abs1Schwellen z bs && !abs2Ausnahme z bs

/-- § 9 Abs 4 KartG: Anmeldepflicht nach dem Wert der Gegenleistung (ohne Faktor). Voraussetzungen Z 1 bis 4, wenn Abs 1 nicht anwendbar ist.
    * @key 20004174/p9/abs4 -/def abs4Schwellen (bs : List Beteiligter) (gegenleistungCent : Nat) (inlandErheblich : Bool) : Bool :=
  decide (millionen 300 < (bs.map Beteiligter.weltweitCent).sum) &&
  decide (millionen 15 < (bs.map Beteiligter.inlandCent).sum) &&
  decide (millionen 200 < gegenleistungCent) && inlandErheblich

/-- Die Anmeldepflicht nach § 9 KartG. -/
inductive Anmeldepflicht where
  /-- Keine Anmeldepflicht (kein Zusammenschluss oder keine Schwelle erreicht). -/
  | keine
  /-- Anmeldepflicht nach den Umsatzschwellen des Abs 1 (und ohne die Ausnahme des Abs 2). -/
  | umsatzschwellen
  /-- Anmeldepflicht nach Abs 4 (Wert der Gegenleistung), weil Abs 1 nicht anwendbar ist. -/
  | transaktionswert
  deriving DecidableEq, Repr

/-- § 9 KartG: Anmeldepflicht eines Zusammenschlusses (`zs`: Zusammenschluss nach § 7). Abs 1 geht vor; nur wenn Abs 1 nicht anwendbar ist, greift Abs 4. -/
def anmeldepflicht (zs : Bool) (z : Medienzusammenschluss) (bs : List Beteiligter) (gegenleistungCent : Nat)
    (inlandErheblich : Bool) : Anmeldepflicht :=
  if !zs then .keine
  else if abs1Anwendbar z bs then .umsatzschwellen
  else if abs4Schwellen bs gegenleistungCent inlandErheblich then .transaktionswert
  else .keine

/-- Abs 4 setzt voraus, dass Abs 1 nicht anwendbar ist: Wer nach Abs 4 anmelden muss, erfüllt Abs 1 nicht (und umgekehrt kommt Abs 4 nur für die übrigen Fälle
    in Betracht). -/
theorem abs4_nur_ohne_abs1 (zs : Bool) (z : Medienzusammenschluss) (bs : List Beteiligter) (g : Nat) (e : Bool)
    (h : anmeldepflicht zs z bs g e = .transaktionswert) : abs1Anwendbar z bs = false := by
  unfold anmeldepflicht at h
  by_cases h1 : abs1Anwendbar z bs = true
  · cases zs <;> simp [h1] at h
  · simpa using h1

/-- Je höher die Gegenleistung, desto eher die Anmeldepflicht nach Abs 4: Steigt der Wert (bei sonst gleichen Eingaben), bleibt die Pflicht nach Abs 4 bestehen. -/
theorem abs4_monoton_gegenleistung (bs : List Beteiligter) (g g' : Nat) (e : Bool) (h : g ≤ g')
    (hs : abs4Schwellen bs g e = true) : abs4Schwellen bs g' e = true := by
  simp only [abs4Schwellen, Bool.and_eq_true, decide_eq_true_eq] at hs ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hs
  exact ⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩

/-- Ohne Zusammenschluss im Sinn des § 7 gibt es keine Anmeldepflicht, wie hoch die Umsätze auch sind. -/
theorem ohne_zusammenschluss_keine_pflicht (z : Medienzusammenschluss) (bs : List Beteiligter) (g : Nat) (e : Bool) :
    anmeldepflicht false z bs g e = .keine := by
  simp [anmeldepflicht]

/-- Zwei Unternehmen mit je 200 Millionen Euro weltweit und 20 Millionen Euro im Inland. -/
def grosseBeteiligte : List Beteiligter :=
  [⟨millionen 200, millionen 20, .keine⟩, ⟨millionen 200, millionen 20, .keine⟩]

/-- Beispiele zu Abs 1 und 2 (Beträge in Cent mit `millionen`): Zwei Beteiligte mit je 200 Millionen weltweit und 20 Millionen im Inland: Abs 1 gilt. Zusammen nur 300 Millionen weltweit
    reichen nicht („mehr als“); 301 Millionen und 31 Millionen reichen nicht, wenn nur ein Beteiligter mehr als eine Million im Inland hat; 29 und 1 Million im Inland
    ergeben genau 30 Millionen, auch das reicht nicht. Die Ausnahme des Abs 2: Ein Beteiligter mit 40 Millionen im Inland und 400 Millionen weltweit, der andere mit 20 Millionen weltweit
    und 2 Millionen im Inland: Abs 2 nimmt aus. -/
theorem schwellen_beispiele :
    anmeldepflicht true .keiner grosseBeteiligte 0 false = .umsatzschwellen ∧
    abs1Schwellen .keiner [⟨millionen 150, millionen 20, .keine⟩, ⟨millionen 150, millionen 20, .keine⟩] = false ∧
    abs1Schwellen .keiner [⟨millionen 301, millionen 31, .keine⟩, ⟨millionen 0, millionen 0, .keine⟩] = false ∧
    abs1Schwellen .keiner [⟨millionen 200, millionen 29, .keine⟩, ⟨millionen 101, millionen 1, .keine⟩] = false ∧
    anmeldepflicht true .keiner [⟨millionen 400, millionen 40, .keine⟩, ⟨millionen 20, millionen 2, .keine⟩] 0 false = .keine := by
  decide

/-- Die Ausnahme des Abs 2: Hat nur ein Beteiligter mehr als 5 Millionen im Inland und die übrigen zusammen höchstens 30 Millionen weltweit, entfällt die Pflicht nach
    Abs 1 (hier 400 Millionen weltweit, 40 im Inland gegen 25 weltweit, 6 im Inland: es haben zwei mehr als 5 Millionen im Inland, also gilt die Ausnahme nicht
    und die Anmeldung ist nötig; mit 25 weltweit und 4 im Inland gilt die Ausnahme). -/
theorem ausnahme_beispiele :
    anmeldepflicht true .keiner [⟨millionen 400, millionen 40, .keine⟩, ⟨millionen 25, millionen 6, .keine⟩] 0 false = .umsatzschwellen ∧
    anmeldepflicht true .keiner [⟨millionen 400, millionen 40, .keine⟩, ⟨millionen 25, millionen 4, .keine⟩] 0 false = .keine ∧
    abs2Ausnahme .keiner [⟨millionen 400, millionen 40, .keine⟩, ⟨millionen 25, millionen 4, .keine⟩] = true ∧
    abs2Ausnahme .keiner [⟨millionen 400, millionen 40, .keine⟩, ⟨millionen 31, millionen 4, .keine⟩] = false := by
  decide

/-- Beispiele zu Abs 4: Ein kleines Start-up (2 Millionen Euro Umsatz, 1 Million im Inland) wird für 250 Millionen Euro von einem Konzern mit 400 Millionen
    weltweit und 20 Millionen im Inland erworben: Abs 1 greift nicht (im Inland nur 21 Millionen, nicht mehr als 30 Millionen), Abs 4 verlangt die Anmeldung, wenn das Start-up erheblich im Inland tätig ist, sonst nicht; 200 Millionen genau
    reichen nicht. -/
theorem abs4_beispiele :
    anmeldepflicht true .keiner [⟨millionen 400, millionen 20, .keine⟩, ⟨millionen 2, millionen 1, .keine⟩] (millionen 250) true = .transaktionswert ∧
    anmeldepflicht true .keiner [⟨millionen 400, millionen 20, .keine⟩, ⟨millionen 2, millionen 1, .keine⟩] (millionen 250) false = .keine ∧
    anmeldepflicht true .keiner [⟨millionen 400, millionen 20, .keine⟩, ⟨millionen 2, millionen 1, .keine⟩] (millionen 200) true = .keine := by
  decide

/-- Beispiele zum Faktor des Abs 3: Zwei Medienunternehmen mit je 6 Millionen Euro weltweit und 1,2 Millionen Euro im Inland sind anmeldepflichtig (Faktor 200); als
    gewöhnliche Unternehmen ohne Faktor nicht. Ein einseitiger Medienzusammenschluss wird nicht vervielfacht. -/
theorem medien_faktor_beispiel :
    anmeldepflicht true .abs1bis3 [⟨millionen 6, 120000000, .medienunternehmen⟩, ⟨millionen 6, 120000000, .medienunternehmen⟩] 0 false = .umsatzschwellen ∧
    anmeldepflicht true .keiner [⟨millionen 6, 120000000, .keine⟩, ⟨millionen 6, 120000000, .keine⟩] 0 false = .keine ∧
    anmeldepflicht true .einseitig [⟨millionen 6, 120000000, .medienunternehmen⟩, ⟨millionen 6, 120000000, .keine⟩] 0 false = .keine := by
  decide

/-- Der Faktor 200 hilft nicht über Abs 1 Z 3 hinweg: Zwei kleine Zeitungen mit je 2 Millionen Euro Umsatz weltweit und im Inland erreichen auch mit dem Faktor die
    Summen der Z 1 und Z 2, aber nicht Z 3 (zwei Unternehmen mit je mehr als fünf Millionen Euro weltweit, ohne Faktor). -/
theorem medien_z3_nicht_vervielfacht :
    abs1Schwellen .abs1bis3 [⟨millionen 2, millionen 2, .medienunternehmen⟩, ⟨millionen 2, millionen 2, .medienunternehmen⟩] = false ∧
    decide (millionen 300 < (([⟨millionen 2, millionen 2, .medienunternehmen⟩, ⟨millionen 2, millionen 2, .medienunternehmen⟩] : List Beteiligter).map
      (weltweitF .abs1bis3)).sum) = true := by
  decide

/-- Beispiele zu § 22 KartG: Ein Konzern aus zwei Gesellschaften mit je 100 Millionen weltweit, von denen 20 Millionen Innenumsätze sind, hat 180 Millionen. Ein Kreditinstitut zählt die Summe
    der Ertragsposten, ein Versicherer die Prämien. -/
theorem umsatz_beispiele :
    konzernumsatz [⟨millionen 100, millionen 10, millionen 20, 0⟩, ⟨millionen 100, millionen 10, 0, 0⟩] = (millionen 180, millionen 20) ∧
    umsatzNachBranche .kreditinstitut { zinsertraege := 5, ertraegeAnteile := 4, provisionen := 3, nettoFinanz := 2, sonstigeBetrieblich := 1, umsatz := 99 } = 15 ∧
    umsatzNachBranche .versicherung { praemien := 7, umsatz := 99 } = 7 ∧
    umsatzNachBranche .sonstige { praemien := 7, umsatz := 99 } = 99 := by
  decide

end AustrianLawLean.KartG.Anmeldeschwellen
