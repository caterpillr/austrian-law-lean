import AustrianLawLean.ASVG.HinterbliebeneUnfall214
import AustrianLawLean.BKUVG.Hinterbliebenenrente
import AustrianLawLean.BKUVG.UvAllgemein
import AustrianLawLean.Grundlagen.Fristende

/-!
# B-KUVG Unfallversicherung: Rente der früheren Ehegatten, Eheschließung nach dem Versicherungsfall, eingetragene Partner (§§ 113, 114, 114a)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 113 (`NOR40178556`), § 114 (`NOR40264452`), § 114a (`NOR40264453`).

Zitate:
* **§ 113 Abs 2 Satz 2:** „mit dem der Antragstellung folgenden Monatsersten, wenn der Antrag an einem Monatsersten gestellt wird, mit diesem Tage an.“
* **§ 113 Abs 4 Satz 1 (Auszug):** „sie darf die Höhe der der Witwe (dem Witwer) des (der) Versehrten unter Bedachtnahme auf die Bestimmung des § 116 gebührenden Witwen(Witwer)rente nicht übersteigen.“
* **§ 114 Abs 1:** „es sei denn, daß aus der Ehe ein Kind hervorgegangen ist oder hervorgeht oder daß vor der Ehe ein gemeinsames Kind geboren wurde.“
* **§ 114a Satz 2:** „Für den Anspruch auf Witwen(Witwer)rente sind Zeiten der eingetragenen Partnerschaft nach dem EPG und Zeiten der Ehe mit ein und derselben Person zusammenzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Beim OGH (Justiz, Rechtssätze) abgefragt zu § 113: keine Treffer. §§ 114 und 114a nicht mit der richtigen Normbezeichnung abgefragt; VwGH nicht abgefragt.

## Spannungen

**§ 113 Abs 7 sagt nur, dass der erste Halbsatz des Abs 4 nicht gilt.** Der Deckel des zweiten Halbsatzes bleibt. Wie hoch die Rente dann ist, ergibt sich nur aus der
sinngemäßen Anwendung der Witwenrente (Abs 1); das Modell rechnet deshalb die eigene Rente nach § 112 und deckelt sie.

## Befunde

* **Die Rente für frühere Ehegatten gibt es nur auf Antrag; wer ihn spät stellt, bekommt sie erst ab dem folgenden Monatsersten (`bkuvg_113_antrag`).**
* **Sie beträgt den geschuldeten Unterhalt abzüglich eines eigenen Versorgungsbezugs und höchstens die Witwenrente (`bkuvg_113_hoehe`).**
* **Wer erst nach dem Unfall geheiratet hat und innerhalb eines Jahres stirbt, hinterlässt ohne Kind keine Witwenrente (`bkuvg_114_ausschluss`).**

## Annahmen und Lesarten

* Der Personenkreis sind die nach diesem Gesetz Unfallversicherten (§ 117 gilt für Z 25 bis 37).
* § 113 Abs 2: Bei rechtzeitigem Antrag richtet sich der Anfall nach den allgemeinen Regeln (`none`). Das Ende der drei Monate wird wie eine Frist nach § 903 ABGB gerechnet (Annahme: Samstag, Sonntag und Feiertag verschieben). Die Fristenunterbrechung des Jahres 2020 (COVID-19) ist nicht berücksichtigt.
* § 114 Abs 1 „innerhalb des ersten Jahres“: Der Tod am ersten Hochzeitstag ist offen.
* § 113 Abs 4 Satz 2: Wie der Unterhaltsbeitrag mit dem Referenzbetrag steigt, rechnet `BKUVG.UvBemessung.angepasst`.
* Mutationsprüfung: Das Vertauschen der Argumente in `renteGeschieden` (Minimum) und `gemeinsameMonate` (Summe) ändert nichts; diese Mutanten sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008215/p114/abs1/satz2: Anmerkung im RIS-Text über die Aufhebung von Abs 2, keine Vorschrift.
* @nicht-modelliert 10008215/p113/abs4/satz2: Änderung des zugrunde gelegten Unterhaltsbeitrags mit dem Referenzbetrag nach dem Gehaltsgesetz; der Hundertsatz ist von außen zu bestimmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 113, 114, 114a B-KUVG (frühere Ehegatten, Eheschließung nach dem Versicherungsfall, eingetragene Partner) | `bkuvg_113_antrag`, `bkuvg_113_hoehe`, `bkuvg_113_abs7`, `bkuvg_114_ausschluss`

