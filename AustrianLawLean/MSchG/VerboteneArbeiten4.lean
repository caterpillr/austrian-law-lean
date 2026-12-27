import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.Schutzfristen

/-!
# Mutterschutzgesetz 1979: Verbotene Arbeiten, Freistellung mit Zeugnis (§§ 3 Abs 3 und 3a, 4, 4a, 5 Abs 2 bis 4)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 3 (`NOR40262510`), § 4 (`NOR40240545`) (in Kraft seit 31. 12. 2021), § 4a (`NOR40057688`), § 5 (`NOR40057689`).
Die Beschäftigungsverbote nach Zeit (§ 3 Abs 1 bis 3, § 5 Abs 1) rechnen `MSchG.Mutterschutz` und `MSchG.Schutzfristen`;
hier stehen die Verbote nach Art der Arbeit und was daneben gilt.

Zitate:
* **§ 3 Abs 3 Satz 1 und 3 MSchG (Auszug):** „Über die Achtwochenfrist (Abs. 1) hinaus darf eine werdende Mutter auch dann nicht beschäftigt werden, wenn nach einem von ihr vorgelegten fachärztlichen Zeugnis Leben oder Gesundheit von Mutter oder Kind bei Fortdauer der Beschäftigung gefährdet wäre.“ „Eine Freistellung wegen anderer als der in dieser Verordnung genannter medizinischer Indikationen ist im Einzelfall auf Grund eines Zeugnisses eines Arbeitsinspektionsarztes oder eines Amtsarztes vorzunehmen.“
* **§ 3 Abs 3a MSchG:** „Ist das Arbeitsverhältnis zum Zeitpunkt der Vorlage des Freistellungszeugnisses nach Abs. 3 karenziert, tritt das Beschäftigungsverbot nach Abs. 3 erst nach Ende der Karenz ein.“
* **§ 4 Abs 1 MSchG:** „Werdende Mütter dürfen keinesfalls mit schweren körperlichen Arbeiten oder mit Arbeiten oder in Arbeitsverfahren beschäftigt werden, die nach der Art des Arbeitsvorganges oder der verwendeten Arbeitsstoffe oder -geräte für ihren Organismus oder für das werdende Kind schädlich sind.“
* **§ 4 Abs 2 Z 1 MSchG:** „Arbeiten, bei denen regelmäßig Lasten von mehr als 5 kg Gewicht oder gelegentlich Lasten von mehr als 10 kg Gewicht ohne mechanische Hilfsmittel von Hand gehoben oder regelmäßig Lasten von mehr als 8 kg Gewicht oder gelegentlich Lasten von mehr als 15 kg Gewicht ohne mechanische Hilfsmittel von Hand bewegt oder befördert werden; wenn größere Lasten mit mechanischen Hilfsmitteln gehoben, bewegt oder befördert werden, darf die körperliche Beanspruchung nicht größer sein als bei vorstehend angeführten Arbeiten;“
* **§ 4 Abs 2 Z 2 MSchG:** „Arbeiten, die von werdenden Müttern überwiegend im Stehen verrichtet werden müssen, sowie Arbeiten, die diesen in ihrer statischen Belastung gleichkommen, es sei denn, daß Sitzgelegenheiten zum kurzen Ausruhen benützt werden können; nach Ablauf der 20. Schwangerschaftswoche alle derartigen Arbeiten, sofern sie länger als vier Stunden verrichtet werden, auch dann, wenn Sitzgelegenheiten zum kurzen Ausruhen benützt werden können;“
* **§ 4 Abs 2 Z 3 bis 8 MSchG:** „Arbeiten, bei denen die Gefahr einer Berufserkrankung im Sinne der einschlägigen Vorschriften des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, gegeben ist;“ „Arbeiten, bei denen werdende Mütter Einwirkungen von gesundheitsgefährdenden Stoffen, gleich ob in festem, flüssigem, staub-, gas- oder dampfförmigem Zustand, gesundheitsgefährdenden Strahlen, gesundheitsgefährdenden elektromagnetischen Feldern oder schädlichen Einwirkungen von Hitze, Kälte oder Nässe ausgesetzt sind, bei denen eine Schädigung nicht ausgeschlossen werden kann;“ „die Bedienung von Geräten und Maschinen aller Art, sofern damit eine hohe Fußbeanspruchung verbunden ist;“ „die Bedienung von Geräten und Maschinen mit Fußantrieb, sofern damit eine hohe Fußbeanspruchung verbunden ist;“ „die Beschäftigung auf Beförderungsmitteln;“ „das Schälen von Holz mit Handmessern;“
* **§ 4 Abs 2 Z 9 MSchG:** „Akkordarbeiten, akkordähnliche Arbeiten, Fließarbeiten mit vorgeschriebenem Arbeitstempo, leistungsbezogene Prämienarbeiten und sonstige Arbeiten, bei denen durch gesteigertes Arbeitstempo ein höheres Entgelt erzielt werden kann, wie beispielsweise Arbeiten, für die Entgelt gebührt, das auf Arbeits(Persönlichkeits)bewertungsverfahren, statistischen Verfahren, Datenerfassungsverfahren, Kleinstzeitverfahren oder ähnlichen Entgeltfindungsmethoden beruht, wenn die damit verbundene durchschnittliche Arbeitsleistung die Kräfte der werdenden Mutter übersteigt. Nach Ablauf der 20. Schwangerschaftswoche sind Akkordarbeiten, akkordähnliche Arbeiten, leistungsbezogene Prämienarbeiten sowie Fließarbeiten mit vorgeschriebenem Arbeitstempo jedenfalls untersagt; Arbeiten, für die Entgelt gebührt, das auf Arbeits(Persönlichkeits)bewertungsverfahren, statistischen Verfahren, Datenerfassungsverfahren, Kleinstzeitverfahren oder ähnlichen Entgeltfindungsmethoden beruht, können im Einzelfall vom zuständigen Arbeitsinspektorat untersagt werden;“
* **§ 4 Abs 2 Z 10 bis 13 MSchG:** „Arbeiten, die von werdenden Müttern ständig im Sitzen verrichtet werden müssen, es sei denn, daß ihnen Gelegenheit zu kurzen Unterbrechungen ihrer Arbeit gegeben wird;“ „Arbeiten mit biologischen Arbeitsstoffen im Sinne des § 40 Abs. 5 Z 2 bis 4 ASchG, soweit bekannt ist, daß diese Stoffe oder die im Falle einer durch sie hervorgerufenen Schädigung anzuwendenden therapeutischen Maßnahmen die Gesundheit der werdenden Mutter oder des werdenden Kindes gefährden;“ „Bergbauarbeiten unter Tage;“ „Arbeiten in Druckluft (Luft mit einem Überdruck von mehr als 0,1 bar), insbesondere in Druckkammern und beim Tauchen.“
* **§ 4 Abs 3 und 4 MSchG:** „Werdende Mütter dürfen nicht mit Arbeiten beschäftigt werden, bei denen sie mit Rücksicht auf ihre Schwangerschaft besonderen Unfallsgefahren ausgesetzt sind.“ „Im Zweifelsfall entscheidet das Arbeitsinspektorat, ob eine Arbeit unter ein Verbot gemäß den Abs. 1 bis 3 fällt.“
* **§ 4 Abs 5 MSchG (Auszug):** „Werdende Mütter dürfen mit Arbeiten, 1. bei denen sie sich häufig übermäßig strecken oder beugen oder bei denen sie häufig hocken oder sich gebückt halten müssen, sowie 2. bei denen der Körper übermäßigen Erschütterungen oder 3. bei denen die Dienstnehmerin besonders belästigenden Gerüchen oder besonderen psychischen Belastungen ausgesetzt ist,“ „nicht beschäftigt werden, wenn das Arbeitsinspektorat auf Antrag der Dienstnehmerin oder von Amts wegen entscheidet, daß diese Arbeiten für den Organismus der werdenden Mutter oder für das werdende Kind schädlich sind und im Fall der Z 3 dies auch von einem Gutachten eines Arbeitsinspektions- oder Amtsarztes bestätigt wird.“
* **§ 4 Abs 6 MSchG:** „Werdende Mütter, die selbst nicht rauchen, dürfen, soweit es die Art des Betriebes gestattet, nicht an Arbeitsplätzen beschäftigt werden, bei denen sie der Einwirkung von Tabakrauch ausgesetzt werden. Wenn eine räumliche Trennung nicht möglich ist, hat der Dienstgeber durch geeignete Maßnahmen dafür Sorge zu tragen, daß andere Dienstnehmer, die im selben Raum wie die werdende Mutter beschäftigt sind, diese nicht der Einwirkung von Tabakrauch aussetzen.“
* **§ 4a MSchG:** „Stillende Mütter haben bei Wiederantritt des Dienstes dem Dienstgeber Mitteilung zu machen, daß sie stillen und auf Verlangen des Dienstgebers eine Bestätigung eines Arztes oder einer Mutterberatungsstelle vorzulegen.“ „Stillende Mütter dürfen keinesfalls mit Arbeiten oder Arbeitsverfahren gemäß § 4 Abs. 2 Z 1, 3, 4, 9, 12 und 13 beschäftigt werden.“ „Im Zweifelsfall entscheidet das Arbeitsinspektorat, ob eine Arbeit unter ein Verbot gemäß Abs. 2 fällt.“ „Die Dienstnehmerin hat dem Dienstgeber mitzuteilen, wenn sie nicht mehr stillt.“
* **§ 5 Abs 2 MSchG:** „Dienstnehmerinnen dürfen nach ihrer Entbindung über die in Abs. 1 festgelegten Fristen hinaus zu Arbeiten nicht zugelassen werden, solange sie arbeitsunfähig sind. Die Dienstnehmerinnen sind verpflichtet, ihre Arbeitsunfähigkeit ohne Verzug dem Dienstgeber anzuzeigen und auf Verlangen des Dienstgebers eine ärztliche Bestätigung über die voraussichtliche Dauer der Arbeitsunfähigkeit vorzulegen. Kommt eine Dienstnehmerin diesen Verpflichtungen nicht nach, so verliert sie für die Dauer der Säumnis den Anspruch auf das Entgelt.“
* **§ 5 Abs 3 und 4 MSchG:** „Dienstnehmerinnen dürfen bis zum Ablauf von zwölf Wochen nach ihrer Entbindung nicht mit den in § 4 Abs. 2 Z 1, 2, 3, 4, 8, 9, 12 und 13 genannten Arbeiten beschäftigt werden.“ „Über die Bestimmungen der Abs. 1 bis 3 hinaus kann die gemäß § 36 zuständige Verwaltungsbehörde für eine Dienstnehmerin, die nach dem Zeugnis eines Arbeitsinspektionsarztes oder eines Amtsarztes in den ersten Monaten nach ihrer Entbindung nicht voll leistungsfähig ist, dem Dienstgeber die zum Schutz der Gesundheit der Dienstnehmerin notwendigen Maßnahmen auftragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim Gericht `Justiz` in den Rechtssätzen: `"MSchG 1979 §4"`, `§4a` (je 0 Treffer)
und `"MuttSchG §4"`, `"MuttSchG §4a"` (je 1 Treffer). `VfGH`: `"MutterschutzG §4"` (0 Treffer), `"MutterschutzG §14"`
(3 Treffer, gelesen). `VwGH`: `"MSchG 1979 §4"` (10 Treffer, Rechtssätze gelesen), `"MuttSchG §4"` (0 Treffer). Die
Entscheidungstexte sind nicht durchsucht.

