import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.AVRAG.Kuendigungsschutz15

/-!
# Landarbeitsgesetz 2021: Entgeltfortzahlung bei Krankheit, Unfall und persönlicher Verhinderung (§§ 23 bis 26, 28 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 23 (`NOR40232642`), § 24 (`NOR40232643`),
§ 25 (`NOR40232644`), § 26 (`NOR40232645`), § 27 (`NOR40232646`), § 28 (`NOR40255854`). Alle fünf lauten in der Fassung vom 1. Jänner 2027 gleich; eine
kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz, es gibt keine Landes-Ausführungsgesetze zu modellieren
(Begründung im Dateikopf von `LAG.Arbeitszeit`).

Zitate:
* **§ 23 Abs 1 LAG:** „Ist eine Arbeitnehmerin bzw. ein Arbeitnehmer nach Antritt des Arbeitsverhältnisses durch Krankheit oder Unglücksfall
  an der Leistung der Arbeit verhindert, ohne die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt zu haben, so
  behält sie bzw. er den Anspruch auf das Entgelt bis zur Dauer von sechs Wochen. Der Anspruch auf das Entgelt beträgt, wenn das
  Arbeitsverhältnis ein Jahr gedauert hat, jedenfalls acht Wochen; es erhöht sich auf die Dauer von zehn Wochen, wenn es 15 Jahre, und
  auf zwölf Wochen, wenn es 25 Jahre ununterbrochen gedauert hat. Durch je weitere vier Wochen behält die Arbeitnehmerin bzw. der
  Arbeitnehmer den Anspruch auf das halbe Entgelt.“
* **§ 23 Abs 3 LAG:** „Für die Bemessung der Dauer des Anspruches gemäß Abs. 1 und 5 sind Dienstzeiten bei derselben Arbeitgeberin bzw. bei
  demselben Arbeitgeber, die keine längeren Unterbrechungen als jeweils 60 Tage aufweisen, zusammenzurechnen. Diese Zusammenrechnung
  unterbleibt jedoch, wenn die Unterbrechung durch eine Kündigung des Arbeitsverhältnisses seitens der Arbeitnehmerin bzw. des
  Arbeitnehmers oder einen Austritt ohne wichtigen Grund oder eine von der Arbeitnehmerin bzw. vom Arbeitnehmer verschuldete Entlassung
  eingetreten ist.“
* **§ 23 Abs 4 LAG:** „Bei wiederholter Arbeitsverhinderung durch Krankheit (Unglücksfall) innerhalb eines Arbeitsjahres besteht ein Anspruch
  auf Fortzahlung des Entgelts nur insoweit, als die Dauer des Anspruches gemäß Abs. 1 noch nicht erschöpft ist.“
* **§ 23 Abs 5 LAG** (Satz 1 und 2): „Wird eine Arbeitnehmerin bzw. ein Arbeitnehmer durch Arbeitsunfall oder Berufskrankheit im Sinne der
  Vorschriften über die gesetzliche Unfallversicherung an der Leistung der Arbeit verhindert, ohne die Verhinderung vorsätzlich oder durch
  grobe Fahrlässigkeit herbeigeführt zu haben, so behält sie bzw. er den Anspruch auf das Entgelt ohne Rücksicht auf andere Zeiten einer
  Arbeitsverhinderung bis zur Dauer von acht Wochen. Der Anspruch auf das Entgelt erhöht sich auf die Dauer von zehn Wochen, wenn das
  Arbeitsverhältnis 15 Jahre ununterbrochen gedauert hat.“
* **§ 24 Abs 3 LAG:** „Als regelmäßiges Entgelt im Sinne des Abs. 2 gilt das Entgelt, das der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt
  hätte, wenn keine Arbeitsverhinderung eingetreten wäre.“
* **§ 24 Abs 4 LAG:** „Sind im Entgelt Naturalbezüge enthalten, so sind sie mit den für die Sozialversicherung geltenden Bewertungssätzen in
  Geld abzulösen, wenn sie während der Arbeitsverhinderung nicht gewährt oder nicht in Anspruch genommen werden.“
* **§ 24 Abs 5 LAG:** „Bei Akkord-, Stück- oder Gedinglöhnen, akkordähnlichen oder sonstigen leistungsbezogenen Prämien oder Entgelten
  bemisst sich das fortzuzahlende Entgelt nach dem Durchschnitt der letzten 13 voll gearbeiteten Wochen unter Ausscheidung nur
  ausnahmsweise geleisteter Arbeiten.“
* **§ 25 Abs 4 LAG:** „Kommt die Arbeitnehmerin bzw. der Arbeitnehmer einer Verpflichtung nach Abs. 1 oder 3 nicht nach, so verliert sie bzw.
  er für die Dauer der Säumnis den Anspruch auf Entgelt.“
