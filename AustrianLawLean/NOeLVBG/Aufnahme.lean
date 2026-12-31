import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes-Vertragsbedienstetengesetz (NÖ LVBG): Aufnahme, Befristung, Tätigkeit nach dem Ausscheiden

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer `20000667`,
§ 4 (`LNO40029030`), § 7 (`LNO40006098`), § 9 (`LNO40006100`), § 10 (`LNO40058365`). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 4 Abs 1:** „Als Vertragsbedienstete dürfen nur Personen aufgenommen werden, bei denen folgende Voraussetzungen zutreffen:“ (lit a
  österreichische Staatsbürgerschaft, lit b „das vollendete 15. Lebensjahr“, lit c „die persönliche und fachliche Eignung für den
  beabsichtigten Dienst“). Satz nach lit c: „Wenn es sich nicht um Verwendungen handelt, die österreichischen Staatsbürgern vorbehalten
  sind (§ 9 Abs. 1), sind Staatsangehörige eines EU- oder EWR-Mitgliedstaates österreichischen Staatsbürgern gleichgestellt.“
* **§ 4 Abs 2:** „Wenn geeignete Bewerber nicht zur Verfügung stehen, kann von der Voraussetzung des Abs. 1 lit.a in begründeten
  Ausnahme- fällen abgesehen werden.“
* **§ 7 Abs 3:** „Das Dienstverhältnis gilt nur dann als auf bestimmte Zeit eingegangen, wenn es von vornherein auf die Besorgung einer
  bestimmten, zeitlich begrenzten Arbeit oder auf eine kalendermäßig bestimmte Zeit abgestellt ist.“
* **§ 7 Abs 4:** „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen worden ist, kann auf bestimmte Zeit zweimal verlängert werden;
  diese Verlängerungen dürfen jeweils sechs Monate nicht überschreiten. Wird das Dienstverhältnis darüber hinaus fortgesetzt, so wird es
  von da ab so angesehen, wie wenn es von Anfang an auf unbestimmte Zeit eingegangen worden wäre.“
* **§ 7 Abs 5:** „Abweichend von Abs. 4 können befristete Dienstverhältnisse im Dienstzweig 53 (Kindergartendienst) zweimal jeweils bis
  zur Dauer eines Kindergartenjahres verlängert werden.“
* **§ 10 Abs 5:** „Dem Vertragsbediensteten ist es für die Dauer von sechs Monaten nach Beendigung des Dienstverhältnisses untersagt, für
  einen Rechtsträger,“ Z 1 „der nicht der Kontrolle des Rechnungshofes, eines Landesrechnungshofes oder einer vergleichbaren
  internationalen oder ausländischen Kontrolleinrichtung unterliegt“, Z 2 „auf dessen Rechtsposition seine dienstlichen Entscheidungen im
  Zeitraum von zwölf Monaten vor der Auflösung des Dienstverhältnisses Einfluss hatten“, „tätig zu werden, wenn die Ausübung dieser
  Tätigkeit geeignet ist, das Vertrauen der Allgemeinheit in die sachliche Wahrnehmung seiner vormals dienstlichen Aufgaben zu
  beeinträchtigen.“ Folge: Schaden „pauschal in der Höhe des Dreifachen des für den letzten Monat des Dienstverhältnisses gebührenden
  Dienstbezuges zu ersetzen. Der Anspruch auf Erfüllung oder auf Ersatz eines weiteren Schadens ist ausgeschlossen.“