* **OGH RS0121535** (9ObA129/06w, ECLI:AT:OGH0002:2006:RS0121535): »Die Feststellungskompetenz, ob eine bestimmte Tätigkeit unter § 4 MSchG fällt, ist vom Gesetz ausschließlich dem Arbeitsinspektorat zugewiesen, weshalb insoweit für ein Feststellungsbegehren der Rechtsweg unzulässig ist.«
* **VwGH 96/11/0274** (ECLI:AT:VWGH:1997:1996110274.X01): Das Verbot nach § 4 Abs 5 löst erst ein Bescheid des Arbeitsinspektorats aus.
  So rechnet `verbotEinzelfall`.
* **VwGH 84/11/0113** (ECLI:AT:VWGH:1985:1984110113.X01): »Das Benützen von Beförderungsmitteln zum Erreichen des Arbeitsplatzes und die Tätigkeit als Kundenberaterin, die mit einem PKW des Arbeitgebers Parfümerien aufsucht, fallen nicht unter das spezielle Verbot des § 4 Abs 2 Z 7 MuttSchG.«
  Mit `befoerderungsmittel` ist nur die Arbeit auf dem fahrenden Beförderungsmittel gemeint, nicht der Arbeitsweg.
* **VwGH 86/08/0081** (ECLI:AT:VWGH:1987:1986080081.X01): »Die "Gefahr einer Berufserkrankung" im Sinne des § 4 Abs 2 Z 3 MSchG ist nicht schon deshalb, weil eine bestimmte (durch Einwirkung eines bestimmten Arbeitsstoffes hervorgerufene) Erkrankung in die Liste der Berufskrankheiten nach Anlage 1 zum ASVG aufgenommen ist, bei jeglicher Einwirkung dieses Arbeitsstoffes auf eine werdende Mutter gegeben.«
* Der einzige Treffer zu `"MuttSchG §4a"` (RS0103111) betrifft Unterhalt und ist nicht herangezogen. Der VfGH hat im Erkenntnis
  zu G95/2024 (ECLI:AT:VFGH:2024:G95.2024, Beschluss) die Behandlung eines Antrags gegen die Entgeltfortzahlung bei Verboten
  nach § 4a abgelehnt; siehe `MSchG.BefristungEntgelt10`.

