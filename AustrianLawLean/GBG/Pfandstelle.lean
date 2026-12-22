import AustrianLawLean.GBG.Grundbuchsfristen

/-!
# Freie Pfandstelle: Rangvorbehalt und bedingtes neues Pfandrecht (GBG §§ 58, 59)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 58 (`NOR12025573`), § 59 (`NOR12025574`).

Zitate:
* **§ 58 GBG:**
  * § 58 Abs 1 Satz 1: „Im Falle der Löschung des Pfandrechtes kann der Eigentümer zugleich die Anmerkung im Grundbuch erwirken, daß die Eintragung eines neuen Pfandrechtes im Rang und bis zur Höhe des gelöschten Pfandrechtes binnen drei Jahren nach der Bewilligung der Anmerkung vorbehalten bleibt.“
  * § 58 Abs 1 Satz 2: „Dieser Vorbehalt ist im Fall eines Eigentumswechsels zugunsten des neuen Eigentümers wirksam.“
  * § 58 Abs 2: „Diese Bestimmung ist sinngemäß anzuwenden, wenn die neue Forderung an die Stelle zweier oder mehrerer im Rang unmittelbar aufeinanderfolgender Hypothekarforderungen treten soll.“
* **§ 59 GBG:**
  * § 59 Abs 1: „Der Eigentümer einer Liegenschaft kann begehren, daß im Rang und bis zur Höhe eines auf der Liegenschaft haftenden Pfandrechtes das Pfandrecht für eine neue Forderung mit der Beschränkung eingetragen werde, daß es Rechtswirksamkeit erlangt, wenn binnen einem Jahr nach der Bewilligung der Eintragung des neuen Pfandrechtes die Löschung des älteren Pfandrechtes einverleibt wird.“
  * § 59 Abs 2: „Der Eintritt dieser Bedingung ist im öffentlichen Buch zugleich mit der Löschung des älteren Pfandrechtes anzumerken.“
  * § 59 Abs 3: „Wenn innerhalb der Frist nicht um die Löschung angesucht oder wenn die Löschung nicht bewilligt wird, erlischt das neue Pfandrecht mit dem Ablauf der Frist und ist samt allen darauf bezüglichen Eintragungen von Amts wegen zu löschen.“
  * § 59 Abs 4: „Zur Anbringung des Gesuches um Löschung des älteren Pfandrechtes ist außer dem Hypothekarschuldner auch der Gläubiger berechtigt, zu dessen Gunsten das Pfandrecht für die neue Forderung eingetragen ist.“
  * § 59 Abs 5: „Ist das ältere Pfandrecht belastet, so wird das in dessen Rang eingetragene neue Pfandrecht nur unter der weiteren Bedingung (Abs. 1) rechtswirksam, daß die Belastung gelöscht oder mit Zustimmung der Beteiligten auf das eingetragene neue Pfandrecht übertragen wird.“
  * § 59 Abs 6: „Haftet das ältere Pfandrecht simultan auf mehreren Grundbuchsobjekten, so wird das neue Pfandrecht nur unter der weiteren Bedingung (Abs. 1) rechtswirksam, daß das ältere Pfandrecht auf sämtlichen Grundbuchsobjekten gelöscht wird.“
  * § 59 Abs 7: „Die Bestimmungen der Abs. 1 bis 6 sind sinngemäß anzuwenden, wenn die neue Forderung an die Stelle zweier oder mehrerer im Rang unmittelbar aufeinanderfolgender Hypothekarforderungen treten soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 58 ein Treffer, § 59 zwei.