* **§ 10 Abs 6** (Ausnahmen): Z 1 „dadurch der Werdegang des Vertragsbediensteten unbillig erschwert wird“, Z 2 „der für den letzten
  Monat des Dienstverhältnisses gebührende Dienstbezug das Gehalt der Gehaltsstufe 16 der Gehaltsklasse 5 gemäß § 67 Abs. 3 NÖ LBG,
  nicht übersteigt“, Z 3 „das Land dem Vertragsbediensteten einen wichtigen Grund zur vorzeitigen Auflösung oder zur Kündigung des
  Dienstverhältnisses gegeben hat“, Z 4 „das Land das Dienstverhältnis beendet, sofern keiner der in den §§ 61 Abs. 2 lit.a) bis c) und
  lit.e) oder 63 Abs. 2 aufgezählten Gründe vorliegt“, Z 5 „ein auf bestimmte Zeit eingegangenes Dienstverhältnis endet.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse (seit 1. Juli 2006 gilt für das Land das NÖ Landes-Bedienstetengesetz, siehe
`AustrianLawLean.NOeLVBG.Kuendigung`). Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist; Sonderverträge (§ 3) können
abweichen.
Für Vertragslehrpersonen gilt § 7 Abs 3 mit den Ergänzungen des § 38 Abs 2 und 3 VBG 1948 (§ 69 Abs 2), die hier nicht modelliert sind; die
Befristungsprüfung ist auf sie nicht anzuwenden.

## Geltungsbeginn

Fassungen laut RIS (Abruf 28. 12. 2026): § 4 seit 30. 1. 2018 (Abs 1 und 2 wie seit 1. 1. 2015; neu ist nur Abs 3), § 7 und § 9 seit
1. 1. 2015, § 10 seit 17. 8. 2021 (Abs 5 und 6 wie seit 2015). Vor dem 1. 1. 2015 gibt es unter dieser Gesetzesnummer keine Fassung;
die Funktionen mit Datum sagen dann `none`, `art` ist ohne Datum und gilt für die Fassung seit 2015.

## Lesarten

* **§ 4 ist eine notwendige Voraussetzung** („nur … aufgenommen werden“): Das Ergebnis sagt, ob § 4 der Aufnahme entgegensteht, nie, dass
  die Person aufzunehmen ist.
* **§ 4 Abs 2 gegen § 9 Abs 1.** Abs 2 erlaubt das Absehen von der Staatsbürgerschaft. Für Verwendungen, die nach § 9 Abs 1
  ausschließlich Österreicherinnen und Österreichern zuzuweisen sind, wendet das Modell Abs 2 nicht an.
* **Überschreiten (§ 7 Abs 4).** Eine dritte Verlängerung oder eine Verlängerung über sechs Monate (Kindergartendienst: über
  ein Kindergartenjahr, hier zwölf Monate) führt dazu, dass die Fortsetzung darüber hinaus als unbefristet von Anfang an gilt. Das Modell
  prüft die tatsächlich geleisteten Verlängerungen.
* **Sechs Monate (§ 10 Abs 5):** Ein bloßer Zeitablauf, an dem keine Handlung hängt; das Ende verschiebt sich nicht auf einen Werktag.
  Der Tag, der sechs Monate nach dem letzten Tag des Dienstverhältnisses dieselbe Zahl trägt, ist noch verboten (§ 902 Abs 2 ABGB als
  Lesart). Nach einem Monatsletzten ist der Rest des sechsten Folgemonats `offen`.
* **‚Ein auf bestimmte Zeit eingegangenes Dienstverhältnis endet‘ (§ 10 Abs 6 Z 5).** Das Modell liest jedes Ende. Gegenlesart: nur
  der Zeitablauf (§ 60 Abs 1 Schlusssatz); dann bliebe etwa nach einer begründeten Entlassung aus einem befristeten Verhältnis das
  Verbot aufrecht.

## Rechtsprechung

Abgefragt am 28. 12. 2026 in den Entscheidungstexten (Justiz und Vwgh) mit ‚NÖ LVBG‘ (Justiz 28 Treffer beim OGH und 5 beim OLG Wien, Vwgh 1 Treffer) und mit ‚LVBG UND
Niederösterreich‘ samt Stichwort (Vorrückung 0, Sonderurlaub 1 je Gericht, befristet 1, Sonderzahlung 1 Justiz).

