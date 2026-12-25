import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.IO.Aufrechnung
import AustrianLawLean.IO.Glaeubigerversammlung
import AustrianLawLean.IO.Sanierung
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Abstimmung über den Sanierungsplan: Tagsatzung, Stimmen, Vertagung (§§ 143 bis 148a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 143 (`NOR40236978`), § 144 (`NOR40117966`), § 145 (`NOR40117967`), § 145a (`NOR40117968`), § 145b (`NOR40118031`), § 146 (`NOR40117969`), § 147 (`NOR40117970`), § 148 (`NOR40117971`), § 148a (`NOR40117972`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: die beiden Mehrheiten (§ 147 Abs 1) in `IO.Sanierung` (`abstimmung`), Stimmrecht und Forderungskauf (§§ 93, 94) in `IO.Glaeubigerversammlung`, Rechnung des Verwalters (§§ 121, 122) in `IO.Rechnungslegung`, Zustimmung der Gesellschafter oder Erben (§ 164, `NOR40117997`).

* **§ 143 Abs 1:** Wem der Plan nichts nimmt, „gebührt kein Stimmrecht“.
* **§ 144:** Für eine gemeinschaftliche Forderung gibt es „nur eine Stimme“, ebenso für mehrere Forderungen eines Gläubigers. Wer eine Forderung nach der Eröffnung gekauft hat und dafür stimmen darf, bekommt „auch die Stimme des Gläubigers“, dem sie vorher zustand.
* **§ 145:** Die Tagsatzung „darf nicht vor der Prüfungstagsatzung stattfinden“. Der Schuldner muss „persönlich“ kommen. Sonst „gilt der Antrag auf Abschluss eines Sanierungsplans als zurückgezogen“.
* **§ 145a:** Über einen geänderten Plan wird, wenn nicht alle stimmberechtigten Gläubiger da sind, nur abgestimmt, wenn er „nicht ungünstiger ist“.
* **§ 145b:** Der Verwalter legt „spätestens 14 Tage vor der Sanierungsplantagsatzung Rechnung“.
* **§ 146:** Vor der Abstimmung berichtet er über Lage, Ursachen und Aussichten.
* **§ 148:** Nahe Angehörige zählen „nur mitgezählt, wenn sie gegen den Vorschlag stimmen“.
* **§ 148a:** Drei Gründe für eine neue Tagsatzung.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 143 0/3, § 144 0/2, § 145 1/2, § 146 0/1, § 147 0/6, § 148a 0/4, §§ 145a, 145b und 148 je 0/0; VwGH und VfGH zur IO: je 0. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 9/22i, 8 Ob 104/08i, 8 Ob 102/21i, 8 Ob 133/17t, 8 Ob 237/98f, 8 Ob 162/09w.

* **OGH 8 Ob 9/22i, RS0133944** (2022): Wurde die Tagsatzung rechtzeitig öffentlich bekannt gemacht, »ist eine Verletzung der Pflicht zur besonderen Ladung sanktionslos«. Kommt der Schuldner nicht, gilt der Antrag als zurückgezogen, auch ohne Anwalt und ohne Belehrung.
* **OGH 8 Ob 104/08i, RS0124277** (zur KO, 2008), **8 Ob 102/21i** (2022): Wessen Forderung festgestellt ist, der hat ein gesetzliches Stimmrecht; eine Entscheidung darüber ist »weder erforderlich noch geboten«.
* **OGH 8 Ob 133/17t** (2017): Die drei Gründe des § 148a stehen für sich. Nach dem zweiten und dritten kann mehrmals vertagt werden. Ob über denselben Plan ein drittes Mal abgestimmt werden darf, ließ der OGH offen.
* **OGH 8 Ob 237/98f, RS0112862** (zur KO, 1999): Die neue Tagsatzung ist bekannt zu machen; eine Nachricht vom Vertreter des Schuldners genügt jedenfalls nicht, »wenn nicht einmal behauptet wird, dass die Vorschrift des § 113 ZPO eingehalten wurde«; sie hat auch »nicht das Gewicht einer gerichtlichen Ladung oder Bekanntmachung«. **RS0065262** (zur KO): Wer die Ladung wirklich bekommen hat, kann sich auf den Formfehler nicht berufen.
* **OGH RS0065248** (zur KO): Wird nur eine der Mehrheiten erreicht, hat der Schuldner Anspruch auf Vertagung; ohne Anwalt soll ihn das Gericht darauf hinweisen.
* **OGH 8 Ob 162/09w, RS0126288** (zum Zahlungsplan nach der KO, 2010): Der Schuldner kann nach dem Ausbleiben noch einen neuen Vorschlag machen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Seit 2010 genügt in beiden Zählungen die einfache Mehrheit.

## Befunde

* **Wer nicht hingeht, verliert den Plan** (`io_plan_ausbleiben`): Es genügt, dass die Tagsatzung öffentlich bekannt gemacht war.
* **Verschlechtern geht nur, wenn alle da sind** (`io_plan_aendern`).
* **Verwandte helfen nicht mit** (`io_plan_angehoerige`): Ihr Ja zählt nicht, ihr Nein schon. Anders, wenn sie die Forderung einem Fremden abgekauft haben, als der Schuldner schon zahlungsunfähig war.

## Auslegung

* **Stimmen aus gekauften Forderungen** (§ 144 Abs 3): Das Modell zählt je früherem Gläubiger eine Stimme dazu; mehrere gekaufte Forderungen desselben Gläubigers geben nur eine.
* **Sechs Monate** (§ 148): Tag des Erwerbs und Tag der Eröffnung werden wie in `IO.Aufrechnung.frueherAlsSechsMonate` verglichen; dort ist auch der Grenztag erklärt.
* **Ausnahme für den Kauf von Fremden** (§ 148 Satz 2): Sie betrifft nahe Angehörige. Ein Rechtsnachfolger hat seine Forderung von einem Angehörigen, für ihn passt sie nicht.
* **Entschuldigter Schuldner ohne Vertreter** (§ 145 Abs 3): Das Gesetz sagt nur, wann die Vertretung zulässig ist; das Modell antwortet `offen`.
* **Rechnung 14 Tage vor der Tagsatzung** (§ 145b Abs 1 Z 1): Die Frist wird zurückgerechnet. Fällt ihr Ende auf einen Sonntag oder Feiertag, ist offen, ob der Werktag davor maßgeblich ist (`Grundlagen.Fristende`). Die vier Wochen und die 14 Tage nach Abs 2 enden dagegen erst am nächsten Werktag (§ 126 Abs 2 ZPO).
* **Fehlender Bericht des Verwalters** (§ 146): Das Gesetz knüpft daran keine Folge; er kann ein Mangel nach § 153 Z 2 sein.
* **Ausbleiben ohne Bekanntmachung und Ladung** (§ 145 Abs 3): `offen`; 8 Ob 9/22i sagt nur, dass die Bekanntmachung genügt.
* **14 Tage für die Bemängelung** (§ 145b Abs 2): Der Beginn steht nicht im Gesetz. Das Modell verlangt den Tag als Eingabe.

## Zeitlicher Bereich

* §§ 143 bis 146, 148 und 148a gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`), § 147, wenn die Tagsatzung nach diesem Tag stattfand (§ 273 Abs 6). Die Funktionen kennen diese Stichtage nicht. § 143 wurde 2017 und 2021 nur sprachlich geändert (`NOR40117965`, `NOR40193995`).

**Frühjahr 2020:** Die 14 Tage für die Bemängelung der Rechnung (nicht die Frist, binnen deren das Gericht sie verlangt) rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Besondere Ladungen im Einzelnen, Abschrift des Antrags, Zustimmung der Gesellschafter oder Erben (§ 164 Abs 1), Stimmrecht des Pfandgläubigers an einer Forderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143, 144, 145, 145a, 145b, 146, 147, 148, 148a IO (Stimmrecht, Tagsatzung, Ausbleiben, geänderter Plan, Angehörige, Vertagung), OGH 8 Ob 9/22i, 8 Ob 104/08i, 8 Ob 133/17t | `io_plan_stimmrecht`, `io_plan_stimmenzahl`, `io_plan_gemeinschaft`, `io_plan_ablauf`, `io_plan_ausbleiben`, `io_plan_aendern`, `io_plan_rechnung`, `io_plan_nachrechnung`, `io_plan_bemaengeln`, `io_plan_angehoerige`, `io_plan_abstimmung_angehoerige`, `io_plan_vertagen`, `io_plan_neue_ladung`

namespace AustrianLawLean.IO.SanierungsplanTagsatzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Aufrechnung (frueherAlsSechsMonate)
open AustrianLawLean.IO.Glaeubigerversammlung (Erwerb stimmrecht)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer stimmt mit, und wie oft (§§ 143, 144) -/

/-- § 143 mit RS0124277: Darf der Gläubiger über den Plan abstimmen? `abbruch`: Der Plan nimmt ihm etwas. `festgestellt`: Seine Forderung ist festgestellt. Bei einer nicht festgestellten kommt es auf § 93 an.
    * @key p143/abs1
    * @nicht-modelliert p143/abs2: Verweis auf § 93, siehe `IO.Glaeubigerversammlung`. -/
def abstimmen (abbruch festgestellt : Bool) : Ausgang := if !abbruch then .ausgeschlossen else if festgestellt then .besteht else .offen

/-- Wer voll bezahlt wird, stimmt nicht mit. -/
theorem io_plan_stimmrecht : abstimmen true true = .besteht ∧ abstimmen false true = .ausgeschlossen ∧ abstimmen false false = .ausgeschlossen ∧ abstimmen true false = .offen := by
  decide

/-- § 144 Abs 3 mit § 94: Wie viele Stimmen hat ein Gläubiger nach Köpfen? `eigene`: Zahl seiner Forderungen, die ihm schon vor der Eröffnung zustanden. `gekauft`: später abgetretene Forderungen, je mit einer Nummer für den früheren Gläubiger und der Art des Erwerbs.
    * @key p144/abs3/satz1
    * @key p144/abs3/satz2 -/
def stimmenzahl (bekanntmachung : Datum) (eigene : Nat) (gekauft : List (Nat × Erwerb)) : Nat :=
  min eigene 1 + ((gekauft.filter fun k => stimmrecht bekanntmachung k.2 = .besteht).map (·.1)).eraseDups.length

/-- Eröffnet am 1. März 2027. Drei eigene Forderungen: eine Stimme. Ein Kauf danach bringt nur dann eine Stimme, wenn die Pflicht dazu schon vorher bestand. -/
theorem io_plan_stimmenzahl :
    let s := stimmenzahl ⟨2027, 3, 1⟩
    let frei : Erwerb := .abtretung ⟨2027, 5, 1⟩ none
    let gebunden : Erwerb := .abtretung ⟨2027, 5, 1⟩ (some ⟨2027, 2, 1⟩)
    s 3 [] = 1 ∧ s 0 [] = 0 ∧ s 1 [(7, frei)] = 1 ∧ s 1 [(7, gebunden)] = 2 ∧ s 1 [(7, gebunden), (7, gebunden)] = 2 ∧ s 1 [(7, gebunden), (8, gebunden)] = 3 ∧ s 0 [(7, gebunden)] = 1 := by
  decide

/-- § 144 Abs 1 und 2: Stimmen mehrerer Personen mit einer gemeinschaftlichen Forderung. `einheitlich`: Die Forderung war bis zur Eröffnung eine einzige. `einig`: Sie haben sich geeinigt, wie sie stimmen. `personen`: ihre Zahl.
    * @key p144/abs1/satz1
    * @key p144/abs2
    * @nicht-modelliert p144/abs1/satz2: Forderung, an der ein Pfandrecht besteht. -/
def gemeinschaftsstimmen (einheitlich einig : Bool) (personen : Nat) : Nat := if !einheitlich then personen else if einig then 1 else 0

/-- Drei Erben einer Forderung haben eine Stimme, und keine, wenn sie streiten. -/
theorem io_plan_gemeinschaft : gemeinschaftsstimmen true true 3 = 1 ∧ gemeinschaftsstimmen true false 3 = 0 ∧ gemeinschaftsstimmen false false 3 = 3 := by
  decide

/-! ## Die Tagsatzung (§§ 145, 145a, 146) -/

/-- §§ 145 Abs 1, 145a, 146: Darf abgestimmt werden? `bericht`: Der Verwalter hat berichtet; fehlt der Bericht, nennt das Gesetz keine Folge, und es kommt darauf an, ob der Mangel erheblich ist (`IO.SanierungsplanBestaetigung.zuVersagen`). `zugelassen`: Ergebnis zu einem geänderten Vorschlag, siehe `geaendert`; bei unverändertem Plan `.besteht`.
    * @key p145/abs1/satz1
    * @key p146/t1
    * @nicht-modelliert p145/abs1/satz2: Verbindung mit der Rechnungslegungstagsatzung.
    * @nicht-modelliert p145/abs2: Bekanntmachung, Ladungen und Abschriften im Einzelnen. -/
def abstimmungZulaessig (pruefungstagsatzung tagsatzung : Datum) (bericht : Bool) (zugelassen : Ausgang) : Ausgang :=
  if Datum.lt tagsatzung pruefungstagsatzung then .ausgeschlossen else if !bericht && zugelassen = .besteht then .nichtGeregelt else zugelassen

/-- Am Tag der Prüfungstagsatzung geht es schon, vorher nicht. -/
theorem io_plan_ablauf :
    let a := abstimmungZulaessig ⟨2027, 5, 10⟩
    a ⟨2027, 5, 10⟩ true .besteht = .besteht ∧ a ⟨2027, 5, 9⟩ true .besteht = .ausgeschlossen ∧ a ⟨2027, 5, 11⟩ false .besteht = .nichtGeregelt ∧ a ⟨2027, 5, 11⟩ false .ausgeschlossen = .ausgeschlossen ∧ a ⟨2027, 5, 11⟩ true .ausgeschlossen = .ausgeschlossen := by
  decide

/-- Wer für den Schuldner zur Tagsatzung kommt. -/
inductive Erscheinen where
  /-- Er selbst. -/
  | persoenlich
  /-- Nur ein Bevollmächtigter. -/
  | vertreter
  /-- Niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- Was daraus folgt. -/
inductive Folge where
  /-- Es wird verhandelt und abgestimmt. -/
  | verhandeln
  /-- Der Antrag gilt als zurückgezogen. -/
  | zurueckgezogen
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 145 Abs 3 mit 8 Ob 9/22i: `angekuendigt`: Die Tagsatzung war rechtzeitig öffentlich bekannt gemacht, oder der Schuldner hat eine Ladung des Gerichts bekommen. `entschuldigt`: Der Schuldner war aus wichtigen Gründen verhindert, und das Gericht hat sein Ausbleiben für gerechtfertigt erklärt.
    * @key p145/abs3/satz1
    * @key p145/abs3/satz2
    * @key p145/abs3/satz3 -/
def ausbleiben (e : Erscheinen) (angekuendigt entschuldigt : Bool) : Folge :=
  match e with
  | .persoenlich => .verhandeln
  | .vertreter => if entschuldigt then .verhandeln else if angekuendigt then .zurueckgezogen else .offen
  | .niemand => if angekuendigt && !entschuldigt then .zurueckgezogen else .offen

/-- Den Anwalt allein zu schicken genügt nur mit Entschuldigung. Hat der Schuldner weder durch Bekanntmachung noch durch Ladung von der Tagsatzung erfahren können, ist die Folge offen. -/
theorem io_plan_ausbleiben :
    ausbleiben .persoenlich true false = .verhandeln ∧ ausbleiben .vertreter true false = .zurueckgezogen ∧ ausbleiben .vertreter true true = .verhandeln ∧ ausbleiben .vertreter false false = .offen ∧ ausbleiben .vertreter false true = .verhandeln ∧
    ausbleiben .niemand true false = .zurueckgezogen ∧ ausbleiben .niemand true true = .offen ∧ ausbleiben .niemand false false = .offen ∧ ausbleiben .niemand false true = .offen := by
  decide

/-- § 145a: Darf über einen in der Tagsatzung geänderten oder neuen Plan abgestimmt werden? `alleAnwesend`: Alle stimmberechtigten Insolvenzgläubiger sind da. `unguenstiger`: Er ist für die Gläubiger ungünstiger.
    * @key p145a/t1 -/
def geaendert (alleAnwesend : Bool) (unguenstiger : Wertung) : Ausgang := befugnis ((Wertung.ofBool alleAnwesend).oder unguenstiger.nicht)

/-- Mehr bieten geht immer. -/
theorem io_plan_aendern : geaendert false .nein = .besteht ∧ geaendert false .ja = .ausgeschlossen ∧ geaendert true .ja = .besteht ∧ geaendert false .offen = .offen ∧ geaendert true .offen = .besteht := by
  decide

/-! ## Rechnung des Verwalters (§ 145b) -/

/-- § 145b Abs 1 Z 1: Kam die Rechnung rechtzeitig?
    * @key p145b/abs1/z1
    * @nicht-modelliert p145b/abs1/satz1: Einleitungssatz.
    * @nicht-modelliert p145b/abs1/z2: Ergänzung in der Tagsatzung. -/
def rechnungRechtzeitig (rechnung tagsatzung : Datum) : Wertung := (Fristfunktion.rueckwaerts.ende (argKalender .offen) (tagsatzung.toTag - 14)).rechtzeitig rechnung.toTag

/-- Tagsatzung am 15. Juni 2027: Rechnung bis 1. Juni. Tagsatzung am 9. November: Der 26. Oktober ist ein Feiertag; ob es am Feiertag selbst noch reicht, ist offen, am 25. reicht es. -/
theorem io_plan_rechnung :
    rechnungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧ rechnungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 15⟩ = .nein ∧ rechnungRechtzeitig ⟨2027, 10, 26⟩ ⟨2027, 11, 9⟩ = .offen ∧ rechnungRechtzeitig ⟨2027, 10, 25⟩ ⟨2027, 11, 9⟩ = .ja := by
  decide +kernel

/-- § 145b Abs 2 Satz 1: Muss der Verwalter für die Zeit bis zur Rechtskraft noch eine Rechnung legen? `beantragt`: Der Schuldner hat es in der Tagsatzung beantragt. `verlangt`: Tag, an dem das Gericht es verlangt.
    * @key p145b/abs2/satz1 -/
def weitereRechnung (beantragt : Bool) (rechtskraft : Datum) (verlangt : Option Datum) : Ausgang :=
  if beantragt || verlangt.any (fun v => v.toTag ≤ AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde (argKalender .offen) rechtskraft.toTag 28) then .besteht else .ausgeschlossen

/-- Rechtskraft am 1. Juli 2027: Das Gericht kann es bis 29. Juli verlangen. Rechtskraft am Samstag, 10. Juli: Die vier Wochen enden am Samstag, 7. August, es geht also bis Montag, 9. August. Rechtskraft am 28. September: Der 26. Oktober ist ein Feiertag, es zählt noch der 27. -/
theorem io_plan_nachrechnung :
    let r := ⟨2027, 7, 1⟩
    weitereRechnung true r none = .besteht ∧ weitereRechnung false r none = .ausgeschlossen ∧ weitereRechnung false r (some ⟨2027, 7, 29⟩) = .besteht ∧ weitereRechnung false r (some ⟨2027, 7, 30⟩) = .ausgeschlossen ∧
    weitereRechnung false ⟨2027, 7, 10⟩ (some ⟨2027, 8, 9⟩) = .besteht ∧ weitereRechnung false ⟨2027, 7, 10⟩ (some ⟨2027, 8, 10⟩) = .ausgeschlossen ∧ weitereRechnung false ⟨2027, 9, 28⟩ (some ⟨2027, 10, 27⟩) = .besteht := by
  decide +kernel

/-- § 145b Abs 2 Satz 2: Muss das Gericht über diese weitere Rechnung entscheiden? `beginn`: Tag, ab dem die 14 Tage laufen. `bemaengelt`: Tag, an dem der Schuldner Mängel rügt.
    * @key p145b/abs2/satz2
    * @nicht-modelliert p145b/abs2/satz3: Entfall der Verhandlung. -/
def ueberRechnungEntscheiden (beginn : Datum) (bemaengelt : Option Datum) : Ausgang :=
  if bemaengelt.any (fun b => b.toTag ≤ tagesfristEnde (argKalender .offen) beginn.toTag 14) then .besteht else .ausgeschlossen

/-- Nur auf rechtzeitige Rüge. -/
theorem io_plan_bemaengeln : ueberRechnungEntscheiden ⟨2027, 6, 1⟩ (some ⟨2027, 6, 15⟩) = .besteht ∧ ueberRechnungEntscheiden ⟨2027, 6, 1⟩ (some ⟨2027, 6, 16⟩) = .ausgeschlossen ∧ ueberRechnungEntscheiden ⟨2027, 6, 1⟩ none = .ausgeschlossen ∧ ueberRechnungEntscheiden ⟨2027, 6, 5⟩ (some ⟨2027, 6, 21⟩) = .besteht := by
  decide +kernel

/-! ## Nahe Angehörige (§ 148) -/

/-- In welcher Beziehung der Gläubiger zum Schuldner steht. -/
inductive Naehe where
  /-- Kein naher Angehöriger, und er hat die Forderung auch nicht von einem. -/
  | fremd
  /-- Naher Angehöriger (§ 32). `vonFremdemNachher`: Er hat die Forderung nach Eintritt der Zahlungsunfähigkeit von jemandem erworben, der kein naher Angehöriger ist. -/
  | angehoerig (vonFremdemNachher : Bool)
  /-- Er hat die Forderung an diesem Tag von einem nahen Angehörigen erworben. -/
  | rechtsnachfolger (erworben : Datum)
  deriving DecidableEq, Repr

/-- § 148: Zählt dieser Gläubiger nur mit, wenn er dagegen stimmt? `eroeffnung`: Tag der Bekanntmachung der Eröffnung.
    * @key p148/t1/satz1
    * @key p148/t1/satz2 -/
def nurDagegen (eroeffnung : Datum) : Naehe → Wertung
  | .fremd => .nein
  | .angehoerig vonFremdemNachher => Wertung.ofBool (!vonFremdemNachher)
  | .rechtsnachfolger erworben => (frueherAlsSechsMonate eroeffnung erworben).nicht

/-- Eröffnet am 1. September 2027. Wer die Forderung der Schwester im Juni gekauft hat, wird wie sie behandelt; wer sie im Jänner gekauft hat, nicht. -/
theorem io_plan_angehoerige :
    let n := nurDagegen ⟨2027, 9, 1⟩
    n .fremd = .nein ∧ n (.angehoerig false) = .ja ∧ n (.angehoerig true) = .nein ∧ n (.rechtsnachfolger ⟨2027, 6, 1⟩) = .ja ∧ n (.rechtsnachfolger ⟨2027, 1, 10⟩) = .nein := by
  decide +kernel

/-- Der Bruder stimmt mit 50.000 Euro zu, ein Lieferant mit 10.000, einer mit 20.000 dagegen: abgelehnt. Hat der Bruder seine Forderung einem Fremden abgekauft, als schon Zahlungsunfähigkeit bestand, zählt er mit: angenommen. -/
theorem io_plan_abstimmung_angehoerige :
    let a := fun n : Naehe => Sanierung.abstimmung [⟨5000000, true, true, nurDagegen ⟨2027, 9, 1⟩ n = .ja⟩, ⟨1000000, true, true, false⟩, ⟨2000000, true, false, false⟩]
    a (.angehoerig false) = .abgelehnt ∧ a (.angehoerig true) = .angenommen := by
  decide +kernel

/-! ## Vertagung (§§ 147 Abs 2, 148a) -/

/-- Grund für eine neue Tagsatzung. -/
inductive Vertagungsgrund where
  /-- Nur eine der beiden Mehrheiten wurde erreicht. `begehrt`: Der Schuldner verlangt es vor Schluss der Tagsatzung. `schonWiederholt`: Über denselben Plan wurde deshalb schon einmal neu abgestimmt. -/
  | eineMehrheit (begehrt schonWiederholt : Bool)
  /-- Über den geänderten oder neuen Vorschlag durfte nicht abgestimmt werden. `zulaessig`: Er ist an sich zulässig. -/
  | nichtZugelassen (zulaessig : Bool)
  /-- Es ist zu erwarten, dass die Vertagung zur Annahme führt. -/
  | annahmeErwartet (w : Wertung)
  deriving DecidableEq, Repr

/-- §§ 147 Abs 2, 148a Abs 1 mit 8 Ob 133/17t: Kann vertagt werden?
    * @key p147/abs2
    * @key p148a/abs1/satz1
    * @key p148a/abs1/z1
    * @key p148a/abs1/z2
    * @key p148a/abs1/z3
    * @nicht-modelliert p147/abs1: Die beiden Mehrheiten, siehe `IO.Sanierung.abstimmung`.
    * @nicht-modelliert p147/abs3: In der neuen Tagsatzung sind die Gläubiger an ihre erste Erklärung nicht gebunden. -/
def vertagen : Vertagungsgrund → Ausgang
  | .eineMehrheit begehrt schonWiederholt => if !begehrt then .ausgeschlossen else if schonWiederholt then .offen else .besteht
  | .nichtZugelassen zulaessig => if zulaessig then .besteht else .ausgeschlossen
  | .annahmeErwartet w => befugnis w

/-- Der Schuldner muss es selbst verlangen, und zwar noch in der Tagsatzung. -/
theorem io_plan_vertagen :
    vertagen (.eineMehrheit true false) = .besteht ∧ vertagen (.eineMehrheit false false) = .ausgeschlossen ∧ vertagen (.eineMehrheit true true) = .offen ∧ vertagen (.eineMehrheit false true) = .ausgeschlossen ∧ vertagen (.nichtZugelassen true) = .besteht ∧ vertagen (.nichtZugelassen false) = .ausgeschlossen ∧ vertagen (.annahmeErwartet .ja) = .besteht ∧ vertagen (.annahmeErwartet .nein) = .ausgeschlossen := by
  decide

/-- Wie ein Gläubiger von der neuen Tagsatzung erfahren hat. -/
inductive Nachricht where
  /-- Durch öffentliche Bekanntmachung. -/
  | bekanntmachung
  /-- Durch eine Ladung des Gerichts, die er wirklich bekommen hat. -/
  | ladungErhalten
  /-- Mündlich in der Tagsatzung, in der er anwesend war, ohne öffentliche Bekanntmachung. -/
  | nurMuendlich
  /-- Nur durch eine Mitteilung des Schuldners oder seines Vertreters. `nach113ZPO`: Der Vertreter hat dabei § 113 ZPO eingehalten. -/
  | vomSchuldner (nach113ZPO : Bool)
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- § 148a Abs 2 mit RS0112862 und RS0065262: Muss er die neue Tagsatzung gegen sich gelten lassen? Das Gericht hat sie „mündlich bekanntzugeben und öffentlich bekanntzumachen“. Was gilt, wenn nur die mündliche Bekanntgabe geschehen ist, sagt das Gesetz nicht.
    * @key p148a/abs2/satz1
    * @nicht-modelliert p148a/abs2/satz2: Hinweis auf den geänderten Vorschlag. -/
def neueTagsatzungWirkt : Nachricht → Wertung
  | .bekanntmachung | .ladungErhalten => .ja
  | .nurMuendlich | .vomSchuldner true => .offen
  | .vomSchuldner false | .keine => .nein

/-- Der Anruf des Schuldners ersetzt die Bekanntmachung nicht. -/
theorem io_plan_neue_ladung : neueTagsatzungWirkt .bekanntmachung = .ja ∧ neueTagsatzungWirkt .ladungErhalten = .ja ∧ neueTagsatzungWirkt .nurMuendlich = .offen ∧ neueTagsatzungWirkt (.vomSchuldner true) = .offen ∧ neueTagsatzungWirkt (.vomSchuldner false) = .nein ∧ neueTagsatzungWirkt .keine = .nein := by
  decide

end AustrianLawLean.IO.SanierungsplanTagsatzung