namespace AustrianLawLean.BKUVG.UvHinterbliebene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)
open AustrianLawLean.BKUVG.UvAllgemein (regime)

/-! ## Rente für frühere Ehegatten (§ 113) -/

/-- Worauf die Unterhaltspflicht beruhte (§ 113 Abs 1). -/
inductive Unterhaltsgrund where
  | urteil
  | vergleich
  /-- Vor Auflösung oder Nichtigerklärung der Ehe schriftlich eingegangene Verpflichtung. -/
  | vertragVorAufloesung
  /-- Sonstiger Grund (etwa Zahlung ohne Pflicht). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 113 Abs 1: Hat der frühere Ehegatte dem Grunde nach Anspruch? `hatteAufzukommen`: Der Versicherte hatte zur Zeit des Todes aufzukommen oder beizutragen. Für Z 25 bis 37 `offen`.
    @key p113/abs1 -/
def anspruchDemGrunde (nr : Nr) (grund : Unterhaltsgrund) (hatteAufzukommen : Bool) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr (ofBool (grund ≠ .sonstiger && hatteAufzukommen))

/-- § 113 Abs 1: Abs 3 (Abfertigung) und Abs 4 (Wiederaufleben) des § 112 gelten für frühere Ehegatten nicht. -/
def gilt112 (abs : Nat) : Bool := abs != 3 && abs != 4

/-- Drei Monate nach dem Tod. -/
def antragsfristEnde (tod : Datum) : Datum := Datum.plusMonate tod 3

/-- Der Erste des auf den Antrag folgenden Monats, oder der Antragstag selbst, wenn er ein Monatserster ist. -/
def monatserster (antrag : Datum) : Datum :=
  if antrag.tag = 1 then antrag else Datum.plusMonate ⟨antrag.jahr, antrag.monat, 1⟩ 1

/-- § 113 Abs 2: Die Rente gebührt nur auf Antrag; wird er nicht innerhalb von drei Monaten nach dem Tod gestellt, fällt sie mit dem folgenden Monatsersten an (am Monatsersten an diesem Tag).
    Das Fristende rechnet die Regel `r` im Kalender `k` (Wochenende und Feiertag). `none`: ohne Antrag, bei rechtzeitigem Antrag (allgemeine Regeln) oder bei offenem Fristende.
    @key p113/abs2/satz1 @key p113/abs2/satz2 -/
def anfallBeiVerspaetung (r : Fristende.Regel) (k : Fristende.Fristkalender) (tod : Datum) : Option Datum → Option Datum
  | none => none
  | some a =>
    match (r.ende k (Datum.toTag (antragsfristEnde tod))).rechtzeitig (Datum.toTag a) with
    | .nein => some (monatserster a)
    | .ja => none
    | .offen => none

/-- Befund: Ein Antrag nach drei Monaten wirkt erst ab dem Monatsersten; endet die Frist an einem Samstag, ist der Montag noch rechtzeitig. -/
theorem bkuvg_113_antrag :
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ (some ⟨2027, 4, 12⟩) = none ∧
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ (some ⟨2027, 4, 13⟩) = some ⟨2027, 5, 1⟩ ∧
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 10⟩ (some ⟨2027, 4, 12⟩) = none ∧
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 10⟩ (some ⟨2027, 4, 13⟩) = some ⟨2027, 5, 1⟩ ∧
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ (some ⟨2027, 6, 1⟩) = some ⟨2027, 6, 1⟩ ∧
    anfallBeiVerspaetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2027, 1, 12⟩ none = none ∧
    anspruchDemGrunde (.z 1) .urteil true = ja ∧ anspruchDemGrunde (.z 1) .vergleich true = ja ∧
    anspruchDemGrunde (.z 1) .vertragVorAufloesung true = ja ∧ anspruchDemGrunde (.z 1) .sonstiger true = nein ∧
    anspruchDemGrunde (.z 1) .urteil false = nein ∧ anspruchDemGrunde (.z 25) .urteil true = offen ∧
    gilt112 3 = false ∧ gilt112 4 = false ∧ gilt112 2 = true := by decide +kernel