## Spannungen

**Wortlautfragen:**

* § 4a Abs 2 verweist auf die Z 9 im Ganzen; deren zweiter Satz knüpft an die 20. Schwangerschaftswoche an. Ob für Stillende
  Akkord auch dann ‚jedenfalls‘ untersagt ist, wenn die Arbeitsleistung die Kräfte nicht übersteigt, sagt der Wortlaut nicht;
  das Modell gibt dort ‚offen‘ aus.
* § 5 Abs 3 nennt auch die Z 9, deren Sätze auf ‚werdende‘ Mütter zugeschnitten sind. Gerechnet wird nach der Geburt nur der
  erste Satz (Kräfte), sonst ‚offen‘.
* § 4 Abs 2 Z 2 ‚nach Ablauf der 20. Schwangerschaftswoche‘: Das Modell zählt abgelaufene Wochen; ab der vollendeten 20.

## Befunde

* **Die Liste ist nicht abschließend (`mschg_liste_nie_nein`):** § 4 Abs 2 sagt ‚insbesondere‘. Ohne Entscheidung des
  Arbeitsinspektorats führt das Modell nie zu einem ‚nein‘; höchstens bleibt es offen.
* **Lasten (`mschg_lasten_grenzen`):** Verboten ab mehr als 5 kg regelmäßig oder mehr als 10 kg gelegentlich beim Heben, ab
  mehr als 8 kg oder mehr als 15 kg beim Bewegen und Befördern. Genau 5 kg sind von der Z 1 nicht erfasst.