* **OGH 20. 2. 2002, 9 ObA 225/01f** (ECLI:AT:OGH0002:2002:009OBA00225.01F.0220.000): Eine zweite Verlängerung nach § 7 ist zulässig:
  die Verlängerungen »dürfen aber jeweils sechs Monate nicht überschreiten« (ECLI:AT:OGH0002:2002:009OBA00225.01F.0220.000).
  Das Modell: `art` mit zwei Verlängerungen ist `befristet` (`zwei_verlaengerungen_befristet`).

## Befunde

* Wer beim Ausscheiden höchstens das Gehalt nach Gehaltsklasse 5, Stufe 16 bezogen hat, ist vom Tätigkeitsverbot ausgenommen, gleich
  welche Entscheidungen vorher zu treffen waren.
* Läuft ein befristetes Verhältnis ab, löst das das Verbot nie aus (§ 10 Abs 6 Z 5). Bei vorzeitigem Ende gilt das nur nach der Lesart
  des Modells (siehe Lesarten, dort auch die Gegenlesart).

## Nicht modelliert

* § 4 Abs 3 (Strafregisterauskunft nach § 9 Abs 3 NÖ LBG vor dem Einsatz bei Kindern), die Einreihung (§§ 5, 6).
* § 7 Abs 1 und 2 (Ausfertigung und Mindestinhalt des Dienstvertrags), § 8 (Verpflichtungserklärung).
* § 9 Abs 1 Z 1 und 2 (welche Verwendungen vorbehalten sind: Eingabe), § 9 Abs 2 und 3 (Verwandte, Befangenheit).
* § 10 Abs 1 bis 4 und 7.
* Die Gleichstellung weiterer Personen bei § 4 Abs 1 lit a durch Unionsrecht oder Staatsverträge (etwa Schweiz, Familienangehörige;
  vgl § 72 Z 5 und 6): `staatsbuergerschaft` kennt nur die im § 4 genannten Gruppen.
-/

-- Modultabelle: §§ 4, 7 Abs 3 bis 5, 10 Abs 5 und 6 NÖ LVBG (Aufnahme, Befristung, Tätigkeit nach dem Ausscheiden) | `befristung_dritte_verlaengerung`, `verbot_nie_bei_befristet`

namespace AustrianLawLean.NOeLVBG.Aufnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die hier modellierten Fassungen gelten ab diesem Tag (siehe Geltungsbeginn). -/
def seit2015 : Datum := ⟨2015, 1, 1⟩

/-! ## Aufnahme (§ 4) -/

/-- Staatsangehörigkeit der Bewerberin oder des Bewerbers. -/
inductive Staat where
  | oesterreich
  | euOderEwr
  | dritt
  deriving DecidableEq, Repr

/-- Angaben für § 4. -/
structure Bewerbung where
  /-- Staatsangehörigkeit. -/
  staat : Staat
  /-- Geburtsdatum. -/
  geboren : Datum
  /-- Tag der Aufnahme. -/
  aufnahme : Datum
  /-- § 9 Abs 1: Ist die Verwendung österreichischen Staatsbürgern vorbehalten? -/
  vorbehalten : Bool
  /-- § 4 Abs 2: Stehen geeignete Bewerber nicht zur Verfügung und wird in einem begründeten Ausnahmefall abgesehen? -/
  ausnahmeAbs2 : Wertung := .offen
  /-- § 4 Abs 1 lit c: persönliche und fachliche Eignung samt Deutsch. -/
  eignung : Wertung := .offen

/-- § 4 Abs 1 lit a, Satz nach lit c und Abs 2: die Staatsbürgerschaft. -/
def staatsbuergerschaft (b : Bewerbung) : Wertung :=
  match b.staat with
  | .oesterreich => .ja
  | .euOderEwr => if b.vorbehalten then .nein else .ja
  | .dritt => if b.vorbehalten then .nein else b.ausnahmeAbs2