* § 59, OGH **RS0107989** (`ECLI:AT:OGH0002:1997:RS0107989`): Lesart zu § 59 Abs 4 (`antragsbefugt59`): nur der Eigentümer, mit den gesetzlichen Ausnahmen. »Das dem Liegenschaftseigentümer durch § 469 letzter Satz ABGB eingeräumte Verfügungsrecht über eine freigewordene Pfandstelle verlangt, nur eben diesem Liegenschaftseigentümer das Recht auf Löschung einer Hypothek einzuräumen. Die gesetzlichen Ausnahmen von diesem Grundsatz, etwa die Vorschrift des § 59 Abs 4 GBG über die Antragslegitimation des bedingt eingetragenen neuen Gläubigers, belegen diese Rechtsansicht durch einen Umkehrschluss.«
* § 59, OGH **RS0015195** (`ECLI:AT:OGH0002:1957:RS0015195`): Zur Einwilligung des Eigentümers, nur zitiert. »Die Erklärung des Liegenschaftseigentümers in der Hypothekar-Schuldurkunde, er erteile gleichzeitig auch die Einwilligung zur Einverleibung der Übertragung eines im C-Blatt haftenden Pfandrechtes auf die Forderung des Hypothekargläubigers und Antragstellers, ist nichts anderes als eine Aufsandungserklärung i.S. des § 32 Abs 1 lit b GBG. Diese Erklärung begreift die Ermächtigung zu einem Einschreiten im Namen der nach § 59 Abs 1 GBG allein antragsberechtigten Liegenschaftseigentümers nicht in sich. Auch aus der bei Aufsandungserklärungen üblicherweise gebrauchten Wendung "ohne mein ferneres Einvernehmen", kann die Einschreiterbefugnis des Antragstellers nicht erschlossen werden.«

Nicht übernommen: RS0105836 (Gutachten zur III. Teilnovelle).

**VwGH und VfGH:** Rechtssätze zu diesen Paragraphen abgefragt am 22. Dezember 2026, keine Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 59 Abs 1 verlangt die Einverleibung der Löschung binnen einem Jahr, Abs 3 stellt darauf ab, ob innerhalb der Frist um die Löschung angesucht wird. Gerechnet wird
  nach Abs 3 (Ansuchen in der Frist, Bewilligung danach möglich).

## Befunde

* **Vorbehalt drei Jahre, bis zur Höhe (`vorbehalt_58_grenzen`).**
* **Ein Jahr, sonst erloschen (`neues_pfandrecht_59`).**

## Annahmen

* ‚Binnen drei Jahren‘ und ‚binnen einem Jahr‘ laufen ab der Bewilligung; ein freier Endtag rückt (`GBG.Grundbuchsfristen.fristGB`, OGH RS0060996).
* Die Gläubigerzustimmungen (§ 59 Abs 5) sind Tatsachen.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`stand59`): 19 Mutanten, 16 gültig,
16 getötet, 0 überlebt, 3 ungültig.

## Nicht modelliert

Die Form der Anmerkung des Bedingungseintritts (§ 59 Abs 2), §§ 469, 469a ABGB (Verfügung über die freie Pfandstelle).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58, 59 GBG, OGH RS0107989 | `vorbehalt_58_grenzen`, `neues_pfandrecht_59`, `pfandstellen_zusammen`

/-! @nicht-modelliert 10001941/p59/abs2: Anmerkung des Bedingungseintritts zugleich mit der Löschung, Vollzugsregel. -/

/-! @nicht-modelliert 10001941/p58/abs1/satz2: Zu wessen Gunsten der Vorbehalt nach einem Eigentumswechsel wirkt (des neuen Eigentümers): eine Zuordnung
    ohne eigene Entscheidung. -/

namespace AustrianLawLean.GBG.Pfandstelle

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen

/-- § 58 Abs 1 Satz 1: Kann der Eigentümer den Vorbehalt anmerken lassen? Zugleich mit der Löschung des Pfandrechtes; sonst sagt § 58 nichts.
    @key 10001941/p58/abs1/satz1 -/
def vorbehaltAnmerkbar58 (mitLoeschungDesPfandrechtes : Bool) : Wertung := if mitLoeschungDesPfandrechtes then .ja else .offen

/-- § 58 Abs 1 Satz 1 mit Abs 2: Der Höchstbetrag des Vorbehalts: das gelöschte Pfandrecht, bei zwei oder mehreren im Rang unmittelbar aufeinanderfolgenden ihre
    Summe; sonst `none` (nicht geregelt). Cent.
    @key 10001941/p58/abs2
    @key 10001941/p59/abs7 -/
