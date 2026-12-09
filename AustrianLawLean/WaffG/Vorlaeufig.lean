import AustrianLawLean.SPG.Betretungsverbot

/-!
# Vorläufiges Waffenverbot (§ 13 WaffG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. WaffG 1996 § 13 (`NOR40271901`),
Gesetzesnummer 10006016. Das Betretungs- und Annäherungsverbot (§ 38a SPG, `NOR40235793`) steht im
Modul `SPG.Betretungsverbot`.

Zitate:
* **§ 13 Abs 1 Satz 1 und 2 WaffG:** „Die Organe der öffentlichen Aufsicht sind bei Gefahr im Verzug
  ermächtigt, ein vorläufiges Waffenverbot auszusprechen, wenn sie Grund zur Annahme haben, dass der
  Betroffene durch missbräuchliches Verwenden von Waffen Leben, Gesundheit oder Freiheit von Menschen
  oder fremdes Eigentum gefährden könnte. Zudem gilt mit Anordnung eines Betretungs- und
  Annäherungsverbotes gemäß § 38a SPG ein vorläufiges Waffenverbot als ausgesprochen.“
* **§ 13 Abs 2 WaffG:** „Jene Behörde hat eine Vorprüfung vorzunehmen. Sind die Voraussetzungen für
  die Erlassung eines Waffenverbotes offensichtlich nicht gegeben, so hat die Behörde das vorläufige
  Waffenverbot aufzuheben, indem sie den Betroffenen darüber informiert und die allenfalls
  sichergestellten Gegenstände dem Betroffenen sofort ausfolgt. Andernfalls hat sie das Verfahren zur
  Erlassung des Verbotes (§ 12) durchzuführen“
* **§ 13 Abs 4 WaffG:** „Gegen den Betroffenen gilt ab Aussprache des vorläufigen Waffenverbotes oder,
  sofern die Sicherstellung zu einem früheren Zeitpunkt erfolgte, ab diesem ein mit vier Wochen
  befristetes vorläufiges Waffenverbot, es sei denn, die Behörde hebt es gemäß Abs. 2 oder 3 früher
  auf oder die sichergestellten Waffen, Munition oder Urkunden werden von der Behörde vorher
  ausgefolgt.“
* **§ 13 Abs 5 WaffG:** „Erfolgt eine Verständigung durch die Staatsanwaltschaft oder die
  Kriminalpolizei (§ 56a Abs. 2 zweiter Satz) über den Beginn des Ermittlungsverfahrens wegen einer
  vorsätzlichen gerichtlich strafbaren Handlung gegen Leib und Leben, die sexuelle Integrität und
  Selbstbestimmung oder nach §§ 99, 105 bis 107c und 109 StGB, die im sozialen Nahraum begangen wurde,
  ist von den Organen des öffentlichen Sicherheitsdienstes gegenüber dem Betroffenen ein vorläufiges
  Waffenverbot auszusprechen. Dieses gilt bis zur rechtskräftigen Beendigung des Strafverfahrens, es
  sei denn, es wird ein Waffenverbot nach § 12 erlassen.“