* **§ 26 LAG:** „Wird die Arbeitnehmerin bzw. der Arbeitnehmer während einer Arbeitsverhinderung gemäß § 23 gekündigt, ohne wichtigen Grund
  vorzeitig entlassen oder trifft die Arbeitgeberin bzw. den Arbeitgeber ein Verschulden an dem vorzeitigen Austritt der Arbeitnehmerin bzw.
  des Arbeitnehmers, so bleibt der Anspruch auf Fortzahlung des Entgelts für die nach diesem Bundesgesetz vorgesehene Dauer bestehen,
  wenngleich das Arbeitsverhältnis früher endet. Der Anspruch auf Entgeltfortzahlung bleibt auch bestehen, wenn das Arbeitsverhältnis
  während einer Arbeitsverhinderung gemäß § 23 Abs. 1, 4 und 5 oder im Hinblick auf eine Arbeitsverhinderung gemäß § 23 Abs. 1, 4 und 5
  einvernehmlich beendet wird.“
* **§ 28 Abs 1 LAG:** „Arbeitnehmerinnen und Arbeitnehmer behalten ferner den Anspruch auf das Entgelt für die tatsächliche Dauer der
  Arbeitsverhinderung, jedoch höchstens auf die Dauer von einer Woche, wenn sie durch andere wichtige, ihre Person betreffende Gründe ohne
  ihr Verschulden an der Dienstleistung verhindert sind.“
* **§ 28 Abs 3 LAG** (Auszug): „Wichtige Gründe der Dienstverhinderung sind insbesondere: 1. schwere Erkrankung oder Todesfall von nahen
  Angehörigen […] 3. eigene Hochzeit oder Begründung einer eingetragenen Partnerschaft, […] 7. ärztliche oder zahnärztliche Behandlung,
  […] 9. Wohnungswechsel, […] 11. Ausübung des Wahlrechtes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG" --gericht Justiz --text` (20 Treffer) und `"LAG 2021 §23"` (0 Treffer). Die Treffer betreffen das
LAG 1984 und die früheren Landarbeitsordnungen; keiner betrifft die Entgeltfortzahlung nach § 23 LAG 2021 (OGH RS0038494 zu „LAG §30“ betrifft den
Verdienst nach einem Mantelvertrag für Forstarbeiter und wird hier nicht verwendet). Die Rechtsprechung des OGH zum EFZG (etwa RS0111429 zum Beginn
des neuen Arbeitsjahres) steht im Modul `EFZG.Krankenstand` und wird auf das LAG **nicht** übertragen; ob sie dort gilt, ist offen (Analogie, nicht
modelliert).

## Befunde

* **Die Dauer ist dieselbe wie im EFZG (`dauer_wie_efzg`, `anspruch_wie_efzg`):** Für alle Dienstjahre und Wochen stimmt der Anspruch des LAG mit dem
  des EFZG im Modell überein; auch die Rechtsfolgen der Beendigung (`beendigung_wie_efzg`). Der Wortlaut ist unterschiedlich formuliert, das
  Modell findet keinen Unterschied in der Rechtsfolge.
* **Kein Anspruch ohne Meldung (`saeumnis_verkuerzt`):** Für die Dauer der Säumnis entfällt der Anspruch, nie mehr als die Krankenstandstage.
* **Persönliche Verhinderung (`persoenlich_grenze`):** Höchstens eine Woche, und nur für die tatsächliche Dauer; bei einer Fünftagewoche sind es
  fünf Arbeitstage, ein sechster Tag Hochzeit wird nicht mehr bezahlt.
* **Der Katalog des § 28 Abs 3 ist nicht abschließend (`katalog_ist_nicht_abschliessend`):** „insbesondere“; was nicht im Katalog steht, kann
  trotzdem ein wichtiger Grund sein.

## Annahmen und Lesarten

1. Dienstjahre sind vollendete Dienstjahre nach der Zusammenrechnung des § 23 Abs 3 (`zusammenrechnung`); „ein Jahr gedauert“ wird als mindestens
   ein vollendetes Dienstjahr gelesen.
2. Die „Dauer des Anspruches gemäß Abs. 1“ in Abs 4 umfasst voll und halb bezahlte Wochen zusammen (**Lesart**, wie im Modul `EFZG.Krankenstand`).
3. Der Anspruch auf das halbe Entgelt (Abs 1 Satz 3) steht im Wortlaut bei Abs 1 und nicht bei Abs 5; das Modell setzt ihn nur für Krankheit und
   Unglücksfall an (`halbeWochen`), nicht für Arbeitsunfall und Berufskrankheit (offen, wie im Modul `EFZG.Krankenstand`).
4. Das halbe Entgelt wird in Cent abgerundet (höchstens ein Cent unter der Hälfte); der Durchschnitt der 13 Wochen nach Abs 5 ebenso (das Gesetz
   regelt keine Rundung).
5. Ob eine Person „wichtige, ihre Person betreffende Gründe“ hat und ob die Verhinderung „ohne ihr Verschulden“ eintrat, ist ein unbestimmter Rechtsbegriff
   und geht als Bool ein.

## Nicht modelliert