* **Stehen (`mschg_stehen_grenzen`):** Ab der 21. Woche sind mehr als vier Stunden auch mit Sitzgelegenheit verboten.
* **Nach der Geburt (`mschg_nach_entbindung_zwoelf_wochen`):** In den ersten acht Wochen (bei Früh-, Mehrlings- und
  Kaiserschnittgeburt mindestens zwölf) darf sie gar nicht arbeiten. Danach gilt bis zur zwölften Woche noch ein Teil der
  Liste.

## Nicht modelliert

@nicht-modelliert p3/abs3/satz2, p3/abs3/z1, p3/abs3/z2, p3/abs3/z3: Verordnungsermächtigung zu den medizinischen Indikationen; die Verordnung ist nicht erfasst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 3 und 3a, 4, 4a, 5 Abs 2 bis 4 MSchG 1979, OGH RS0121535 | `mschg_lasten_grenzen`, `mschg_stehen_grenzen`, `mschg_akkord_wochen`, `mschg_liste_nie_nein`, `mschg_stillende_ziffern`, `mschg_nach_entbindung_zwoelf_wochen`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.VerboteneArbeiten4

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Art des Akkords oder der Entgeltfindung in § 4 Abs 2 Z 9. -/
inductive Tempo where
  /-- Akkordarbeit, akkordähnliche Arbeit, Fließarbeit mit vorgeschriebenem Tempo oder leistungsbezogene Prämienarbeit. -/
  | akkordFliessPraemie
  /-- Entgelt nach Arbeitsbewertung, Statistik, Datenerfassung, Kleinstzeitverfahren oder ähnlich. -/
  | bewertungsEntgelt
  /-- Eine andere Arbeit, bei der gesteigertes Tempo mehr Entgelt bringt. -/
  | sonstigesTempo
  deriving DecidableEq, Repr

/-- Eine Arbeit der Liste des § 4 Abs 2 mit den Angaben, auf die es ankommt. Gewichte in Gramm. -/
inductive Arbeit where
  /-- Z 1: `heben` (sonst bewegen oder befördern), `regelmaessig` (sonst gelegentlich), Gewicht, `mechanisch` (mit
      Hilfsmittel), `groessereBeanspruchung` (nur mit Hilfsmittel erheblich). -/
  | lasten (heben regelmaessig : Bool) (gramm : Nat) (mechanisch : Bool) (groessereBeanspruchung : Wertung)
  /-- Z 2: Minuten im Stehen oder mit gleicher statischer Belastung, ob überwiegend, ob Sitzgelegenheiten da sind. -/
  | stehen (ueberwiegend sitzgelegenheit : Bool) (minuten : Nat)
  /-- Z 3: Gefahr einer Berufserkrankung. -/
  | berufskrankheit (gefahr : Wertung)
  /-- Z 4: Stoffe, Strahlen, Felder, Hitze, Kälte, Nässe mit nicht ausschließbarer Schädigung. -/
  | einwirkung (schaedigungNichtAusschliessbar : Wertung)
  /-- Z 5: Geräte und Maschinen mit hoher Fußbeanspruchung. -/
  | geraete (hoheFussbeanspruchung : Wertung)
  /-- Z 6: Geräte und Maschinen mit Fußantrieb mit hoher Fußbeanspruchung. -/
  | fussantrieb (hoheFussbeanspruchung : Wertung)
  /-- Z 7: Beschäftigung auf Beförderungsmitteln. -/
  | befoerderungsmittel
  /-- Z 8: Schälen von Holz mit Handmessern. -/
  | holzschaelen
  /-- Z 9. `ueberKraefte`: die durchschnittliche Arbeitsleistung übersteigt die Kräfte; `untersagt`: das
      Arbeitsinspektorat hat die Arbeit im Einzelfall untersagt. -/
  | tempo (art : Tempo) (ueberKraefte : Wertung) (untersagt : Bool)
  /-- Z 10: ständig im Sitzen ohne (`unterbrechungen = false`) kurze Unterbrechungen. -/
  | sitzen (unterbrechungen : Bool)
  /-- Z 11: biologische Arbeitsstoffe, `bekannt`: die Gefährdung ist bekannt. -/
  | biologisch (bekannt : Bool)
  /-- Z 12: Bergbau unter Tage. -/
  | bergbau
  /-- Z 13: Überdruck in Millibar. -/
  | druckluft (millibar : Nat)
  deriving DecidableEq, Repr

/-- Nummer der Ziffer in § 4 Abs 2. -/
def ziffer : Arbeit → Nat
  | .lasten .. => 1 | .stehen .. => 2 | .berufskrankheit _ => 3 | .einwirkung _ => 4 | .geraete _ => 5
  | .fussantrieb _ => 6 | .befoerderungsmittel => 7 | .holzschaelen => 8 | .tempo .. => 9 | .sitzen _ => 10
  | .biologisch _ => 11 | .bergbau => 12 | .druckluft _ => 13

/-- Grenze der Z 1 in Gramm (verboten ist mehr). -/
def lastGrenze (heben regelmaessig : Bool) : Nat :=
  if heben then (if regelmaessig then 5000 else 10000) else (if regelmaessig then 8000 else 15000)