* **§ 13 Abs 6 WaffG:** „Erfolgt durch das Gericht eine Verständigung gemäß § 382h Abs. 2 der
  Exekutionsordnung (EO), RGBl. Nr. 79/1896, über die Erlassung einer einstweiligen Verfügung, ist von
  den Organen des öffentlichen Sicherheitsdienstes gegenüber dem Betroffenen ein vorläufiges
  Waffenverbot auszusprechen. Dieses gilt jedenfalls bis zur Aufhebung der einstweiligen Verfügung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "WaffG §13" --gericht Vwgh` (23 Treffer, die ersten zehn gesichtet).
* **VwGH Ra 2023/01/0038** (ECLI:AT:VWGH:2023:RA2023010038.L05): Das mit dem Betretungs- und
  Annäherungsverbot als ausgesprochen geltende vorläufige Waffenverbot ist „nur eine gesetzliche Folge
  der Anordnung“ und „keine eigens verfügte und bekämpfbare Maßnahme“; es „teilt zwangsläufig das
  rechtliche Schicksal des Betretungsverbotes“. Der Rechtssatz betrifft die **Bekämpfbarkeit** (kein
  eigener Bescheid und keine eigene Maßnahme, gegen die man sich wehren könnte), nicht die Dauer. Er
  sagt nicht, dass das Waffenverbot mit dem Betretungsverbot endet oder aufgehoben wird; das Modell
  folgt für das Ende dem Wortlaut des § 13 Abs 4, den die Materialien bestätigen (siehe unten).
* **ErläutRV 1101 BlgNR XXVII. GP** (Regierungsvorlage zu BGBl. I Nr. 211/2021, Besonderer Teil zu § 13
  Abs 1; parlament.gv.at, Dokument `fname_1002355`, Materialien, keine Rechtsprechung): „Das mit
  Anordnung eines Betretungs- und Annäherungsverbotes gemäß § 38a SPG als ausgesprochen geltende
  vorläufige Waffenverbot soll auch in diesen Fällen vier Wochen andauern, es sei denn die Behörde hebt
  es früher auf oder die sichergestellten Gegenstände werden zu einem früheren Zeitpunkt wieder
  ausgefolgt (§ 13 Abs. 4).“ Als Beendigungsgründe nennen die Materialien nur die Aufhebung durch die
  Behörde (Abs 2, 3) und die Ausfolgung, nicht die Aufhebung des Betretungsverbots.
* **Issue #14, teilweise (Stand 9. 12. 2026):** Eine Entscheidung zur Frage, ob das mit dem
  Betretungsverbot als ausgesprochen geltende vorläufige Waffenverbot mit dessen vorzeitiger Aufhebung
  (§ 38a Abs 7 SPG) endet, wurde auch jetzt nicht gefunden. Abgefragt: Vwgh und Lvwg seit 1. 1. 2020
  („vorläufiges Waffenverbot Betretungsverbot aufgehoben“, „Waffenverbot Betretungs- und
  Annäherungsverbot vier Wochen“; beim VwGH keine Treffer, beim LVwG rund 40 Entscheidungen, die
  einschlägigen im Volltext gelesen), VfGH, Volltexte von Ra 2023/01/0038 und Ro 2023/01/0010,
  Wortlaut § 13 in der Fassung vom 1. 12. 2019 (ohne den zweiten Satz von Abs 1, der erst mit
  BGBl. I Nr. 211/2021 kam) und in der geltenden Fassung (Abs 4 unverändert).
  * **LVwG Niederösterreich, Beschluss vom 27. 11. 2023, LVwG-M-34/003-2023** (Gesetzesprüfungsantrag
    nach Art 140 B-VG, RIS-Dokument LVWGT_NI_20231127_LVwG_M_34_003_2023_00; nicht bindend, Praxis eines
    Landesverwaltungsgerichts): „Während argumentiert werden könnte, dass es mit der Dauer des
    Betretungs- und Annäherungsverbotes gemäß § 38 Abs. 10 SPG (also grundsätzlich zwei Wochen)
    begrenzt ist und nur im Falle einer Aufhebung des Betretungs- und Annäherungsverbotes durch die
    Behörde wegfällt, scheint es nach dem Wortlaut des § 13 Abs. 4 WaffG [...] eine Geltungsdauer von
    vier Wochen zu haben und könnte auch von der Behörde nach § 13 Abs. 2 oder 3 WaffG, unabhängig
    davon, ob das Betretungs- und Annäherungsverbot fortbesteht, aufgehoben werden.“ Das Gericht hält
    die Geltungsdauer wegen des „zwangsläufig“ geteilten Schicksals für „offen“ und stellt beide
    Lesarten nebeneinander; es entscheidet sie nicht. Die Lesart des Modells (Wortlaut Abs 4, vier
    Wochen) ist dort die, die dem Wortlaut „scheint“ zu entsprechen.
  * **VfGH 10. 6. 2024, G 3063/2023 ua** (ECLI:AT:VFGH:2024:G3063.2023, RIS
    `JFT_20240610_23G03063_00`): weist den Antrag auf Aufhebung des § 13 Abs 1 zweiter Satz WaffG ab,
    behandelt aber nur die Geschlossenheit des Rechtsquellensystems und den Rechtsschutz. Zur Dauer
    sagt er nichts; die Bundesregierung und das Gericht nehmen nur an, dass „§13 Abs2 bis 4 WaffG“
    unter Umständen auf die Fälle des Abs 1 zweiter Satz anwendbar sind.
  * **VwGH Ra 2023/01/0038** (Volltext, Rn 39) und **Ro 2023/01/0010** (Rn 13, Aufhebung nach § 38a
    Abs 7 SPG als „contrarius actus“ zur Anordnung): Beide Entscheidungen äußern sich nicht zum Ende
    des Waffenverbots; Ro 2023/01/0010 erwähnt das Waffenverbot nicht. Hinweis: Die Aufhebung nach
    § 38a Abs 7 SPG setzt voraus, dass das Verbot „nicht hätte angeordnet werden dürfen“. Ob das
    „zwangsläufig geteilte Schicksal“ (Ra 2023/01/0038) gerade für diese Aufhebung die Rechtswidrigkeit
    des Waffenverbots und damit sein Ende mit sich bringt, ist ungeklärt; das Modell nimmt es nicht an.
  Offen bleibt die Antwort auf die Beispielfrage (Betretungsverbot Tag 10, aufgehoben Tag 12);
  geholfen hätte eine Entscheidung des VwGH oder eine Äußerung der Materialien zur Aufhebung nach
  § 38a Abs 7 SPG.
* **VwGH Ro 2023/01/0009** (ECLI:AT:VWGH:2024:RO2023010009.J07): Auch das in § 13 Abs 1 zweiter Satz
  WaffG vorgesehene vorläufige Waffenverbot ist von der Zurechnungsfähigkeit des Adressaten im
  Zeitpunkt der Anordnung nicht abhängig.
* **VwGH Ra 2023/03/0094** (ECLI:AT:VWGH:2023:RA2023030094.L03), zum Waffenverbot nach § 12 Abs 1
  WaffG: Ob der Betroffene aktuell eine Waffe besitzt, ist für die Verhängung „nicht entscheidend“;
  vorausgesetzt wird eine Prognose. Das Modell fragt deshalb nicht nach dem Waffenbesitz.

## Befunde

* **Nach dem Wortlaut des Abs 4 überdauert das Waffenverbot das Betretungsverbot
  (`waffenverbot_ueberdauert_betretungsverbot_ohne_antrag`, `betretungsverbot_nie_laenger_als_waffenverbot`):**
  Wird am Tag der Anordnung nichts sichergestellt und das Waffenverbot weder aufgehoben noch die
  Gegenstände ausgefolgt (beides Annahmen der Sätze: `beginn a none`, `endeBefristet … none`), gilt das
  vorläufige Waffenverbot (§ 13 Abs 4) vier Wochen ab der Anordnung. Das Betretungs- und
  Annäherungsverbot endet ohne Antrag auf einstweilige Verfügung schon nach zwei Wochen; mit
  rechtzeitig mitgeteiltem Antrag und ohne Zurückziehung endet es spätestens zugleich mit dem
  Waffenverbot, nie danach. Bei früherer Sicherstellung oder Aufhebung gilt das nicht (Beispiel:
  Sicherstellung zwei Tage vor der Anordnung am Tag 10 beendet das Waffenverbot am Tag 36, ein Verbot
  mit Antrag am Tag 38). Wird das Betretungsverbot vorher aufgehoben (§ 38a Abs 7 SPG), läuft das
  Waffenverbot nach Wortlaut und Materialien (ErläutRV 1101 BlgNR XXVII. GP, siehe oben) trotzdem
  vier Wochen, weil nur die Aufhebung durch die Behörde nach Abs 2 oder 3 und die Ausfolgung es früher
  beenden; eine Entscheidung dazu gibt es nicht (VwGH Ra 2023/01/0038 betrifft nur die
  Bekämpfbarkeit). Das Modell setzt das so um.
* **Vier Wochen höchstens (`befristet_hoechstens_vier_wochen_ab_aussprache`):** Das befristete
  vorläufige Waffenverbot nach Abs 4 dauert höchstens vier Wochen ab der Aussprache; sein Beginn liegt
  nie nach der Aussprache (`beginn_nicht_nach_aussprache`) und fällt auf den Tag der Sicherstellung,
  wenn diese früher erfolgte (Beispiel in `beginn`, nicht als Satz bewiesen).
* **Drei Ausgangspunkte (`dauer_je_anlass`):** Gefahr im Verzug und Betretungsverbot: vier Wochen;
  Strafverfahren im sozialen Nahraum: bis zur rechtskräftigen Beendigung des Strafverfahrens;
  einstweilige Verfügung: jedenfalls bis zu deren Aufhebung.

**Annahme:** Zeiten sind ganze Tage; „vier Wochen“ heißt 28 Tage ab dem Beginn (§ 32 Abs 2 AVG).

## Nicht modelliert

* „Grund zur Annahme“ und „Gefahr im Verzug“ (Parameter), die Sicherstellung und ihre Durchführung
  (Abs 1 Z 1 und 2, Abs 1a, § 50 SPG), die Bestätigung an den Betroffenen, die Information der Behörde
  (Abs 2 Satz 1), die Ausfolgung nach Abs 3.
* Eine Entscheidung dazu, ob das mit dem Betretungsverbot als ausgesprochen geltende vorläufige
  Waffenverbot mit dessen vorzeitiger Aufhebung (§ 38a Abs 7 SPG) endet (Issue #14): Wortlaut und
  Materialien sprechen dagegen, Rechtsprechung fehlt (Issue #14, teilweise: LVwG NÖ LVwG-M-34/003-2023 hält die
  Dauer für offen, VfGH G 3063/2023 äußert sich nicht dazu; siehe Rechtsprechung).
* Ob das „im sozialen Nahraum“ in Abs 5 für alle drei Gruppen von Delikten gilt: das Modell nimmt als
  Parameter, ob eine Verständigung über ein Katalogdelikt vorliegt.
* Das Waffenverbot nach § 12 WaffG (siehe `WaffG.Waffenverbot`), die Verständigung des Gerichts
  (§ 382h EO), der Rechtsschutz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WaffG.Vorlaeufig

open AVG.Fristen

/-- Der Anlass des vorläufigen Waffenverbots. -/
inductive Anlass where
  /-- § 13 Abs 1 Satz 1: Gefahr im Verzug, Grund zur Annahme der Gefährdung. -/
  | gefahrImVerzug
  /-- § 13 Abs 1 Satz 2: Mit der Anordnung eines Betretungs- und Annäherungsverbots nach § 38a SPG
      gilt es als ausgesprochen. -/
  | betretungsverbot
  /-- § 13 Abs 5: Verständigung über den Beginn des Ermittlungsverfahrens (Katalogdelikt im sozialen
      Nahraum). -/
  | strafverfahrenNaheraum
  /-- § 13 Abs 6: Verständigung des Gerichts über eine einstweilige Verfügung (§ 382h Abs 2 EO). -/
  | einstweiligeVerfuegung
  deriving DecidableEq, Repr

/-- Die Dauer des vorläufigen Waffenverbots. -/
inductive Dauer where
  /-- Befristet: bis zum Ablauf dieses Tages (Abs 4). -/
  | bisTag (t : Nat)
  /-- Bis zur rechtskräftigen Beendigung des Strafverfahrens (Abs 5). -/
  | bisEndeStrafverfahren
  /-- Jedenfalls bis zur Aufhebung der einstweiligen Verfügung (Abs 6). -/
  | bisAufhebungEV
  deriving DecidableEq, Repr

/-- § 13 Abs 4 WaffG: Beginn des befristeten Waffenverbots: die Aussprache oder, wenn die
    Sicherstellung früher erfolgte, diese. -/
def beginn (aussprache : Tag) : Option Tag → Nat
  | none => aussprache
  | some s => min aussprache s

/-- § 13 Abs 4 WaffG: Ende des mit vier Wochen befristeten Waffenverbots, wenn die Behörde es nicht
    früher am Tag `aufhebung` aufhebt oder die Gegenstände früher ausfolgt. -/
def endeBefristet (b : Nat) : Option Tag → Nat
  | none => b + 28
  | some t => min t (b + 28)

/-- § 13 Abs 4, 5 und 6 WaffG: Dauer je nach Anlass. Die Dauer nach Abs 4 gilt für Abs 1; Abs 5 und 6
    nennen eigene Enden. -/
def dauer (a : Anlass) (b : Nat) (aufhebung : Option Tag) : Dauer :=
  match a with
  | .gefahrImVerzug => .bisTag (endeBefristet b aufhebung)
  | .betretungsverbot => .bisTag (endeBefristet b aufhebung)
  | .strafverfahrenNaheraum => .bisEndeStrafverfahren
  | .einstweiligeVerfuegung => .bisAufhebungEV

/-- § 13 Abs 1 Satz 1 WaffG: Die Organe dürfen aussprechen, wenn Gefahr im Verzug ist und sie Grund
    zur Annahme haben (beide Parameter). -/
def darfAussprechen (gefahrImVerzug grundZurAnnahme : Bool) : Bool := gefahrImVerzug && grundZurAnnahme

/-- § 13 Abs 2 WaffG: Ergebnis der Vorprüfung durch die Behörde. -/
inductive Vorpruefung where
  /-- Voraussetzungen offensichtlich nicht gegeben: aufheben und Gegenstände ausfolgen. -/
  | aufheben
  /-- Andernfalls: Verfahren zur Erlassung des Waffenverbots nach § 12. -/
  | verfahrenNach12
  deriving DecidableEq, Repr

/-- § 13 Abs 2 WaffG. -/
def vorpruefung (offensichtlichNichtGegeben : Bool) : Vorpruefung :=
  if offensichtlichNichtGegeben then .aufheben else .verfahrenNach12

/-- Beispiele: jede Dauer, jeder Anlass und jede Vorprüfung kommt vor. -/
example :
    dauer .gefahrImVerzug 10 none = .bisTag 38 ∧ dauer .betretungsverbot 10 (some 20) = .bisTag 20 ∧
    dauer .betretungsverbot 10 (some 50) = .bisTag 38 ∧
    dauer .strafverfahrenNaheraum 10 none = .bisEndeStrafverfahren ∧
    dauer .einstweiligeVerfuegung 10 none = .bisAufhebungEV ∧
    beginn 10 none = 10 ∧ beginn 10 (some 8) = 8 ∧ beginn 10 (some 12) = 10 ∧
    darfAussprechen true true = true ∧ darfAussprechen true false = false ∧
    darfAussprechen false true = false ∧
    vorpruefung true = .aufheben ∧ vorpruefung false = .verfahrenNach12 := by
  decide

/-- Befund: Das befristete Waffenverbot dauert höchstens vier Wochen ab der Aussprache. -/
theorem befristet_hoechstens_vier_wochen_ab_aussprache (aus : Nat) (s auf : Option Tag) :
    endeBefristet (beginn aus s) auf ≤ aus + 28 := by
  cases s <;> cases auf <;> simp [endeBefristet, beginn] <;> omega

/-- Befund: Der Beginn liegt nie nach der Aussprache. -/
theorem beginn_nicht_nach_aussprache (aus : Nat) (s : Option Tag) : beginn aus s ≤ aus := by
  cases s <;> simp [beginn] <;> omega

/-- Befund: Wird am Tag der Anordnung nichts sichergestellt und nicht aufgehoben, endet das
    Betretungs- und Annäherungsverbot mit rechtzeitig mitgeteiltem Antrag auf einstweilige
    Verfügung (ohne Zurückziehung) nie nach dem vorläufigen Waffenverbot. -/
theorem betretungsverbot_nie_laenger_als_waffenverbot (a info z : Nat) :
    SPG.Betretungsverbot.ende a (.antrag info z) ≤ endeBefristet (beginn a none) none := by
  have h := SPG.Betretungsverbot.ende_hoechstens_vier_wochen a info z
  simpa [endeBefristet, beginn] using h

/-- Befund: Ohne Antrag auf einstweilige Verfügung endet das Betretungs- und Annäherungsverbot nach
    zwei Wochen, das vorläufige Waffenverbot gilt aber vier Wochen: es überdauert das
    Betretungsverbot um zwei Wochen. -/
theorem waffenverbot_ueberdauert_betretungsverbot_ohne_antrag (a : Nat) :
    SPG.Betretungsverbot.ende a .keinAntrag + 14 = endeBefristet (beginn a none) none := by
  simp [SPG.Betretungsverbot.ende, endeBefristet, beginn]

/-- Gegenbeispiele zu den Annahmen der beiden Sätze oben: Bei früherer Sicherstellung (Tag 8, Anordnung
    am Tag 10) endet das Waffenverbot am Tag 36, ein Betretungsverbot mit Antrag erst am Tag 38; bei
    Aufhebung oder Ausfolgung am Tag 20 endet es am Tag 20. -/
theorem annahmen_der_befunde_noetig :
    endeBefristet (beginn 10 (some 8)) none = 36 ∧
    SPG.Betretungsverbot.ende 10 (.antrag 11 38) = 38 ∧
    endeBefristet (beginn 10 none) (some 20) = 20 := by
  decide

/-- Issue #14 (teilweise): das Beispiel aus dem Issue. Betretungsverbot am Tag 10 angeordnet und am
    Tag 12 nach § 38a Abs 7 SPG aufgehoben, ohne Aufhebung des Waffenverbots durch die Behörde nach
    § 13 Abs 2 oder 3 und ohne Ausfolgung: Nach dem Wortlaut des Abs 4 (Modell) gilt das vorläufige
    Waffenverbot bis zum Tag 38. Die andere Lesart, das Waffenverbot ende mit der Aufhebung des
    Betretungsverbots, ergäbe den Tag 12 (`endeBefristet` mit Aufhebung am Tag 12); das Modell folgt ihr nicht,
    weil keine Entscheidung sie trägt. Beide Ausgänge liegen auseinander, die Frage ist offen. -/
theorem vorzeitige_aufhebung_betretungsverbot_beispiel :
    endeBefristet (beginn 10 none) none = 38 ∧ endeBefristet (beginn 10 none) (some 12) = 12 ∧
    dauer .betretungsverbot 10 none = .bisTag 38 := by
  decide

/-- Befund: Dauer je Anlass für ein konkretes Beispiel (Anordnung am Tag 10). -/
theorem dauer_je_anlass :
    dauer .betretungsverbot 10 none = .bisTag 38 ∧
    dauer .strafverfahrenNaheraum 10 none ≠ .bisTag 38 ∧
    dauer .einstweiligeVerfuegung 10 none ≠ .bisTag 38 := by
  decide

end AustrianLawLean.WaffG.Vorlaeufig