/-- § 4 Abs 1: Steht § 4 der Aufnahme nicht entgegen? `ja` heißt nur, dass keine der Voraussetzungen fehlt, nicht, dass aufgenommen
werden muss; `nein` heißt, dass eine fehlt. `none` vor dem Geltungsbeginn. -/
def voraussetzungenErfuellt (b : Bewerbung) : Option Wertung :=
  if Datum.lt b.aufnahme seit2015 then none
  else some ((Wertung.ofBool (Datum.vollendetAmAnfang b.geboren b.aufnahme 15)).und
    ((staatsbuergerschaft b).und b.eignung))

/-- Wer am Aufnahmetag noch nicht 15 ist, wird nach § 4 Abs 1 lit b nicht aufgenommen, was auch die Wertungen sind. -/
theorem unter_fuenfzehn (b : Bewerbung) (h : Datum.lt b.aufnahme seit2015 = false)
    (h15 : Datum.vollendetAmAnfang b.geboren b.aufnahme 15 = false) :
    voraussetzungenErfuellt b = some .nein := by
  unfold voraussetzungenErfuellt
  rw [h, h15]
  cases staatsbuergerschaft b <;> cases b.eignung <;> rfl

/-- Für eine vorbehaltene Verwendung hilft die Ausnahme des § 4 Abs 2 niemandem ohne österreichische Staatsbürgerschaft. -/
theorem vorbehalten_nur_oesterreich (b : Bewerbung) (hv : b.vorbehalten = true) (hs : b.staat ≠ .oesterreich) :
    staatsbuergerschaft b = .nein := by
  unfold staatsbuergerschaft
  cases h : b.staat <;> simp_all

example : voraussetzungenErfuellt ⟨.euOderEwr, ⟨2012, 3, 1⟩, ⟨2027, 3, 1⟩, false, .offen, .ja⟩ = some .ja := by decide
example : voraussetzungenErfuellt ⟨.euOderEwr, ⟨2012, 3, 2⟩, ⟨2027, 3, 1⟩, false, .offen, .ja⟩ = some .nein := by decide
example : voraussetzungenErfuellt ⟨.dritt, ⟨2000, 3, 2⟩, ⟨2027, 3, 1⟩, false, .offen, .ja⟩ = some .offen := by decide
example : voraussetzungenErfuellt ⟨.dritt, ⟨2000, 3, 2⟩, ⟨2027, 3, 1⟩, false, .ja, .ja⟩ = some .ja := by decide
example : voraussetzungenErfuellt ⟨.oesterreich, ⟨2000, 3, 2⟩, ⟨2014, 12, 31⟩, false, .nein, .ja⟩ = none := by decide
example : staatsbuergerschaft ⟨.euOderEwr, ⟨2000, 1, 1⟩, ⟨2027, 1, 1⟩, true, .ja, .ja⟩ = .nein :=
  vorbehalten_nur_oesterreich _ rfl (by decide)

/-! ## Befristung (§ 7 Abs 3 bis 5) -/

/-- Eine Verlängerung auf bestimmte Zeit: erster und letzter Tag. -/
structure Verlaengerung where
  /-- Erster Tag der Verlängerung. -/
  von : Datum
  /-- Letzter Tag der Verlängerung. -/
  bis : Datum

/-- § 7 Abs 4 und 5: Überschreitet die Verlängerung die erlaubte Dauer (sechs Monate, im Kindergartendienst ein Kindergartenjahr, hier
zwölf Monate) nicht? Der letzte zulässige Tag liegt vor dem Tag, der so viele Monate nach dem Beginn die gleiche Zahl trägt; fehlt
dieser Tag im Zielmonat, ist es dessen letzter Tag (§ 902 Abs 2 ABGB). -/
def dauerZulaessig (kindergarten : Bool) (v : Verlaengerung) : Bool :=
  let g := Datum.plusMonate v.von (if kindergarten then 12 else 6)
  if g.tag < v.von.tag then Datum.le v.bis g else Datum.lt v.bis g