/-- § 4 Abs 2: Fällt die Arbeit unter ihre Ziffer? `wochen`: abgelaufene Schwangerschaftswochen. `nein` heißt nur: diese
    Ziffer trifft nicht zu.
    @key p4/abs2/z1, p4/abs2/z2, p4/abs2/z3, p4/abs2/z4, p4/abs2/z5, p4/abs2/z6, p4/abs2/z7, p4/abs2/z8, p4/abs2/z9,
    @key p4/abs2/z10, p4/abs2/z11, p4/abs2/z12, p4/abs2/z13 -/
def faellt (wochen : Nat) : Arbeit → Wertung
  | .lasten heben regelmaessig gramm mechanisch groesser =>
    if mechanisch then
      (if lastGrenze heben regelmaessig < gramm then groesser else .nein)
    else Wertung.ofBool (decide (lastGrenze heben regelmaessig < gramm))
  | .stehen ueberwiegend sitz minuten =>
    Wertung.ofBool (ueberwiegend && (!sitz || (decide (20 ≤ wochen) && decide (240 < minuten))))
  | .berufskrankheit g => g
  | .einwirkung s => s
  | .geraete f => f
  | .fussantrieb f => f
  | .befoerderungsmittel => .ja
  | .holzschaelen => .ja
  | .tempo art kraefte untersagt =>
    if 20 ≤ wochen then
      match art with
      | .akkordFliessPraemie => .ja
      | .bewertungsEntgelt => if untersagt then .ja else kraefte
      | .sonstigesTempo => kraefte
    else kraefte
  | .sitzen unterbrechungen => Wertung.ofBool (!unterbrechungen)
  | .biologisch bekannt => if bekannt then .ja else .offen
  | .bergbau => .ja
  | .druckluft millibar => Wertung.ofBool (decide (100 < millibar))

theorem mschg_lasten_grenzen :
    faellt 10 (.lasten true true 5000 false .offen) = .nein ∧ faellt 10 (.lasten true true 5001 false .offen) = .ja ∧
    faellt 10 (.lasten true false 10000 false .offen) = .nein ∧ faellt 10 (.lasten true false 10001 false .offen) = .ja ∧
    faellt 10 (.lasten false true 8000 false .offen) = .nein ∧ faellt 10 (.lasten false true 8001 false .offen) = .ja ∧
    faellt 10 (.lasten false false 15000 false .offen) = .nein ∧ faellt 10 (.lasten false false 15001 false .offen) = .ja ∧
    faellt 10 (.lasten true true 30000 true .nein) = .nein ∧ faellt 10 (.lasten true true 30000 true .ja) = .ja ∧
    faellt 10 (.lasten true true 30000 true .offen) = .offen := by decide

theorem mschg_stehen_grenzen :
    faellt 19 (.stehen true true 600) = .nein ∧ faellt 20 (.stehen true true 240) = .nein ∧
    faellt 20 (.stehen true true 241) = .ja ∧ faellt 19 (.stehen true false 60) = .ja ∧
    faellt 30 (.stehen false false 600) = .nein := by decide

theorem mschg_akkord_wochen :
    faellt 19 (.tempo .akkordFliessPraemie .nein false) = .nein ∧ faellt 20 (.tempo .akkordFliessPraemie .nein false) = .ja ∧
    faellt 20 (.tempo .bewertungsEntgelt .nein false) = .nein ∧ faellt 20 (.tempo .bewertungsEntgelt .nein true) = .ja ∧
    faellt 19 (.tempo .bewertungsEntgelt .nein true) = .nein ∧ faellt 20 (.tempo .sonstigesTempo .offen true) = .offen ∧
    faellt 10 (.sitzen true) = .nein ∧ faellt 10 (.sitzen false) = .ja ∧ faellt 10 (.druckluft 100) = .nein ∧
    faellt 10 (.druckluft 101) = .ja ∧ faellt 10 (.biologisch false) = .offen := by decide

/-- § 4 Abs 1 bis 4: Darf eine werdende Mutter diese Arbeiten nicht verrichten? `schwer`: schwere körperliche oder
    sonst schädliche Arbeit (Abs 1); `unfallgefahr`: besondere Unfallgefahr (Abs 3); `inspektorat`: Entscheidung des
    Arbeitsinspektorats im Zweifelsfall (Abs 4). Ein `ja` aus der Liste oder aus Abs 1 oder 3 steht vor einer Entscheidung.
    Ein `nein` kommt nur vom Arbeitsinspektorat, weil Abs 2 ‚insbesondere‘ sagt.
    @key p4/abs1, p4/abs2/satz1, p4/abs3, p4/abs4 -/
def verbotWerdende (wochen : Nat) (arbeiten : List Arbeit) (schwer unfallgefahr : Wertung) (inspektorat : Option Bool) :
    Wertung :=
  if arbeiten.any (fun a => decide (faellt wochen a = .ja)) || decide (schwer = .ja) || decide (unfallgefahr = .ja) then
    .ja
  else match inspektorat with
    | some e => Wertung.ofBool e
    | none => .offen