* `@nicht-modelliert 20011524/p24/abs1: Entgelt nach Zeiträumen darf nicht gemindert werden, ohne Rechengröße`
* `@nicht-modelliert 20011524/p24/abs2: sonst das regelmäßige Entgelt (Eingabe)`
* `@nicht-modelliert 20011524/p24/abs3: Begriff des regelmäßigen Entgelts, Eingabe`
* `@nicht-modelliert 20011524/p24/abs6: Kollektivvertrag kann Begriff und Berechnung abweichend regeln (Inhalt des Kollektivvertrags)`
* `@nicht-modelliert 20011524/p25/abs1: Mitteilung und Bestätigung; nur die Säumnistage gehen ein (Abs 4)`
* `@nicht-modelliert 20011524/p25/abs2: Verständigung durch den Krankenversicherungsträger, ohne Rechtsfolge hier`
* `@nicht-modelliert 20011524/p25/abs3: Bescheinigung vor dem Antritt eines Aufenthalts; Folge der Säumnis über Abs 4`
* `@nicht-modelliert 20011524/p27: günstigere Regeln bleiben, Inhalt der Vereinbarungen`
* `@nicht-modelliert 20011524/p28/abs2: abweichende Kollektivverträge (Inhalt)`
* `@nicht-modelliert 20011524/p28/abs5/satz2: § 354 Abs 8 gilt sinngemäß (nicht Teil dieses Pakets)`
* `@nicht-modelliert 20011524/p28/abs5/satz3: Pflicht zur Ausstellung; die Fristen stehen in Satz 4 und 5`
* `@nicht-modelliert 20011524/p28/abs5/satz6: fehlende Begründung berührt die Wirksamkeit nicht, ohne Eingabe`
* `@nicht-modelliert 20011524/p23/abs5/satz4: gleichzeitige Beschäftigung bei mehreren Arbeitgebern; die Eingaben führen nur ein Arbeitsverhältnis`
* `@nicht-modelliert 20011524/p23/abs5/satz5: Anspruch gegen die anderen Arbeitgeber nach Abs 1, ebenso`
* Mehrere Arbeitgeber, die Anwendung auf freie Dienstnehmerinnen und Dienstnehmer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 26, 28 LAG (Entgeltfortzahlung bei Krankheit, Unfall, persönlicher Verhinderung) | `anspruch_nimmt_nicht_zu`, `volleWochenKrankheit_monoton`, `halb_hoechstens_ein_cent_unter_haelfte`, `beendigung_ausgaenge`, `katalog_ist_nicht_abschliessend`

namespace AustrianLawLean.LAG.Entgeltfortzahlung

open EFZG.Krankenstand (Ursache Krankenstand Anspruch Beendigung Fortzahlung)

/-- § 23 Abs 1 LAG: Wochen mit vollem Entgelt bei Krankheit oder Unglücksfall: sechs, nach einem Jahr acht, nach 15 Jahren zehn, nach 25 Jahren
    zwölf.
    @key 20011524/p23/abs1/satz1
    @key 20011524/p23/abs1/satz2 -/