/-- Beginn 31. August 2026: Der 28. Februar 2027 liegt noch in den sechs Monaten, der 1. März nicht. -/
example : dauerZulaessig false ⟨⟨2026, 8, 31⟩, ⟨2027, 2, 28⟩⟩ = true ∧
    dauerZulaessig false ⟨⟨2026, 8, 31⟩, ⟨2027, 3, 1⟩⟩ = false := by decide

/-- Die Art des Dienstverhältnisses. -/
inductive Art where
  /-- Gilt als auf bestimmte Zeit eingegangen. -/
  | befristet
  /-- Gilt nicht als befristet (§ 7 Abs 3) bzw. ab der Überschreitung wie von Anfang an unbefristet (§ 7 Abs 4). -/
  | unbefristet
  deriving DecidableEq, Repr

/-- § 7 Abs 3 bis 5: `bestimmt` heißt, das Verhältnis ist von vornherein auf eine bestimmte Arbeit oder eine kalendermäßig bestimmte
Zeit abgestellt; `verlaengerungen` sind die tatsächlich geleisteten Verlängerungen. -/
def art (bestimmt kindergarten : Bool) (verlaengerungen : List Verlaengerung) : Art :=
  if !bestimmt then .unbefristet
  else if decide (verlaengerungen.length ≤ 2) && verlaengerungen.all (dauerZulaessig kindergarten) then .befristet
  else .unbefristet

/-- § 7 Abs 4: Mit einer dritten Verlängerung gilt das Verhältnis als unbefristet, wie lang die einzelnen auch waren. -/
theorem befristung_dritte_verlaengerung (bestimmt kindergarten : Bool) (v : List Verlaengerung) (h : 3 ≤ v.length) :
    art bestimmt kindergarten v = .unbefristet := by
  have : ¬ v.length ≤ 2 := by omega
  unfold art
  simp [this]

/-- § 7 Abs 3: Ohne Abstellen auf Arbeit oder Kalenderzeit gibt es keine Befristung. -/
theorem ohne_bestimmung_unbefristet (kindergarten : Bool) (v : List Verlaengerung) :
    art false kindergarten v = .unbefristet := rfl

example : art true false
    [⟨⟨2027, 1, 1⟩, ⟨2027, 2, 1⟩⟩, ⟨⟨2027, 2, 2⟩, ⟨2027, 3, 1⟩⟩, ⟨⟨2027, 3, 2⟩, ⟨2027, 4, 1⟩⟩] = .unbefristet :=
  befristung_dritte_verlaengerung _ _ _ (by decide)
example : art false false [] = .unbefristet := ohne_bestimmung_unbefristet _ _
example : voraussetzungenErfuellt ⟨.oesterreich, ⟨2012, 3, 2⟩, ⟨2027, 3, 1⟩, false, .nein, .ja⟩ = some .nein :=
  unter_fuenfzehn _ (by decide) (by decide)
example : art true false [⟨⟨2027, 1, 1⟩, ⟨2027, 6, 30⟩⟩] = .befristet := by decide
example : art true false [⟨⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩⟩] = .unbefristet := by decide
/-- § 7 Abs 4, OGH 9 ObA 225/01f: Zwei Verlängerungen von höchstens sechs Monaten lassen das Verhältnis befristet. -/
theorem zwei_verlaengerungen_befristet (a b : Verlaengerung) (ha : dauerZulaessig false a = true) (hb : dauerZulaessig false b = true) :
    art true false [a, b] = .befristet := by
  simp [art, ha, hb]

example : art true false [⟨⟨2027, 1, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 7, 1⟩, ⟨2027, 12, 31⟩⟩] = .befristet :=
  zwei_verlaengerungen_befristet _ _ (by decide) (by decide)