/-- Ohne Entscheidung des Arbeitsinspektorats sagt das Modell nie ‚nein‘. -/
theorem mschg_liste_nie_nein (w : Nat) (l : List Arbeit) (s u : Wertung) : verbotWerdende w l s u none ≠ .nein := by
  unfold verbotWerdende
  split <;> simp

theorem mschg_verbot_beispiele :
    verbotWerdende 10 [.lasten true true 6000 false .offen] .nein .nein none = .ja ∧
    verbotWerdende 10 [.lasten true true 6000 false .offen] .nein .nein (some false) = .ja ∧
    verbotWerdende 10 [] .ja .nein (some false) = .ja ∧ verbotWerdende 10 [] .nein .ja none = .ja ∧
    verbotWerdende 10 [] .nein .nein (some false) = .nein ∧ verbotWerdende 10 [] .nein .nein (some true) = .ja ∧
    verbotWerdende 10 [] .nein .nein none = .offen := by decide

/-! ## Arbeiten mit Entscheidung im Einzelfall (§ 4 Abs 5) -/

/-- Die drei Gruppen des § 4 Abs 5. -/
inductive Belastung where
  /-- Z 1: häufig strecken, beugen, hocken, gebückt halten. -/
  | koerperhaltung
  /-- Z 2: übermäßige Erschütterungen. -/
  | erschuetterung
  /-- Z 3: besonders belästigende Gerüche oder psychische Belastungen. -/
  | geruchOderPsyche
  deriving DecidableEq, Repr

/-- § 4 Abs 5: Verboten nur, wenn das Arbeitsinspektorat die Arbeit als schädlich erklärt hat; bei Z 3 zusätzlich mit
    bestätigendem Gutachten.
    @key p4/abs5 -/
def verbotEinzelfall (b : Belastung) (inspektoratSchaedlich gutachten : Bool) : Bool :=
  inspektoratSchaedlich && (decide (b ≠ .geruchOderPsyche) || gutachten)

theorem mschg_einzelfall :
    verbotEinzelfall .koerperhaltung true false = true ∧ verbotEinzelfall .erschuetterung true false = true ∧
    verbotEinzelfall .geruchOderPsyche true false = false ∧ verbotEinzelfall .geruchOderPsyche true true = true ∧
    verbotEinzelfall .koerperhaltung false true = false := by decide

/-! ## Tabakrauch (§ 4 Abs 6) -/

/-- § 4 Abs 6 Satz 1: Darf die werdende Mutter an einem Arbeitsplatz mit Tabakrauch nicht beschäftigt werden?
    `ja` nur bei Nichtraucherin und `gestattet = ja`; raucht sie selbst, sagt der Satz nichts (`offen`). Daneben gelten die
    Rauchverbote (`TNRSG.Rauchverbot`) und der Nichtraucherschutz am Arbeitsplatz nach dem ASchG.
    @key p4/abs6/satz1 -/
def verbotTabakrauch (raucht : Bool) (artDesBetriebsGestattet : Wertung) : Wertung :=
  if raucht then .offen else artDesBetriebsGestattet

/-- § 4 Abs 6 Satz 2: Muss der Dienstgeber Maßnahmen treffen, damit Kolleginnen und Kollegen im selben Raum die werdende
    Mutter nicht dem Rauch aussetzen? Wenn sie selbst nicht raucht (‚die werdende Mutter‘ des Satzes 1) und keine
    räumliche Trennung möglich ist; sonst sagt der Satz nichts.
    @key p4/abs6/satz2 -/
def schutzpflichtTabakrauch (raucht raeumlicheTrennungMoeglich : Bool) : Option Bool :=
  if raucht || raeumlicheTrennungMoeglich then none else some true

theorem mschg_tabakrauch :
    verbotTabakrauch false .ja = .ja ∧ verbotTabakrauch false .nein = .nein ∧ verbotTabakrauch true .ja = .offen ∧
    schutzpflichtTabakrauch false false = some true ∧ schutzpflichtTabakrauch false true = none ∧
    schutzpflichtTabakrauch true false = none := by decide

/-! ## Stillende Mütter (§ 4a) -/

/-- Die Ziffern, die § 4a Abs 2 für Stillende nennt. -/
def stillendeZiffer (n : Nat) : Bool := n == 1 || n == 3 || n == 4 || n == 9 || n == 12 || n == 13

/-- § 4a Abs 2 und 3: Darf eine stillende Mutter die Arbeit nicht verrichten? Für Z 9 gilt der erste Satz (Kräfte);
    ob die 20-Wochen-Regel mitgilt, ist offen. Andere Ziffern sind für Stillende nicht genannt: dort gilt § 4a nicht
    (`nein` für diese Bestimmung).
    @key p4a/abs2, p4a/abs3 -/
def verbotStillende (a : Arbeit) (inspektorat : Option Bool) : Wertung :=
  if !stillendeZiffer (ziffer a) then .nein
  else
    let kern : Wertung := match a with
      | .tempo art kraefte _ =>
        if kraefte = .ja then .ja else match art with
          | .sonstigesTempo => kraefte
          | _ => .offen
      | _ => faellt 0 a
    match kern, inspektorat with
    | .offen, some e => Wertung.ofBool e
    | k, _ => k