def pfandstellenHoehe (geloescht : List Nat) (unmittelbarAufeinanderfolgend : Bool) : Option Nat :=
  if geloescht.length = 1 || (1 < geloescht.length && unmittelbarAufeinanderfolgend) then some geloescht.sum else none

/-- § 58 Abs 1 Satz 1: Bis zu welchem Betrag nimmt ein neues Pfandrecht den Rang ein (‚bis zur Höhe‘)? Das Kleinere aus neuem Betrag und Höhe der
    Pfandstelle; ohne Höhe `none`. Binnen drei Jahren: `vorbehaltInFrist58`.
    * Stelle § 58 Abs 1 Satz 1. -/
def betragImRang58 (hoehe : Option Nat) (neuerBetrag : Nat) : Option Nat := hoehe.map (min neuerBetrag)

/-- § 58 Abs 1 Satz 1: Ist die Eintragung innerhalb von drei Jahren nach der Bewilligung der Anmerkung?
    * Stelle § 58 Abs 1 Satz 1. -/
def vorbehaltInFrist58 (bewilligungDerAnmerkung gesuch : Datum) : Wertung :=
  fristGB (Datum.plusJahre bewilligungDerAnmerkung 3) gesuch

/-- § 59 Abs 4: Wer kann um die Löschung des älteren Pfandrechtes ansuchen? Der Hypothekarschuldner und der Gläubiger des neuen Pfandrechtes (nach RS0107989
    sonst niemand).
    @key 10001941/p59/abs4 -/
def antragsbefugt59 (schuldner glaeubigerNeu : Bool) : Bool := schuldner || glaeubigerNeu

/-- Die Lage des neuen Pfandrechtes nach § 59. -/
structure Lage59 where
  /-- Tag der Bewilligung der Eintragung des neuen Pfandrechtes. -/
  bewilligung : Datum
  /-- Tag des Gesuches um Löschung des älteren; `none`: keines. -/
  gesuch : Option Datum
  /-- Entscheidung über das Gesuch: `none` noch offen. -/
  loeschungBewilligt : Option Bool
  /-- Ist das ältere Pfandrecht belastet? -/
  belastet : Bool
  belastungGeloeschtOderUebertragen : Bool
  /-- Haftet es simultan auf mehreren Objekten? -/
  simultan : Bool
  aufAllenObjektenGeloescht : Bool

/-- Zustand des neuen Pfandrechtes. -/
inductive Stand59 where
  | rechtswirksam
  /-- Die Frist läuft oder das Gesuch ist noch nicht erledigt. -/
  | schwebend
  /-- Erloschen mit Ablauf der Frist, von Amts wegen zu löschen. -/
  | erloschen
  /-- Die Löschung ist erfolgt, aber eine weitere Bedingung (Abs 5, 6) fehlt. -/
  | nichtRechtswirksam
  | offen
  deriving DecidableEq, Repr

/-- § 59 Abs 1, 3, 5 und 6: Stand des neuen Pfandrechtes an diesem Tag. Ohne Gesuch, mit Gesuch nach der Jahresfrist oder bei abgewiesener Löschung erlischt es
    ‚mit dem Ablauf der Frist‘; bis dahin schwebt es (ein neues Gesuch ist noch möglich). Ist die Löschung bewilligt, wirkt es, wenn auch die weiteren Bedingungen erfüllt sind.
    @key 10001941/p59/abs1
    @key 10001941/p59/abs3
    @key 10001941/p59/abs5
    @key 10001941/p59/abs6 -/
def stand59 (l : Lage59) (heute : Datum) : Stand59 :=
  let ende := Datum.plusJahre l.bewilligung 1
  let zusatz : Bool := (!l.belastet || l.belastungGeloeschtOderUebertragen) && (!l.simultan || l.aufAllenObjektenGeloescht)
  let ohneRechtzeitigesGesuch : Stand59 := match fristGB ende heute with
    | .ja => .schwebend
    | .nein => .erloschen
    | .offen => .offen
  match l.gesuch with
  | none => ohneRechtzeitigesGesuch
  | some g =>
    match fristGB ende g with
    | .nein => .erloschen
    | .offen => .offen
    | .ja =>
      match l.loeschungBewilligt with
      | none => .schwebend
      | some false => ohneRechtzeitigesGesuch
      | some true => if zusatz then .rechtswirksam else .nichtRechtswirksam