example : art true true [⟨⟨2027, 9, 1⟩, ⟨2028, 8, 31⟩⟩, ⟨⟨2028, 9, 1⟩, ⟨2029, 8, 31⟩⟩] = .befristet := by decide
example : art true true [⟨⟨2027, 9, 1⟩, ⟨2028, 9, 1⟩⟩] = .unbefristet := by decide

/-! ## Tätigkeit nach dem Ausscheiden (§ 10 Abs 5 und 6) -/

/-- Wer das Dienstverhältnis beendet hat (für § 10 Abs 6 Z 4). -/
inductive Ende where
  /-- Das Land beendet; `grund` sagt, ob einer der Gründe des § 61 Abs 2 lit a bis c oder e oder des § 63 Abs 2 vorliegt. -/
  | durchLand (grund : Bool)
  /-- Anders: Zeitablauf, durch die oder den Bediensteten, einvernehmlich. -/
  | anders
  deriving DecidableEq, Repr

/-- Angaben für § 10 Abs 5 und 6. -/
structure Wechsel where
  /-- Letzter Tag des Dienstverhältnisses. -/
  ende : Datum
  /-- Tag, an dem die neue Tätigkeit ausgeübt wird. -/
  tag : Datum
  /-- § 10 Abs 5 Z 1: Unterliegt der neue Rechtsträger einer Rechnungshof-Kontrolle oder vergleichbaren Einrichtung? -/
  kontrolliert : Bool
  /-- § 10 Abs 5 Z 2: Hatten dienstliche Entscheidungen der letzten zwölf Monate Einfluss auf seine Rechtsposition? -/
  einfluss : Bool
  /-- § 10 Abs 5: Ist die Tätigkeit geeignet, das Vertrauen der Allgemeinheit zu beeinträchtigen? -/
  vertrauen : Wertung := .offen
  /-- § 10 Abs 6 Z 1: Wird der Werdegang unbillig erschwert? -/
  unbillig : Wertung := .offen
  /-- Dienstbezug für den letzten Monat in Cent. -/
  letzterBezug : Nat
  /-- Gehalt der Gehaltsstufe 16 der Gehaltsklasse 5 nach § 67 Abs 3 NÖ LBG in Cent (Eingabe). -/
  gehaltsgrenze : Nat
  /-- Wer beendet hat. -/
  art : Ende
  /-- § 10 Abs 6 Z 5: Ist das Dienstverhältnis auf bestimmte Zeit eingegangen (und nicht nach § 7 Abs 4 unbefristet geworden)? -/
  befristet : Bool
  /-- § 10 Abs 6 Z 3: Hat das Land einen wichtigen Grund zur vorzeitigen Auflösung oder zur Kündigung gegeben? -/
  landGabGrund : Bool

/-- § 10 Abs 5: Liegt der Tag im Zeitraum von sechs Monaten nach der Beendigung? Endete das Verhältnis an einem Monatsletzten und
liegt der Tag nach derselben Tageszahl sechs Monate später, aber noch in diesem Monat (30. September, 31. März), ist das `offen`. -/
def imZeitraum (ende tag : Datum) : Wertung :=
  let grenze := Datum.plusMonate ende 6
  if !Datum.lt ende tag then .nein
  else if Datum.le tag grenze then .ja
  else if (Datum.plusTage ende 1).tag == 1 && tag.jahr == grenze.jahr && tag.monat == grenze.monat then .offen
  else .nein

/-- § 10 Abs 6 Z 2 bis 5: eine Ausnahme, die aus den Tatsachen folgt. -/
def ausgenommen (w : Wechsel) : Bool :=
  decide (w.letzterBezug ≤ w.gehaltsgrenze) || w.landGabGrund || w.befristet ||
  (match w.art with
    | .durchLand grund => !grund
    | .anders => false)