/-- § 113 Abs 3: Bei befristetem Unterhalt besteht der Anspruch längstens bis zum Ablauf der Frist (`befristetBis`: letzter Tag; `none`: unbefristet).
    @key p113/abs3 -/
def nochAnspruch (befristetBis : Option Datum) (tag : Datum) : Bool :=
  match befristetBis with
  | none => true
  | some b => Datum.le tag b

/-- § 113 Abs 5: Eine durch Vergleich oder Vertrag erhöhte Unterhaltsleistung zählt nicht, wenn zwischen Abschluss und Sterbetag nicht mindestens ein Jahr vergangen ist (der Jahrestag genügt).
    @key p113/abs5 -/
def erhoehungBeachtlich (abschluss sterbetag : Datum) : Bool := Datum.le (Datum.plusJahre abschluss 1) sterbetag

/-- § 113 Abs 4 Satz 1: die Rente in Cent je Monat: Unterhaltsanspruch abzüglich Versorgungsbezug nach dem Versicherten, höchstens die Witwenrente (`witwenrente`, unter § 116).
    @key p113/abs4/satz1 -/
def renteNachUnterhalt (unterhalt versorgungsbezug witwenrente : Nat) : Nat := min (unterhalt - versorgungsbezug) witwenrente

/-- § 113 Abs 6: Unterhalt, den die Erben zahlen, wird angerechnet. Gibt den Rest der Rente.
    @key p113/abs6 -/
def nachAnrechnungErben (rente erbenUnterhalt : Nat) : Nat := rente - erbenUnterhalt

/-- § 113 Abs 7: Gilt die Bindung an den Unterhalt nicht? `ausspruch61`: Urteil mit Ausspruch nach § 61 Abs 3 EheG; `eheMonate`; `vierzig`: bei Rechtskraft 40 vollendet; `unfallVorRechtskraft`; `erwerbsunfaehig` seit Rechtskraft; `waisenrenteKind`.
    @key p113/abs7/satz1 @key p113/abs7/lita @key p113/abs7/litb @key p113/abs7/litc @key p113/abs7/litd/satz1 @key p113/abs7/s1
    @key p113/abs7/litd/litaa @key p113/abs7/litd/litbb/satz1 @key p113/abs7/litd/litbb/satz2 -/
def abs7Greift (ausspruch61 : Bool) (eheMonate : Nat) (vierzig unfallVorRechtskraft erwerbsunfaehig waisenrenteKind : Bool) : Bool :=
  ASVG.HinterbliebeneUnfall214.abs4Gilt ausspruch61 eheMonate vierzig unfallVorRechtskraft erwerbsunfaehig waisenrenteKind

/-- § 113 Abs 7: Die Rente bei Wegfall der Bindung: die eigene Rente nach § 112 (`eigeneRente`), höchstens die Witwenrente. -/
def renteOhneBindung (eigeneRente witwenrente : Nat) : Nat := min eigeneRente witwenrente

/-- § 113 Abs 4 und 7: die monatliche Rente der früheren Ehegatten. -/
def renteGeschieden (abs7 : Bool) (unterhalt versorgungsbezug eigeneRente witwenrente : Nat) : Nat :=
  if abs7 then renteOhneBindung eigeneRente witwenrente else renteNachUnterhalt unterhalt versorgungsbezug witwenrente