/-- § 58: Höhe, Teilbetrag und Frist: ein Pfandrecht über 100 000 Euro in eine Pfandstelle über 80 000 Euro bekommt 80 000 im Rang; Vorbehalt bewilligt am
    10. 3. 2023: 10. 3. 2026 rechtzeitig, 11. 3. nicht. -/
theorem vorbehalt_58_grenzen :
    betragImRang58 (some 8000000) 10000000 = some 8000000 ∧ betragImRang58 (some 8000000) 100 = some 100 ∧ betragImRang58 none 100 = none ∧
      vorbehaltInFrist58 ⟨2023, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧ vorbehaltInFrist58 ⟨2023, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein ∧
      vorbehaltAnmerkbar58 true = .ja ∧ vorbehaltAnmerkbar58 false = .offen := by decide

/-- § 58 Abs 2, § 59 Abs 7: Unmittelbar aufeinanderfolgende zusammen, sonst nicht geregelt. -/
theorem pfandstellen_zusammen :
    pfandstellenHoehe [] true = none ∧ pfandstellenHoehe [30, 50] true = some 80 ∧ pfandstellenHoehe [30, 50] false = none ∧ pfandstellenHoehe [30] false = some 30 ∧
      pfandstellenHoehe [] true = none := by decide

/-- Ein Beispiel für § 59: Bewilligung am 10. 3. 2025, Gesuch am 10. 3. 2026, bewilligt. -/
def muster59 : Lage59 := ⟨⟨2025, 3, 10⟩, some ⟨2026, 3, 10⟩, some true, false, false, false, false⟩

/-- § 59: rechtswirksam, wenn rechtzeitig angesucht und bewilligt; Gesuch am Tag nach dem Jahr zu spät; Belastung und Simultanhaftung als weitere
    Bedingungen. -/
theorem neues_pfandrecht_59 :
    stand59 muster59 ⟨2026, 4, 1⟩ = .rechtswirksam ∧ stand59 { muster59 with gesuch := some ⟨2026, 3, 11⟩ } ⟨2026, 4, 1⟩ = .erloschen ∧
      stand59 { muster59 with loeschungBewilligt := some false } ⟨2026, 4, 1⟩ = .erloschen ∧
      stand59 { muster59 with loeschungBewilligt := some false, gesuch := some ⟨2025, 6, 1⟩ } ⟨2026, 3, 10⟩ = .schwebend ∧
      stand59 { muster59 with loeschungBewilligt := some false, gesuch := some ⟨2025, 6, 1⟩ } ⟨2026, 3, 11⟩ = .erloschen ∧
      stand59 { muster59 with loeschungBewilligt := none } ⟨2026, 4, 1⟩ = .schwebend ∧
      stand59 { muster59 with gesuch := none } ⟨2026, 3, 10⟩ = .schwebend ∧ stand59 { muster59 with gesuch := none } ⟨2026, 3, 11⟩ = .erloschen ∧
      stand59 { muster59 with belastet := true } ⟨2026, 4, 1⟩ = .nichtRechtswirksam ∧
      stand59 { muster59 with belastet := true, belastungGeloeschtOderUebertragen := true } ⟨2026, 4, 1⟩ = .rechtswirksam ∧
      stand59 { muster59 with simultan := true } ⟨2026, 4, 1⟩ = .nichtRechtswirksam ∧
      stand59 { muster59 with simultan := true, aufAllenObjektenGeloescht := true } ⟨2026, 4, 1⟩ = .rechtswirksam := by decide

/-- § 59 Abs 4. -/
theorem antragsrecht_59 : antragsbefugt59 true false = true ∧ antragsbefugt59 false true = true ∧ antragsbefugt59 false false = false := by decide

end AustrianLawLean.GBG.Pfandstelle