/-- § 10 Abs 5 und 6: Ist die Tätigkeit untersagt? `ja` = nach § 10 Abs 5 untersagt, `nein` = § 10 Abs 5 untersagt sie nicht (andere
Verbote bleiben unberührt). Feststehende Ausschlüsse gehen offenen Wertungen vor. `none` vor dem Geltungsbeginn. -/
def untersagt (w : Wechsel) : Option Wertung :=
  if Datum.lt w.ende seit2015 then none
  else if w.kontrolliert || !w.einfluss || ausgenommen w then some .nein
  else some ((imZeitraum w.ende w.tag).und (w.vertrauen.und w.unbillig.nicht))

/-- § 10 Abs 5 Satz 2: pauschaler Schadenersatz bei Zuwiderhandeln, das Dreifache des Dienstbezugs des letzten Monats, in Cent; nur wenn
die Tätigkeit untersagt ist. Darüber hinaus gibt es keinen Anspruch auf Erfüllung oder weiteren Schaden. -/
def ersatz (w : Wechsel) : Option Nat :=
  if untersagt w = some .ja then some (3 * w.letzterBezug) else none

/-- § 10 Abs 6 Z 5: Endet ein auf bestimmte Zeit eingegangenes Verhältnis, gleich auf welche Weise, untersagt § 10 Abs 5 nichts. -/
theorem verbot_nie_bei_befristet (w : Wechsel) (h : w.befristet = true) (hs : Datum.lt w.ende seit2015 = false) :
    untersagt w = some .nein := by
  unfold untersagt
  simp [hs, ausgenommen, h]

/-- § 10 Abs 6 Z 2: Bei einem Bezug bis zur Grenze gibt es das Verbot nie. -/
theorem verbot_nie_bis_grenze (w : Wechsel) (h : w.letzterBezug ≤ w.gehaltsgrenze) (hs : Datum.lt w.ende seit2015 = false) :
    untersagt w = some .nein := by
  unfold untersagt
  simp [hs, ausgenommen, h]

/-- Beispielwechsel: Ende am 30. September 2026, Tätigkeit am 15. Februar 2027, das Land hat nicht beendet. -/
def beispielWechsel : Wechsel :=
  { ende := ⟨2026, 9, 30⟩, tag := ⟨2027, 2, 15⟩, kontrolliert := false, einfluss := true, vertrauen := .ja, unbillig := .nein,
    letzterBezug := 500000, gehaltsgrenze := 400000, art := .anders, befristet := false, landGabGrund := false }

example : untersagt beispielWechsel = some .ja := by decide
example : ersatz beispielWechsel = some 1500000 := by decide
example : untersagt { beispielWechsel with tag := ⟨2027, 3, 30⟩ } = some .ja := by decide
example : untersagt { beispielWechsel with tag := ⟨2027, 3, 31⟩ } = some .offen := by decide +kernel
example : untersagt { beispielWechsel with tag := ⟨2027, 4, 1⟩ } = some .nein := by decide +kernel
example : untersagt { beispielWechsel with tag := ⟨2026, 9, 30⟩ } = some .nein := by decide
example : untersagt { beispielWechsel with vertrauen := .offen } = some .offen := by decide
example : untersagt { beispielWechsel with art := .durchLand false } = some .nein := by decide
example : untersagt { beispielWechsel with art := .durchLand true } = some .ja := by decide
example : untersagt { beispielWechsel with landGabGrund := true } = some .nein := by decide
example : untersagt { beispielWechsel with letzterBezug := 400001 } = some .ja := by decide
example : untersagt { beispielWechsel with befristet := true } = some .nein := verbot_nie_bei_befristet _ rfl (by decide)
example : untersagt { beispielWechsel with letzterBezug := 400000 } = some .nein := verbot_nie_bis_grenze _ (by decide) (by decide)

end AustrianLawLean.NOeLVBG.Aufnahme