theorem mschg_stillende_ziffern :
    verbotStillende (.lasten true true 6000 false .offen) none = .ja ∧ verbotStillende (.stehen true false 600) none = .nein ∧
    verbotStillende (.berufskrankheit .ja) none = .ja ∧ verbotStillende .bergbau none = .ja ∧
    verbotStillende (.druckluft 200) none = .ja ∧ verbotStillende .befoerderungsmittel none = .nein ∧
    verbotStillende (.tempo .akkordFliessPraemie .ja false) none = .ja ∧
    verbotStillende (.tempo .akkordFliessPraemie .nein false) none = .offen ∧
    verbotStillende (.tempo .akkordFliessPraemie .nein false) (some false) = .nein := by decide

/-- § 4a Abs 1: Bei Wiederantritt Mitteilung, dass sie stillt; Bestätigung nur auf Verlangen. Ist die Pflicht erfüllt?
    @key p4a/abs1 -/
def stillMeldungErfuellt (mitgeteilt verlangt bestaetigt : Bool) : Bool := mitgeteilt && (!verlangt || bestaetigt)

/-- § 4a Abs 4: Wer nicht mehr stillt, hat das mitzuteilen. Offene Pflicht, wenn sie nicht mehr stillt und noch nicht
    mitgeteilt hat.
    @key p4a/abs4 -/
def abmeldungOffen (stilltNochNicht mitgeteilt : Bool) : Bool := stilltNochNicht && !mitgeteilt

theorem mschg_stillmeldung :
    stillMeldungErfuellt true false false = true ∧ stillMeldungErfuellt true true false = false ∧
    stillMeldungErfuellt false false true = false ∧ abmeldungOffen true false = true ∧ abmeldungOffen true true = false ∧
    abmeldungOffen false false = false := by decide

/-! ## Nach der Entbindung (§ 5 Abs 2 bis 4) -/

/-- Die Ziffern, die § 5 Abs 3 nennt. -/
def nachGeburtZiffer (n : Nat) : Bool := n == 1 || n == 2 || n == 3 || n == 4 || n == 8 || n == 9 || n == 12 || n == 13

/-- § 5 Abs 1 und 3: Ist die Arbeit nach der Entbindung verboten? Zuerst das Verbot jeder Arbeit nach Abs 1 (acht Wochen,
    bei besonderer Geburt mindestens zwölf, mit Verkürzung der Frist vor der Geburt bis 16 Wochen, gerechnet in
    `Schutzfristen.schutzfristNachTage`): `besonders`: Früh-, Mehrlings- oder Kaiserschnittgeburt; `verkuerzung`: Tage nach
    `Schutzfristen.verkuerzungTage`; `tageSeit`: Tage seit der Entbindung. Danach bis zum 84. Tag (§ 902 ABGB) die Ziffern
    des Abs 3; für Z 2 entfällt die Wochenregel, für Z 9 gilt der erste Satz. Sonst `offen` (andere Verbote, etwa nach Abs 2
    oder 4, sind damit nicht beurteilt); das Ergebnis ist nie `nein`.
    @key p5/abs3 -/
def verbotNachEntbindung (besonders : Bool) (verkuerzung tageSeit : Nat) (a : Arbeit) : Wertung :=
  if tageSeit ≤ Schutzfristen.schutzfristNachTage besonders verkuerzung then .ja
  else if !(nachGeburtZiffer (ziffer a) && decide (tageSeit ≤ 84)) then .offen
  else
    let kern : Wertung := match a with
      | .tempo _ kraefte _ => kraefte
      | _ => faellt 0 a
    if kern = .ja then .ja else .offen

/-- Am Tag 10 ist jede Arbeit verboten, auch 3 kg heben. Nach acht Wochen (Tag 57) gilt nur noch die Liste; bei besonderer
    Geburt reicht das Verbot jeder Arbeit bis Tag 84. -/
theorem mschg_nach_entbindung_zwoelf_wochen :
    verbotNachEntbindung false 0 10 (.lasten true true 3000 false .offen) = .ja ∧
    verbotNachEntbindung false 0 56 .befoerderungsmittel = .ja ∧
    verbotNachEntbindung false 0 57 (.lasten true true 3000 false .offen) = .offen ∧
    verbotNachEntbindung false 0 57 (.lasten true true 6000 false .offen) = .ja ∧
    verbotNachEntbindung true 0 84 (.lasten true true 3000 false .offen) = .ja ∧
    verbotNachEntbindung false 56 112 .befoerderungsmittel = .ja ∧
    verbotNachEntbindung false 0 84 (.lasten true true 6000 false .offen) = .ja ∧
    verbotNachEntbindung false 0 85 (.lasten true true 6000 false .offen) = .offen ∧
    verbotNachEntbindung false 0 60 (.stehen true false 600) = .ja ∧
    verbotNachEntbindung false 0 60 .befoerderungsmittel = .offen ∧
    verbotNachEntbindung false 0 60 .holzschaelen = .ja ∧
    verbotNachEntbindung false 0 60 (.tempo .akkordFliessPraemie .nein false) = .offen ∧
    verbotNachEntbindung false 0 60 (.tempo .sonstigesTempo .ja false) = .ja := by decide