/-- Befund: Unterhalt abzüglich Versorgungsbezug, höchstens die Witwenrente. -/
theorem bkuvg_113_hoehe :
    renteGeschieden false 50000 10000 90000 60000 = 40000 ∧ renteGeschieden false 90000 10000 90000 60000 = 60000 ∧
    renteGeschieden false 10000 20000 90000 60000 = 0 ∧ nachAnrechnungErben 60000 15000 = 45000 ∧ nachAnrechnungErben 10000 15000 = 0 ∧
    nochAnspruch (some ⟨2027, 12, 31⟩) ⟨2027, 12, 31⟩ = true ∧ nochAnspruch (some ⟨2027, 12, 31⟩) ⟨2028, 1, 1⟩ = false ∧
    nochAnspruch none ⟨2099, 1, 1⟩ = true ∧ erhoehungBeachtlich ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    erhoehungBeachtlich ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by decide

/-- Befund: Mit Ausspruch nach § 61 Abs 3 EheG, 15 Ehejahren, Unfall vor Rechtskraft und 40 Jahren zählt der Unterhalt nicht; auch mit Erwerbsunfähigkeit oder Waisenrentenkind. -/
theorem bkuvg_113_abs7 :
    abs7Greift true 180 true true false false = true ∧ abs7Greift true 179 true true false false = false ∧
    abs7Greift false 240 true true true true = false ∧ abs7Greift true 180 false true false false = false ∧
    abs7Greift true 180 false true true false = true ∧ abs7Greift true 180 false true false true = true ∧
    abs7Greift true 180 true false false false = false ∧
    renteGeschieden true 10000 0 60000 90000 = 60000 ∧ renteGeschieden true 10000 0 95000 90000 = 90000 := by decide

/-! ## Eheschließung nach dem Versicherungsfall (§ 114) -/

/-- § 114 Abs 1: Ist der Anspruch ausgeschlossen? `kind`: Aus der Ehe ist ein Kind hervorgegangen oder geht hervor, oder vor der Ehe wurde ein gemeinsames geboren. `ja` heißt ausgeschlossen. Für Z 25 bis 37 `offen`.
    @key p114/abs1/satz1 -/
def ausgeschlossen (nr : Nr) (versFall eheschliessung tod : Datum) (kind : Bool) : Wertung :=
  UvAllgemein.fuerDiesesGesetz nr <|
    if kind then nein
    else if Datum.lt eheschliessung versFall then nein
    else if Datum.lt (Datum.plusJahre eheschliessung 1) tod then nein
    else if eheschliessung = versFall || tod = Datum.plusJahre eheschliessung 1 then offen
    else ja

/-- Befund: Ohne Kind ausgeschlossen, wenn die Ehe nach dem Unfall geschlossen wurde und der Tod im ersten Ehejahr eintritt. -/
theorem bkuvg_114_ausschluss :
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 5, 31⟩ false = ja ∧
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ false = offen ∧
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 6, 2⟩ false = nein ∧
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 5, 31⟩ true = nein ∧
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 1, 9⟩ ⟨2026, 6, 1⟩ false = nein ∧
    ausgeschlossen (.z 1) ⟨2026, 1, 10⟩ ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ false = offen ∧
    ausgeschlossen (.z 25) ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ ⟨2027, 5, 31⟩ false = offen := by decide

/-! ## Eingetragene Partner (§ 114a) -/

/-- § 114a: Die Bestimmungen der §§ 112 bis 114 und 116 gelten sinngemäß; Zeiten der eingetragenen Partnerschaft und der Ehe mit derselben Person werden zusammengerechnet (Monate).
    @key p114a/t1/satz1 @key p114a/t1/satz2 -/
def gemeinsameMonate (eheMonate partnerschaftMonate : Nat) : Nat := ASVG.HinterbliebeneUnfall214.gemeinsameMonate eheMonate partnerschaftMonate

/-- Befund: 100 Monate Partnerschaft und 80 Monate Ehe zählen für die 15 Jahre des § 113 Abs 7 lit b zusammen. -/
theorem bkuvg_114a_zeiten :
    gemeinsameMonate 80 100 = 180 ∧ abs7Greift true (gemeinsameMonate 80 100) true true false false = true ∧
    abs7Greift true (gemeinsameMonate 80 99) true true false false = false := by decide

end AustrianLawLean.BKUVG.UvHinterbliebene