def volleWochenKrankheit (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 12 else if 15 ≤ dienstjahre then 10 else if 1 ≤ dienstjahre then 8 else 6

/-- § 23 Abs 5 LAG: Wochen mit vollem Entgelt bei Arbeitsunfall oder Berufskrankheit: acht, nach 15 Jahren zehn.
    @key 20011524/p23/abs5/satz1
    @key 20011524/p23/abs5/satz2 -/
def volleWochenUnfall (dienstjahre : Nat) : Nat := if 15 ≤ dienstjahre then 10 else 8

/-- Wochen mit vollem Entgelt je nach Ursache (§ 23 Abs 1 und 5). -/
def volleWochen (u : Ursache) (dienstjahre : Nat) : Nat :=
  match u with
  | .krankheit => volleWochenKrankheit dienstjahre
  | .arbeitsunfallOderBerufskrankheit => volleWochenUnfall dienstjahre

/-- § 23 Abs 1 Satz 3 LAG: Wochen mit halbem Entgelt im Anschluss („durch je weitere vier Wochen“); nur für Krankheit angesetzt
    (Annahme 3).
    @key 20011524/p23/abs1/satz3 -/
def halbeWochen (u : Ursache) : Nat :=
  match u with
  | .krankheit => 4
  | .arbeitsunfallOderBerufskrankheit => 0

/-- § 23 Abs 3 LAG: Dienstzeiten bei derselben Arbeitgeberin bzw. demselben Arbeitgeber werden zusammengerechnet, wenn die Unterbrechung höchstens
    60 Tage dauerte und nicht durch Kündigung der Arbeitnehmerin bzw. des Arbeitnehmers, Austritt ohne wichtigen Grund oder von ihr bzw. ihm
    verschuldete Entlassung eingetreten ist.
    @key 20011524/p23/abs3/satz1
    @key 20011524/p23/abs3/satz2 -/
def zusammenrechnung (unterbrechungTage : Nat) (vomArbeitnehmerVerursacht : Bool) : Bool :=
  decide (unterbrechungTage ≤ 60) && !vomArbeitnehmerVerursacht

/-- § 23 Abs 1, 4 und 5, § 25 Abs 4 LAG: Anspruch in der `n`-ten Woche (ab 1) einer Arbeitsverhinderung. Zählt man die schon verbrauchten Wochen
    (`bereitsVerbraucht`) dazu, besteht voller Anspruch bis zur Dauer nach Abs 1 oder 5, dann halber für die weiteren vier Wochen, danach keiner.
    Bei Vorsatz oder grober Fahrlässigkeit besteht keiner.
    @key 20011524/p23/abs4
    @key 20011524/p23/abs5/satz3 -/
def anspruchInWoche (k : Krankenstand) (n : Nat) : Anspruch :=
  if k.selbstverschuldet then .keiner
  else if k.bereitsVerbraucht + n ≤ volleWochen k.ursache k.dienstjahre then .voll
  else if k.bereitsVerbraucht + n ≤ volleWochen k.ursache k.dienstjahre + halbeWochen k.ursache then .halb
  else .keiner

/-- Beispiele: alle drei Ausgänge des Anspruchs (Krankheit nach drei Dienstjahren: 8 Wochen voll, dann vier halb, dann keiner). -/
example :
    anspruchInWoche { dienstjahre := 3 } 8 = .voll ∧ anspruchInWoche { dienstjahre := 3 } 9 = .halb ∧
    anspruchInWoche { dienstjahre := 3 } 12 = .halb ∧ anspruchInWoche { dienstjahre := 3 } 13 = .keiner ∧
    anspruchInWoche { dienstjahre := 3, selbstverschuldet := true } 1 = .keiner := by decide

/-- Befund (§ 23 Abs 1, beidseitig): Die Dauer springt genau bei einem, 15 und 25 vollendeten Dienstjahren: sechs Wochen bei null Jahren, acht bei
    einem, acht bei 14, zehn bei 15, zehn bei 24, zwölf bei 25. -/
theorem krankheit_dauer_grenzen :
    volleWochenKrankheit 0 = 6 ∧ volleWochenKrankheit 1 = 8 ∧ volleWochenKrankheit 14 = 8 ∧ volleWochenKrankheit 15 = 10 ∧
    volleWochenKrankheit 24 = 10 ∧ volleWochenKrankheit 25 = 12 := by decide

/-- Befund (§ 23 Abs 5, beidseitig): Bei Arbeitsunfall sind es acht Wochen, ab 15 vollendeten Dienstjahren zehn; bei 14 noch acht. -/
theorem unfall_dauer_grenzen : volleWochenUnfall 0 = 8 ∧ volleWochenUnfall 14 = 8 ∧ volleWochenUnfall 15 = 10 := by decide

/-- Befund (§ 23 Abs 1, Grenze der Wochen, beidseitig): Nach einem Dienstjahr in Woche 8 noch voll, in Woche 9 halb, in Woche 12 noch halb, in
    Woche 13 kein Anspruch. -/
theorem wochen_grenzen :
    anspruchInWoche { dienstjahre := 1 } 8 = .voll ∧ anspruchInWoche { dienstjahre := 1 } 9 = .halb ∧
    anspruchInWoche { dienstjahre := 1 } 12 = .halb ∧ anspruchInWoche { dienstjahre := 1 } 13 = .keiner := by decide

/-- Befund (§ 23 Abs 3, beidseitig): Eine Unterbrechung von 60 Tagen wird zusammengerechnet, eine von 61 nicht mehr; wer selbst gekündigt hat,
    wird auch bei kurzer Unterbrechung nicht zusammengerechnet. -/
theorem zusammenrechnung_grenze :
    zusammenrechnung 60 false = true ∧ zusammenrechnung 61 false = false ∧ zusammenrechnung 1 true = false := by decide

/-- Befund (§ 23 Abs 1): Die Dauer wächst mit den Dienstjahren nie ab. -/
theorem volleWochenKrankheit_monoton (a b : Nat) (h : a ≤ b) : volleWochenKrankheit a ≤ volleWochenKrankheit b := by
  unfold volleWochenKrankheit
  by_cases a1 : 25 ≤ a <;> by_cases a2 : 15 ≤ a <;> by_cases a3 : 1 ≤ a <;>
  by_cases b1 : 25 ≤ b <;> by_cases b2 : 15 ≤ b <;> by_cases b3 : 1 ≤ b <;>
  simp [a1, a2, a3, b1, b2, b3] <;> omega

/-- Befund (§ 23 Abs 1 und 5 gegen EFZG): Die Dauer des Anspruchs nach dem LAG ist für alle Dienstjahre und beide Ursachen dieselbe wie die nach
    § 2 EFZG (`EFZG.Krankenstand.volleWochen`). -/
theorem dauer_wie_efzg (u : Ursache) (dj : Nat) :
    volleWochen u dj = EFZG.Krankenstand.volleWochen u dj ∧ halbeWochen u = EFZG.Krankenstand.halbeWochen u := by
  cases u <;> simp [volleWochen, halbeWochen, volleWochenKrankheit, volleWochenUnfall, EFZG.Krankenstand.volleWochen,
    EFZG.Krankenstand.halbeWochen, EFZG.Krankenstand.volleWochenKrankheit, EFZG.Krankenstand.volleWochenUnfall]

/-- Befund: Der Anspruch in jeder Woche ist im LAG-Modell derselbe wie im EFZG-Modell. -/
theorem anspruch_wie_efzg (k : Krankenstand) (n : Nat) : anspruchInWoche k n = EFZG.Krankenstand.anspruchInWoche k n := by
  obtain ⟨h1, h2⟩ := dauer_wie_efzg k.ursache k.dienstjahre
  unfold anspruchInWoche EFZG.Krankenstand.anspruchInWoche
  rw [h1, h2]

/-- Befund (§ 23 Abs 4): Der Anspruch steigt innerhalb eines Verhinderungsfalls nie wieder an: voll, dann halb, dann keiner. -/
theorem anspruch_nimmt_nicht_zu (k : Krankenstand) (n m : Nat) (h : n ≤ m) :
    (anspruchInWoche k m).rang ≤ (anspruchInWoche k n).rang := by
  unfold anspruchInWoche
  by_cases hs : k.selbstverschuldet = true
  · simp [hs, Anspruch.rang]
  · by_cases a1 : k.bereitsVerbraucht + n ≤ volleWochen k.ursache k.dienstjahre <;>
    by_cases a2 : k.bereitsVerbraucht + m ≤ volleWochen k.ursache k.dienstjahre <;>
    by_cases b1 : k.bereitsVerbraucht + n ≤ volleWochen k.ursache k.dienstjahre + halbeWochen k.ursache <;>
    by_cases b2 : k.bereitsVerbraucht + m ≤ volleWochen k.ursache k.dienstjahre + halbeWochen k.ursache <;>
    simp [hs, a1, a2, b1, b2, Anspruch.rang] <;> omega

/-- § 24 Abs 4 LAG: Bemessungsgrundlage in Cent: Wurden die Naturalbezüge während der Verhinderung nicht gewährt oder nicht in Anspruch genommen,
    sind sie mit den Bewertungssätzen der Sozialversicherung in Geld abzulösen (`naturalCent` mit diesem Wert, gegeben); sonst zählt der
    Barlohn.
    @key 20011524/p24/abs4 -/
def bemessungCent (barCent naturalCent : Nat) (naturalWeitergewaehrt : Bool) : Nat :=
  if naturalWeitergewaehrt then barCent else barCent + naturalCent

/-- § 24 Abs 5 LAG: Durchschnitt der letzten 13 voll gearbeiteten Wochen (Wochenentgelte in Cent, ausnahmsweise geleistete Arbeiten schon
    ausgeschieden), ganzzahlig abgerundet. Gibt es nicht genau 13 Wochen, sagt das Modell `none`: das Gesetz nennt für weniger voll gearbeitete
    Wochen keine Regel (anders als § 9 Abs 3 ARG).
    @key 20011524/p24/abs5 -/
def leistungsentgeltDurchschnitt (wochenentgelte : List Nat) : Option Nat :=
  if wochenentgelte.length = 13 then some (wochenentgelte.foldl (· + ·) 0 / 13) else none

/-- Entgelt für eine Woche bei gegebenem Anspruch: voll, halb (abgerundet, Annahme 4) oder keines. -/
def entgeltFuerWoche (a : Anspruch) (wochenentgeltCent : Nat) : Nat :=
  match a with
  | .voll => wochenentgeltCent
  | .halb => wochenentgeltCent / 2
  | .keiner => 0

/-- Befund (§ 24 Abs 4 und 5, Rechenbeispiele mit exaktem Ergebnis): Ohne weiterlaufende Naturalbezüge 120 000 Cent bar plus 18 000 Cent Naturalwert
    gleich 138 000 Cent, mit weiterlaufenden 120 000 Cent; Akkord: 13 Wochen zu 50 000 Cent ergeben 50 000, zwölf Wochen sind nicht genug (`none`); 12 Wochen
    zu 50 000 und eine zu 50 013 Cent geben 50 001 (abgerundet). Das halbe Entgelt von 50 001 Cent sind 25 000 Cent. -/
theorem entgelt_rechenbeispiele :
    bemessungCent 120000 18000 false = 138000 ∧ bemessungCent 120000 18000 true = 120000 ∧
    leistungsentgeltDurchschnitt (List.replicate 13 50000) = some 50000 ∧
    leistungsentgeltDurchschnitt (List.replicate 12 50000) = none ∧
    leistungsentgeltDurchschnitt (List.replicate 12 50000 ++ [50013]) = some 50001 ∧
    entgeltFuerWoche .halb 50001 = 25000 ∧ entgeltFuerWoche .voll 50001 = 50001 ∧ entgeltFuerWoche .keiner 50001 = 0 := by decide

/-- Befund (Annahme 4): Das halbe Entgelt liegt höchstens einen Cent unter der Hälfte. -/
theorem halb_hoechstens_ein_cent_unter_haelfte (w : Nat) : 2 * entgeltFuerWoche .halb w ≤ w ∧ w < 2 * entgeltFuerWoche .halb w + 2 := by
  simp only [entgeltFuerWoche]; omega

/-- § 25 Abs 4 LAG: Entgeltpflichtige Tage nach der Säumnis: Für die Dauer der Säumnis (Meldung, Bestätigung, Kontrolluntersuchung) entfällt der
    Anspruch; es bleiben die übrigen Tage der Verhinderung.
    @key 20011524/p25/abs4/satz1
    @key 20011524/p25/abs4/satz2 -/
def entgeltTageNachSaeumnis (verhinderungsTage saeumnisTage : Nat) : Nat := verhinderungsTage - saeumnisTage

/-- Befund (§ 25 Abs 4): Die Säumnis verkürzt den Anspruch, nie mehr als um die Verhinderungstage, und ohne Säumnis bleibt er ganz. -/
theorem saeumnis_verkuerzt (t s : Nat) :
    entgeltTageNachSaeumnis t s ≤ t ∧ entgeltTageNachSaeumnis t 0 = t ∧ (0 < s → 0 < t → entgeltTageNachSaeumnis t s < t) := by
  simp only [entgeltTageNachSaeumnis]; omega

/-- § 26 LAG: Was mit dem Anspruch bei Ende des Arbeitsverhältnisses geschieht. Er bleibt bestehen bei Kündigung während der Verhinderung,
    unberechtigter Entlassung, Verschulden der Arbeitgeberin bzw. des Arbeitgebers am Austritt und einvernehmlicher Beendigung während oder
    im Hinblick auf die Verhinderung. Alles andere regelt § 26 nicht (eigener Ausgang, kein Schluss auf „erlischt“).
    @key 20011524/p26/t1/satz1
    @key 20011524/p26/t1/satz2 -/
def fortzahlungNachLAG : Beendigung → Fortzahlung
  | .kuendigungDurchArbeitgeber true => .bleibtBestehen
  | .entlassungOhneWichtigenGrund => .bleibtBestehen
  | .austrittMitVerschuldenDesArbeitgebers => .bleibtBestehen
  | .einvernehmlich true => .bleibtBestehen
  | _ => .nichtGeregelt

/-- Befund (§ 26 gegen § 5 EFZG): Das LAG-Modell und das EFZG-Modell ordnen jede Beendigung gleich ein. -/
theorem beendigung_wie_efzg (b : Beendigung) : fortzahlungNachLAG b = EFZG.Krankenstand.fortzahlungNachEfzg b := by
  cases b <;> (try rename_i x; cases x) <;> rfl

/-- Befund (§ 26, alle Ausgänge): Bei Kündigung durch die Arbeitgeberin bzw. den Arbeitgeber während der Verhinderung bleibt der Anspruch, bei
    Kündigung davor, durch die Arbeitnehmerin bzw. den Arbeitnehmer, Zeitablauf, Entlassung mit wichtigem Grund oder Austritt ohne wichtigen
    Grund sagt § 26 nichts. -/
theorem beendigung_ausgaenge :
    fortzahlungNachLAG (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    fortzahlungNachLAG (.kuendigungDurchArbeitgeber false) = .nichtGeregelt ∧
    fortzahlungNachLAG .kuendigungDurchArbeitnehmer = .nichtGeregelt ∧
    fortzahlungNachLAG .entlassungOhneWichtigenGrund = .bleibtBestehen ∧
    fortzahlungNachLAG .entlassungMitWichtigemGrund = .nichtGeregelt ∧
    fortzahlungNachLAG .austrittMitVerschuldenDesArbeitgebers = .bleibtBestehen ∧
    fortzahlungNachLAG .austrittOhneWichtigenGrund = .nichtGeregelt ∧
    fortzahlungNachLAG (.einvernehmlich true) = .bleibtBestehen ∧ fortzahlungNachLAG (.einvernehmlich false) = .nichtGeregelt ∧
    fortzahlungNachLAG .zeitablauf = .nichtGeregelt := by decide

/-! ## Persönliche Verhinderung (§ 28 LAG) -/

/-- Beispiele für wichtige Gründe nach § 28 Abs 3 LAG (nicht abschließend, „insbesondere“) und ein Platzhalter für alles andere. -/
inductive Grund where
  | todesfallOderSchwereErkrankungAngehoeriger
  | eigeneHochzeit
  | kindHochzeit
  | begraebnis
  | aerztlicheBehandlung
  | vorladung
  | wohnungswechsel
  | wahlrecht
  | sonstiger
  deriving DecidableEq, Repr

/-- Ob ein Grund im Katalog des § 28 Abs 3 LAG steht. `nichtImKatalog` heißt **nicht**, dass es kein wichtiger Grund ist (der Katalog sagt
    „insbesondere“). -/
inductive Einordnung where
  | imKatalog
  | nichtImKatalog
  deriving DecidableEq, Repr

/-- § 28 Abs 3 LAG: Einordnung eines Grundes nach dem Katalog.
    @key 20011524/p28/abs3/satz1
    @key 20011524/p28/abs3/z1
    @key 20011524/p28/abs3/z2
    @key 20011524/p28/abs3/z3
    @key 20011524/p28/abs3/z4
    @key 20011524/p28/abs3/z5
    @key 20011524/p28/abs3/z6
    @key 20011524/p28/abs3/z7
    @key 20011524/p28/abs3/z8
    @key 20011524/p28/abs3/z9
    @key 20011524/p28/abs3/z10
    @key 20011524/p28/abs3/z11 -/
def katalog : Grund → Einordnung
  | .sonstiger => .nichtImKatalog
  | _ => .imKatalog

/-- § 28 Abs 1 LAG: Tage mit Entgelt bei persönlicher Verhinderung: die tatsächlichen Verhinderungstage, höchstens die Arbeitstage einer Woche
    (`arbeitstageJeWoche`), und nur wenn die Verhinderung ein wichtiger, die Person betreffender Grund ohne Verschulden ist (`wichtigOhneVerschulden`,
    unbestimmter Rechtsbegriff, Annahme 5).
    @key 20011524/p28/abs1 -/
def persoenlicheVerhinderungEntgeltTage (wichtigOhneVerschulden : Bool) (tatsaechlicheTage arbeitstageJeWoche : Nat) : Nat :=
  if wichtigOhneVerschulden then min tatsaechlicheTage arbeitstageJeWoche else 0

/-- Befund (§ 28 Abs 1, beidseitig): Bei einer Fünftagewoche werden fünf Tage bezahlt, der sechste Tag nicht mehr; ohne wichtigen Grund keiner. -/
theorem persoenlich_grenze :
    persoenlicheVerhinderungEntgeltTage true 5 5 = 5 ∧ persoenlicheVerhinderungEntgeltTage true 6 5 = 5 ∧
    persoenlicheVerhinderungEntgeltTage true 4 5 = 4 ∧ persoenlicheVerhinderungEntgeltTage false 3 5 = 0 := by decide

/-- Befund (§ 28 Abs 3): Der Katalog ist nicht abschließend: Hochzeit und Wahlrecht stehen darin, ein sonstiger Grund ist nur „nicht im Katalog“ und
    nicht „kein Grund“. -/
theorem katalog_ist_nicht_abschliessend :
    katalog .eigeneHochzeit = Einordnung.imKatalog ∧ katalog .wahlrecht = Einordnung.imKatalog ∧
    katalog .sonstiger = Einordnung.nichtImKatalog := by decide

/-! ## Ergänzungen: Aufenthalte (§ 23 Abs 2, 6, 7) und Einsätze, Kündigungsschutz, Verjährung (§ 28 Abs 4 bis 6) -/

/-- Wie ein bewilligter oder angeordneter Kur-, Erholungs-, Heil- oder Rehabilitationsaufenthalt zählt. -/
inductive Aufenthalt where
  /-- Verhinderung wie nach § 23 Abs 1 (Krankheit). -/
  | wieKrankheit
  /-- Verhinderung wie nach § 23 Abs 5 (Arbeitsunfall, Berufskrankheit). -/
  | wieArbeitsunfall
  /-- Nicht von einer der genannten Stellen bewilligt oder angeordnet: § 23 Abs 2 und 6 sagen nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 23 Abs 2 und 6 LAG: Ein von einem Träger der Sozialversicherung, dem Bundesministerium (§ 12 Abs 4 OFG), dem Sozialministeriumservice oder einer Landesregierung bewilligter oder angeordneter Aufenthalt ist der Arbeitsverhinderung gleichzuhalten.
    @key 20011524/p23/abs2
    @key 20011524/p23/abs6 -/
def aufenthalt (bewilligtOderAngeordnet wegenArbeitsunfallOderBerufskrankheit : Bool) : Aufenthalt :=
  if !bewilligtOderAngeordnet then .nichtErfasst
  else if wegenArbeitsunfallOderBerufskrankheit then .wieArbeitsunfall else .wieKrankheit

/-- § 23 Abs 7 LAG: Gilt eine Leistung als auf Rechnung der Einrichtung erbracht? Auch bei einem Kostenzuschuss mindestens in halber Höhe der Höchstbeitragsgrundlage nach § 45 Abs 1 ASVG je Aufenthaltstag (Tageswert als Eingabe).
    @key 20011524/p23/abs7 -/
def zuschussGenuegt (zuschussJeTagCent hoechstbeitragsgrundlageJeTagCent : Nat) : Bool := decide (hoechstbeitragsgrundlageJeTagCent ≤ 2 * zuschussJeTagCent)

/-- Einsatzart nach § 28 Abs 4. -/
inductive Einsatz where
  /-- Freiwilliges Mitglied einer Katastrophenhilfsorganisation, eines Rettungsdienstes oder der freiwilligen Feuerwehr. -/
  | katastrophenhilfe (grossschadensereignis : Bool)
  | bergrettung
  | anderer
  deriving DecidableEq, Repr

/-- § 28 Abs 4 LAG: Anspruch auf Entgelt beim Einsatz (neben Abs 1): Katastrophenhilfe, Rettungsdienst oder Feuerwehr bei einem Großschadensereignis nach § 3 Z 3 lit b Katastrophenfondsgesetz, oder Bergrettung, wenn Ausmaß und Lage der Dienstfreistellung vereinbart sind. `nein`: nicht nach Abs 4.
    @key 20011524/p28/abs4 -/
def einsatzAnspruch (e : Einsatz) (ausmassUndLageVereinbart : Bool) : Bool :=
  ausmassUndLageVereinbart && (match e with
    | .katastrophenhilfe g => g
    | .bergrettung => true
    | .anderer => false)

/-- § 28 Abs 5 Satz 1 LAG: Anfechtbar ist eine Kündigung wegen der beabsichtigten oder in Anspruch genommenen Verhinderung nach Abs 3 Z 1 oder 2 (Pflege, Betreuung). `nein` heißt: nicht nach § 28 Abs 5; eine Anfechtung nach § 354 bleibt möglich. Vor dem 1. November 2023 (BGBl. I Nr. 115/2023, § 430) `offen`.
    @key 20011524/p28/abs5/satz1 -/
def kuendigungAnfechtbar (tag : Grundlagen.Datum) (abs3Z1oderZ2 : Bool) (wegenDerVerhinderung : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if Grundlagen.Datum.lt tag ⟨2023, 11, 1⟩ then .offen else .und (.ofBool abs3Z1oderZ2) wegenDerVerhinderung

/-- § 28 Abs 5 Satz 4: Begründung binnen fünf Kalendertagen ab Zugang der Kündigung verlangen (wie § 15 AVRAG).
    @key 20011524/p28/abs5/satz4 -/
def begruendungVerlangenRechtzeitig (zugang verlangt : Grundlagen.Datum) : Grundlagen.Wertung.Wertung :=
  AVRAG.Kuendigungsschutz15.begruendungVerlangenRechtzeitig zugang verlangt

/-- § 28 Abs 5 Satz 5: Die Arbeitgeberseite hat die Begründung binnen fünf Kalendertagen ab Zugang des Verlangens auszustellen.
    @key 20011524/p28/abs5/satz5 -/
def begruendungAusstellungRechtzeitig (zugangVerlangen ausgestellt : Grundlagen.Datum) : Grundlagen.Wertung.Wertung :=
  AVRAG.Kuendigungsschutz15.begruendungAusstellungRechtzeitig zugangVerlangen ausgestellt

/-- § 28 Abs 6 LAG: Laufende Verjährungs- und Verfallsfristen für Ansprüche, die zu Beginn der Verhinderung (Abs 3 Z 1 und 2) schon erworben waren, laufen nicht vor Ablauf von zwei Wochen nach deren Ende ab. Ergebnis: letzter Tag
    (`fristEndeRechnerisch` oder das Ende der Verhinderung plus 14 Tage). Eine bei Beginn schon abgelaufene Frist lebt nicht wieder auf. `none`: Verhinderung begann vor dem 1. November 2023 (§ 430 Abs 9).
    @key 20011524/p28/abs6 -/
def fristLetzterTag (verhinderungBeginn verhinderungEnde fristEndeRechnerisch : Grundlagen.Datum) : Option Grundlagen.Datum :=
  if Grundlagen.Datum.lt verhinderungBeginn ⟨2023, 11, 1⟩ then none
  else if Grundlagen.Datum.lt fristEndeRechnerisch verhinderungBeginn then some fristEndeRechnerisch
  else
    let spaeter := verhinderungEnde.plusTage 14
    some (if Grundlagen.Datum.le spaeter fristEndeRechnerisch then fristEndeRechnerisch else spaeter)

/-- Befund (§ 23 Abs 2, 6, 7): Bewilligte Aufenthalte zählen wie Krankheit oder Arbeitsunfall; ein halber Höchstbeitrag als Zuschuss genügt. -/
theorem lag_aufenthalte :
    aufenthalt true false = .wieKrankheit ∧ aufenthalt true true = .wieArbeitsunfall ∧ aufenthalt false true = .nichtErfasst ∧
    zuschussGenuegt 100 200 = true ∧ zuschussGenuegt 99 200 = false := by decide

/-- Befund (§ 28 Abs 4 bis 6): Einsatz nur mit Vereinbarung und bei Katastrophenhilfe nur mit Großschadensereignis; Anfechtung ab dem 1. November 2023; Fristende frühestens zwei Wochen nach der Verhinderung. -/
theorem lag_einsatz_kuendigung_verjaehrung :
    einsatzAnspruch (.katastrophenhilfe true) true = true ∧ einsatzAnspruch (.katastrophenhilfe false) true = false ∧
    einsatzAnspruch .bergrettung true = true ∧ einsatzAnspruch .bergrettung false = false ∧ einsatzAnspruch .anderer true = false ∧
    kuendigungAnfechtbar ⟨2027, 1, 1⟩ true .ja = .ja ∧ kuendigungAnfechtbar ⟨2027, 1, 1⟩ false .ja = .nein ∧
    kuendigungAnfechtbar ⟨2027, 1, 1⟩ true .nein = .nein ∧ kuendigungAnfechtbar ⟨2023, 10, 31⟩ true .ja = .offen ∧
    kuendigungAnfechtbar ⟨2023, 11, 1⟩ true .ja = .ja ∧
    begruendungVerlangenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .ja ∧ begruendungVerlangenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 12⟩ = .nein ∧
    begruendungAusstellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .ja ∧ begruendungAusstellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 12⟩ = .nein ∧
    fristLetzterTag ⟨2027, 2, 22⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some ⟨2027, 3, 15⟩ ∧ fristLetzterTag ⟨2027, 2, 22⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some ⟨2027, 4, 1⟩ ∧
    fristLetzterTag ⟨2027, 2, 22⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 21⟩ = some ⟨2027, 2, 21⟩ ∧ fristLetzterTag ⟨2027, 2, 22⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 22⟩ = some ⟨2027, 3, 15⟩ ∧
    fristLetzterTag ⟨2023, 10, 31⟩ ⟨2023, 11, 3⟩ ⟨2023, 11, 5⟩ = none ∧ fristLetzterTag ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ ⟨2023, 11, 2⟩ = some ⟨2023, 11, 15⟩ := by decide +kernel

end AustrianLawLean.LAG.Entgeltfortzahlung