/-- § 5 Abs 2 Satz 1: Darf sie über die Schutzfrist hinaus beschäftigt werden? Nein, solange sie arbeitsunfähig ist.
    @key p5/abs2/satz1 -/
def zulassungAusgeschlossen (arbeitsunfaehig : Bool) : Option Bool := if arbeitsunfaehig then some true else none

/-- § 5 Abs 2 Satz 2 und 3: Verliert sie das Entgelt für die Dauer der Säumnis? Die Pflichten treffen nur die
    Arbeitsunfähige; ohne Arbeitsunfähigkeit sagen die Sätze nichts (`none`).
    @key p5/abs2/satz2, p5/abs2/satz3 -/
def entgeltVerlust (arbeitsunfaehig angezeigt verlangt bestaetigt : Bool) : Option Bool :=
  if arbeitsunfaehig then some (!angezeigt || (verlangt && !bestaetigt)) else none

theorem mschg_arbeitsunfaehigkeit :
    zulassungAusgeschlossen true = some true ∧ zulassungAusgeschlossen false = none ∧
    entgeltVerlust false false false false = none ∧
    entgeltVerlust true true false false = some false ∧ entgeltVerlust true false false true = some true ∧
    entgeltVerlust true true true false = some true ∧ entgeltVerlust true true true true = some false := by decide

/-- § 5 Abs 4: Was darf die Verwaltungsbehörde tun? -/
inductive Auftrag where
  /-- Sie kann die nötigen Schutzmaßnahmen auftragen (Ermessen). -/
  | kann
  /-- Abs 4 sagt dazu nichts. -/
  | nichtGeregelt
  /-- Ob es noch die ersten Monate sind, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 4: mit dem Zeugnis eines Arbeitsinspektions- oder Amtsarztes, dass sie in den ersten Monaten nach der
    Entbindung nicht voll leistungsfähig ist. `inDenErstenMonaten`: das Gesetz nennt keine Zahl.
    @key p5/abs4 -/
def behoerdenAuftrag (zeugnisNichtVollLeistungsfaehig : Bool) (inDenErstenMonaten : Wertung) : Auftrag :=
  if !zeugnisNichtVollLeistungsfaehig then .nichtGeregelt
  else match inDenErstenMonaten with
    | .ja => .kann
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Mit Zeugnis, aber Jahre später: die Behörde hat nach Abs 4 nichts aufzutragen. -/
theorem mschg_behoerdenauftrag :
    behoerdenAuftrag true .ja = .kann ∧ behoerdenAuftrag true .nein = .nichtGeregelt ∧
    behoerdenAuftrag true .offen = .offen ∧ behoerdenAuftrag false .ja = .nichtGeregelt := by decide

/-! ## Freistellungszeugnis (§ 3 Abs 3 und 3a) -/

/-- § 3 Abs 3: Welches Zeugnis trägt die Freistellung? Bei einer Indikation der Verordnung das fachärztliche, sonst das
    eines Arbeitsinspektions- oder Amtsarztes.
    @key p3/abs3/satz1, p3/abs3/s1 -/
def freistellungsZeugnis (indikationDerVerordnung fachaerztlich amtsOderInspektionsarzt : Bool) : Bool :=
  if indikationDerVerordnung then fachaerztlich else amtsOderInspektionsarzt

/-- § 3 Abs 3a: Wirkt das Verbot nach Abs 3 jetzt? Bei karenziertem Arbeitsverhältnis erst nach Ende der Karenz.
    @key p3/abs3a -/
def freistellungWirkt (zeugnis karenziert : Bool) : Bool := zeugnis && !karenziert

theorem mschg_freistellung :
    freistellungsZeugnis true true false = true ∧ freistellungsZeugnis true false true = false ∧
    freistellungsZeugnis false true false = false ∧ freistellungsZeugnis false false true = true ∧
    freistellungWirkt true false = true ∧ freistellungWirkt true true = false ∧ freistellungWirkt false false = false := by
  decide

/-- Die Ziffern: jede Arbeit hat ihre Nummer, und §§ 4a und 5 nennen genau diese. -/
theorem mschg_ziffern :
    [Arbeit.lasten true true 0 false .offen, .stehen true true 0, .berufskrankheit .ja, .einwirkung .ja, .geraete .ja,
      .fussantrieb .ja, .befoerderungsmittel, .holzschaelen, .tempo .sonstigesTempo .ja false, .sitzen true,
      .biologisch true, .bergbau, .druckluft 0].map ziffer = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13] ∧
    (List.range 16).filter stillendeZiffer = [1, 3, 4, 9, 12, 13] ∧
    (List.range 16).filter nachGeburtZiffer = [1, 2, 3, 4, 8, 9, 12, 13] := by decide

/-- Mit mechanischen Hilfsmitteln zählt erst eine Last über der Grenze nach der größeren Beanspruchung. -/
theorem mschg_hilfsmittel :
    faellt 10 (.lasten true true 5000 true .ja) = .nein ∧ faellt 10 (.lasten true false 9000 true .ja) = .nein ∧
    faellt 10 .befoerderungsmittel = .ja ∧ faellt 10 (.biologisch true) = .ja := by decide

end AustrianLawLean.MSchG.VerboteneArbeiten4
