import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Opfertatbestände, Hinterbliebene, Staatsbürgerschaft und Erlöschen: §§ 1 und 15 OFG 1947

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 1 (`NOR40067003`, seit 1. 7. 2005), § 15 (`NOR40262468`, seit 6. 7. 2024). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Die Ergänzung zu `OFG/Anspruch.lean` (§ 1 Abs 1 lit d und e, Abs 2 lit b und c).

Zitate:
* **§ 1 Abs 1 OFG** (Auszug): „a) im Kampfe gefallen sind, b) hingerichtet worden sind, c) an den Folgen einer im Kampfe
  erlittenen Verwundung oder erworbenen Krankheit oder an den Folgen einer Haft oder erlittenen Mißhandlung verstorben sind“.
* **§ 1 Abs 2 OFG** (Auszug): „d) der Verlust oder die Minderung des Einkommens um mindestens die Hälfte gegenüber dem
  Zeitpunkte vor der gesetzten Maßnahme, wenn diese in ihrer Auswirkung mindestens dreieinhalb Jahre gedauert hat“,
  „e) der Abbruch oder eine mindestens dreieinhalbjährige Unterbrechung des Studiums oder einer Berufsausbildung, f) eine
  erzwungene Emigration, sofern diese mindestens dreieinhalb Jahre gedauert hat, g) ein Leben im Verborgenen, sofern dieses
  mindestens sechs Monate gedauert hat, h) das Tragen des Judensternes durch mindestens sechs Monate, i) eine
  Freiheitsbeschränkung von mindestens sechsmonatiger Dauer in Deutschland oder den von Deutschland besetzten Gebieten, j)
  eine Zwangssterilisation.“
* **§ 1 Abs 3 OFG** (Auszug): „bis zum Ablauf des Jahres, in dem sie das 24. Lebensjahr vollendet haben“ und „c) Eltern nach
  den im Abs. 1 lit. a bis c und im Abs. 2 lit. a genannten Opfern, wenn die Voraussetzungen nach lit. b nicht gegeben sind“.
* **§ 1 Abs 4 lit a OFG:** „am 13. März 1938 die österreichische Bundesbürgerschaft besessen haben und im Zeitpunkt der
  Anspruchsanmeldung österreichische Staatsbürger sind“.
* **§ 1 Abs 4 lit b OFG** (Auszug): „zwar erst nach dem 27. April 1945 die österreichische Staatsbürgerschaft erworben haben,
  jedoch in einem vor dem 13. März 1938 gelegenen Zeitraum durch mehr als zehn Jahre ununterbrochen ihren Wohnsitz im Gebiet
  der Republik Österreich hatten“.
* **§ 15 Abs 1 OFG** (Auszug): „a) bei Verlust der österreichischen Staatsbürgerschaft; b) bei hinterbliebenen Ehegatten
  beziehungsweise Lebensgefährten im Falle der Verehelichung oder der Begründung einer Lebensgemeinschaft; c) bei Kindern
  (§ 1 Abs. 3 lit. b), Enkeln und elternlosen Geschwistern mit Ende des Jahres, in dem sie das 24. Lebensjahr vollenden.“
* **§ 15 Abs 5 OFG** (Auszug): „wird frühestens nach Ablauf von zweieinhalb Jahren auf Antrag wiedergewährt“.

## Geltungsbeginn

§ 1 Abs 2 in der Fassung BGBl. I Nr. 86/2005 (Verfolgung wegen NS-Militärjustiz, sexueller Orientierung, des Vorwurfs der
Asozialität und medizinischer Versuche, lit j) gilt seit 1. Juli 2005 (§ 19 Abs 10); die frühere Fassung (`NOR40016481`)
kannte lit j nicht. § 15 gilt in der modellierten Fassung seit 6. Juli 2024; die frühere (`NOR40136929`) schloss in Abs 2
und 3 bei bestimmten Verurteilungen aus. `erheblichGeschaedigt` und `erloschen` nehmen den Antrags- oder Beurteilungstag
(`stichtag`) und geben davor `none`.

## Rechtsprechung

Abfragen vom 25. Dezember 2026, Rechtssätze: VwGH `OFG §1` 221 Treffer, `OFG §15` 64 Treffer (je die ersten Treffer mit Text
gesichtet); VfGH `OFG §1` sechs Treffer (B 323/74, B 133/70, B 356/69, B 152/62, B 239/56, B 149/53, nicht gelesen), `OFG §15`
zwei (B 111/68, nicht gelesen, und B 92/64); OGH `OFG §1` zwei Treffer (nicht gelesen), `OFG §15` keiner; BVwG keiner.
VfGH B 92/64 (15. 12. 1964, ECLI:AT:VFGH:1964:B92.1964; zur alten Fassung) hält nach dem Rechtssatz § 15 Abs 2 und § 13a für
verfassungsrechtlich unbedenklich; es widerspricht dem Modell nicht. Zur Altersgrenze der Waisen (VwGH 2009/09/0026) siehe `AustrianLawLean.OFG.Rentenfuersorge`.
Die einschlägigen zu den Buchstaben d bis j und zur Kausalität stehen in `AustrianLawLean.OFG.Anspruch` (VwGH 2009/09/0062,
2013/09/0136).

## Befunde

* **§ 15 nennt die Kinder der lit d nicht (`erloeschen_kinder_lit_d`):** § 15 Abs 1 lit c lässt die Anspruchsberechtigung
  nur bei den Kindern nach § 1 Abs 3 lit b mit 24 erlöschen; die Kinder der lit d sind durch die Grenze in § 1 Abs 3 lit d
  selbst erfasst. Das Modell antwortet für sie nach § 15 nicht.
* **Eltern fallen nie aus der Reihe (`eltern_immer_hinterbliebene`):** Ob mit Unterhalt (lit b) oder ohne (lit c), Eltern nach
  einem Todesopfer sind Hinterbliebene.

**Annahmen:** (1) „dreieinhalb Jahre“ sind 42 volle Monate. (2) Die Hälfte des Einkommens wird als `2 · nachher ≤ vorher`
gerechnet; ein Einkommen vor der Maßnahme von 0 ergibt keine Minderung. (3) Das 24. Lebensjahr ist mit dem 24. Geburtstag
vollendet; für am 1. Jänner Geborene ist das Jahr davor nach der anderen Zählweise denkbar, das Modell gibt dort `none`.

**Eingetragene Partner (§ 17a Abs 2):** Die Regeln für Ehegatten und Witwen der §§ 1 und 15 gelten sinngemäß; `witwe`,
`ehe` und `neuePartnerschaft` umfassen sie.

## Nicht modelliert

* Art. II BGBl. Nr. 595/1981: Wiederaufleben nach einer Abfertigung der Hinterbliebenenrente.

* § 1 Abs 2 lit d zweiter Halbsatz: die Witwe oder Lebensgefährtin eines lit d Geschädigten als selbst Verfolgte.
* § 1 Abs 3 lit b im Einzelnen (Unterhalt aus sittlicher Verpflichtung, Ersatzpflichtige): als Wertung eingegeben.
* § 1 Abs 4 lit c (deutsche Staatsangehörigkeit, Finanz- und Ausgleichsvertrag) und lit d, die Nachsicht nach Abs 6.
* Das Bewilligen der Erstreckung (die bewilligte ist eine Eingabe), ihre Höchstgrenze und das Wiederaufleben nach § 15 Abs 1
  und die Verwirkung und Aberkennung nach § 15 Abs 2 bis 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 1 bis 4 und 15 Abs 1 und 5 OFG | `lit_d_bis_j_grenzen`, `hinterbliebene_lit`, `wohnsitz_zehn_jahre`, `erloeschen_kinder`

namespace AustrianLawLean.OFG.Tatbestaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 1 lit a bis c OFG: der Tod eines Kampfopfers. `todImZeitraum`: bei lit c ist die Person innerhalb des
Zeitraums 6. März 1933 bis 9. Mai 1945 verstorben. -/
inductive Tod where
  | gefallen
  | hingerichtet
  | folgen (todImZeitraum : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 1 OFG: Kampfopfer durch Tod. `kampf` ist die Wertung zum Eingangssatz (Kampf oder Einsatz, „hiefür“);
bei lit a und b gehört dazu, dass der Tod in den Zeitraum 6. März 1933 bis 9. Mai 1945 fällt.
**Lesart:** Ob bei lit c auch ein Tod nach dem 9. Mai 1945 zählt, sagt der Satzbau nicht sicher („hiefür in der Zeit“);
dafür gilt `offen`. -/
def todAbs1 (kampf : Wertung) : Tod → Wertung
  | .gefallen => kampf
  | .hingerichtet => kampf
  | .folgen true => kampf
  | .folgen false => Wertung.und kampf .offen

/-- § 1 Abs 2 lit d bis j OFG: die Schädigungen ohne MdE und Freiheitsentzug. -/
inductive Schaden where
  /-- lit d: Einkommen vor und nach der Maßnahme (Cent) und Monate, in denen die Auswirkung dauerte. -/
  | einkommen (vorher nachher monate : Nat)
  /-- lit e: Abbruch. -/
  | abbruch
  /-- lit e: Unterbrechung in Monaten. -/
  | unterbrechung (monate : Nat)
  /-- lit f: erzwungene Emigration in Monaten. -/
  | emigration (monate : Nat)
  /-- lit g: Leben im Verborgenen. -/
  | verborgen (monate : Nat)
  /-- lit h: Tragen des Judensterns. -/
  | judenstern (monate : Nat)
  /-- lit i: Freiheitsbeschränkung in Deutschland oder den besetzten Gebieten. -/
  | freiheitsbeschraenkung (monate : Nat)
  /-- lit j: Zwangssterilisation. -/
  | zwangssterilisation
  deriving DecidableEq, Repr

/-- § 1 Abs 2 OFG: die Schwelle des jeweiligen Buchstabens. -/
def erheblich : Schaden → Bool
  | .einkommen v n m => decide (0 < v) && decide (2 * n ≤ v) && decide (42 ≤ m)
  | .abbruch => true
  | .unterbrechung m => decide (42 ≤ m)
  | .emigration m => decide (42 ≤ m)
  | .verborgen m => decide (6 ≤ m)
  | .judenstern m => decide (6 ≤ m)
  | .freiheitsbeschraenkung m => decide (6 ≤ m)
  | .zwangssterilisation => true

/-- § 19 Abs 10 OFG: Die geltende Fassung des § 1 Abs 2 gilt seit 1. Juli 2005. -/
def abs2Ab : Datum := ⟨2005, 7, 1⟩

/-- § 1 Abs 2 OFG: Opfer der politischen Verfolgung. `verfolgung` (Grund und Maßnahme, hier samt dem Zeitraum 6. März 1933 bis
9. Mai 1945, den `AustrianLawLean.OFG.Anspruch` eigens prüft) und `kausal` sind Wertungen. Feststehend unter der Schwelle heißt „nein“, vor `abs2Ab` `none`. -/
def erheblichGeschaedigt (stichtag : Datum) (verfolgung kausal : Wertung) (s : Schaden) : Option Wertung :=
  if Datum.lt stichtag abs2Ab then none
  else if erheblich s then some (Wertung.und verfolgung kausal) else some .nein

/-- § 1 Abs 3 OFG: Verhältnis der Person zum Opfer. -/
inductive Verwandtschaft where
  | witwe
  | lebensgefaehrte
  | eltern
  /-- Großeltern, Stiefeltern, Pflegeeltern. -/
  | grosselternStiefPflege
  /-- Eheliche und uneheliche Kinder und Stiefkinder. -/
  | kind
  /-- Enkel und elternlose Geschwister. -/
  | enkelGeschwister
  deriving DecidableEq, Repr

/-- § 1 Abs 3 OFG: Buchstabe, unter den die Person fällt. -/
inductive HinterbliebenenArt where
  | litA | litB | litC | litD
  deriving DecidableEq, Repr

/-- § 1 Abs 3 OFG: Alter bis Ablauf des Jahres, in dem das 24. Lebensjahr vollendet wird. -/
def altersgrenze (geburt : Datum) (jahr : Nat) : Option Bool :=
  if decide (jahr ≤ geburt.jahr + 23) then some true
  else if decide (geburt.jahr + 25 ≤ jahr) then some false
  else if decide (geburt.monat = 1) && decide (geburt.tag = 1) then none
  else some true

/-- § 1 Abs 3 OFG: Hinterbliebene eines Todesopfers (Abs 1 lit a bis c, Abs 2 lit a). `unterhalt` ist die Voraussetzung der
lit b (Unterhalt bestritten oder geschuldet). `some none` heißt: nicht Hinterbliebene; `none`: nicht entscheidbar. -/
def hinterbliebenenArt (v : Verwandtschaft) (unterhalt : Wertung) (geburt : Datum) (jahr : Nat) :
    Option (Option HinterbliebenenArt) :=
  match v with
  | .witwe => some (some .litA)
  | .lebensgefaehrte | .grosselternStiefPflege =>
    match unterhalt with
    | .ja => some (some .litB)
    | .nein => some none
    | .offen => none
  | .eltern =>
    match unterhalt with
    | .ja => some (some .litB)
    | .nein => some (some .litC)
    | .offen => none
  | .kind =>
    match altersgrenze geburt jahr with
    | some false => some none
    | none => none
    | some true =>
      match unterhalt with
      | .ja => some (some .litB)
      | .nein => some (some .litD)
      | .offen => none
  | .enkelGeschwister =>
    match altersgrenze geburt jahr, unterhalt with
    | some false, _ => some none
    | _, .nein => some none
    | some true, .ja => some (some .litB)
    | _, _ => none

/-- § 1 Abs 3 OFG ohne den Buchstaben: Ist die Person Hinterbliebene? Feststehend schlägt offen: Witwen, Eltern und Kinder
innerhalb der Altersgrenze sind es, auch wenn offen ist, ob lit b gilt. -/
def hinterbliebenW (v : Verwandtschaft) (unterhalt : Wertung) (geburt : Datum) (jahr : Nat) : Wertung :=
  match v with
  | .witwe | .eltern => .ja
  | .lebensgefaehrte | .grosselternStiefPflege => unterhalt
  | .kind =>
    match altersgrenze geburt jahr with
    | some true => .ja
    | some false => .nein
    | none => .offen
  | .enkelGeschwister =>
    match altersgrenze geburt jahr with
    | some true => unterhalt
    | some false => .nein
    | none => Wertung.und .offen unterhalt

/-- § 1 Abs 3 letzter Satz OFG: Hinterbliebene nach einem Opfer, das an dem Leiden starb, für das es bis zum Tod Anspruch
auf Opferrente hatte: nur die Personen der lit a und b. -/
def nachOpferrente (a : Option HinterbliebenenArt) : Bool :=
  match a with
  | some .litA | some .litB => true
  | _ => false

/-- Angaben zu § 1 Abs 4 lit a und b OFG. -/
structure Buergerschaft where
  /-- Österreichische Bundesbürgerschaft am 13. März 1938. -/
  bundesbuerger1938 : Bool
  /-- Österreichische Staatsbürgerschaft im Zeitpunkt der Anspruchsanmeldung. -/
  staatsbuergerBeiAnmeldung : Bool
  /-- Erwerb der Staatsbürgerschaft erst nach dem 27. April 1945. -/
  erwerbNach1945 : Bool
  /-- Ununterbrochene angefangene Monate (zehn Jahre und ein Tag sind 121) Wohnsitz in Österreich vor dem 13. März 1938 (§ 1 Abs 5: politisch bedingte Auslandsaufenthalte
  unterbrechen nicht). -/
  wohnsitzMonate : Nat
  /-- Nach dem 13. März 1928 geboren und die Voraussetzungen treffen auf die Eltern zu. -/
  kindNach1928MitEltern : Bool

/-- § 1 Abs 4 lit a oder b OFG, nur diese beiden Buchstaben (ohne Nachsicht nach Abs 6; lit c und d sind nicht geprüft, `nein`
heißt nur: weder lit a noch lit b, nicht: nicht anspruchsberechtigt).
Mehr als zehn Jahre sind mehr als 120 Monate. „Das gleiche gilt“ für nach dem 13. März 1928 Geborene: Ob sie selbst erst nach
dem 27. April 1945 die Staatsbürgerschaft erworben haben müssen, ist offen. -/
def buergerschaftLitAB (b : Buergerschaft) : Wertung :=
  if b.bundesbuerger1938 && b.staatsbuergerBeiAnmeldung then .ja
  else if b.erwerbNach1945 && (decide (120 < b.wohnsitzMonate) || b.kindNach1928MitEltern) then .ja
  else if b.kindNach1928MitEltern then .offen
  else .nein

/-- § 15 Abs 1 und 5 OFG: Grund des Erlöschens. -/
inductive Erloeschensgrund where
  | staatsbuergerschaftVerloren
  | ehe
  | alter
  deriving DecidableEq, Repr

/-- Angaben zum Erlöschen nach § 15 Abs 1 OFG. -/
structure Erloeschensfall where
  stichtag : Datum
  staatsbuergerschaftVerloren : Bool
  /-- Hinterbliebene Ehegatten oder Lebensgefährten: Verehelichung oder neue Lebensgemeinschaft. -/
  neuePartnerschaft : Bool
  verwandtschaft : Verwandtschaft
  /-- § 1 Abs 3 lit b im Unterschied zu lit d (nur für Kinder). -/
  kindNachLitB : Bool
  geburt : Datum
  /-- § 15 Abs 1 lit c Satz 2: das Jahr, bis zu dessen Ende die Berechtigung bewilligt erstreckt ist (`none`: keine
  Erstreckung). **Annahme:** die Höchstgrenze (Jahr der Existenzgründung oder des gesicherten Unterhalts) ist darin beachtet. -/
  erstrecktBis : Option Nat

/-- Die geltende Fassung des § 15 (`NOR40262468`) gilt nach den RIS-Angaben seit 6. Juli 2024. -/
def paragraph15Ab : Datum := ⟨2024, 7, 6⟩

/-- § 15 Abs 1 OFG: Liegt ein Erlöschensgrund vor? Das Alter wirkt mit Ende des Jahres, in dem das 24. Lebensjahr vollendet
wird (im Jahr danach), bei einer bewilligten Erstreckung erst nach deren Ende. `none` vor `paragraph15Ab`; für Kinder der lit d sagt § 15 Abs 1 lit c nichts. -/
def erloschen (f : Erloeschensfall) : Option (Option Erloeschensgrund) :=
  if Datum.lt f.stichtag paragraph15Ab then none
  else if f.staatsbuergerschaftVerloren then some (some .staatsbuergerschaftVerloren)
  else match f.verwandtschaft with
    | .witwe | .lebensgefaehrte => some (if f.neuePartnerschaft then some .ehe else none)
    | .kind =>
      if !f.kindNachLitB then none
      else if f.erstrecktBis.any (fun bis => decide (f.stichtag.jahr ≤ bis)) then some none
      else match altersgrenze f.geburt f.stichtag.jahr with
        | some true => some none
        | some false => some (some .alter)
        | none => none
    | .enkelGeschwister =>
      if f.erstrecktBis.any (fun bis => decide (f.stichtag.jahr ≤ bis)) then some none
      else match altersgrenze f.geburt f.stichtag.jahr with
        | some true => some none
        | some false => some (some .alter)
        | none => none
    | .eltern | .grosselternStiefPflege => some none

/-- § 15 Abs 5 OFG: Voraussetzungen der Wiedergewährung der Hinterbliebenenrente nach einer neuen Ehe oder
Lebensgemeinschaft. -/
structure Wiedergewaehrung where
  /-- Tag der Einstellung. -/
  eingestellt : Datum
  antrag : Datum
  staatsbuerger : Bool
  /-- Ehe (sonst Lebensgemeinschaft). -/
  ehe : Bool
  /-- Ende durch den Tod des neuen Partners. -/
  endeDurchTod : Bool
  /-- Ehe: durch Scheidung oder Aufhebung aufgelöst oder für nichtig erklärt, ohne alleiniges oder überwiegendes Verschulden
  (bei Nichtigkeit: schuldlos). Bei einer Lebensgemeinschaft ohne Bedeutung. -/
  schuldlosAufgeloest : Bool
  /-- Die neue Ehe oder Gemeinschaft gibt keine den notwendigen Lebensunterhalt deckenden Einkünfte oder Ansprüche. -/
  ohneDeckung : Bool

/-- § 15 Abs 5 OFG: Wiedergewährung frühestens nach zweieinhalb Jahren (30 Monaten). **Lesart:** Die Frist läuft ab der
Einstellung; erst der Tag nach den 30 Monaten ist danach. Ob ein früher gestellter Antrag nach Fristablauf wirkt, sagt der
Satz nicht: `none`. Fehlt eine andere Voraussetzung, steht „nein“ fest. Vor `paragraph15Ab` `none`. -/
def wiedergewaehrung (w : Wiedergewaehrung) : Option Bool :=
  if Datum.lt w.antrag paragraph15Ab then none
  else if !(w.staatsbuerger && w.ohneDeckung && (w.endeDurchTod || (w.ehe && w.schuldlosAufgeloest))) then some false
  else if Datum.lt (w.eingestellt.plusMonate 30) w.antrag then some true
  else none

/-! ## Beispiele, Grenzen und Sätze -/

/-- § 1 Abs 1 lit a bis c: Der Tod folgt der Wertung `kampf`; bei einem Tod nach dem 9. Mai 1945 an den Folgen ist das
Ergebnis offen oder nein. -/
theorem tod_abs1 :
    todAbs1 .ja .gefallen = .ja ∧ todAbs1 .nein .hingerichtet = .nein ∧ todAbs1 .ja (.folgen true) = .ja ∧
    todAbs1 .ja (.folgen false) = .offen ∧ todAbs1 .nein (.folgen false) = .nein := by decide

/-- § 1 Abs 2 lit d bis j: die Schwellen auf beiden Seiten. -/
theorem lit_d_bis_j_grenzen :
    erheblich (.einkommen 100000 50000 42) = true ∧ erheblich (.einkommen 100000 50001 42) = false ∧
    erheblich (.einkommen 100000 50000 41) = false ∧ erheblich (.einkommen 0 0 42) = false ∧
    erheblich (.unterbrechung 41) = false ∧ erheblich (.unterbrechung 42) = true ∧ erheblich .abbruch = true ∧
    erheblich (.emigration 41) = false ∧ erheblich (.emigration 42) = true ∧ erheblich (.verborgen 5) = false ∧
    erheblich (.verborgen 6) = true ∧ erheblich (.judenstern 5) = false ∧ erheblich (.judenstern 6) = true ∧
    erheblich (.freiheitsbeschraenkung 5) = false ∧ erheblich (.freiheitsbeschraenkung 6) = true ∧
    erheblich .zwangssterilisation = true := by decide

/-- § 1 Abs 2: Ab 1. Juli 2005; unter der Schwelle steht „nein“ fest, auch wenn die Wertungen offen sind. -/
theorem abs2_stichtag_und_schwelle :
    erheblichGeschaedigt ⟨2005, 6, 30⟩ .ja .ja .zwangssterilisation = none ∧
    erheblichGeschaedigt ⟨2005, 7, 1⟩ .ja .ja .zwangssterilisation = some .ja ∧
    erheblichGeschaedigt ⟨2026, 1, 1⟩ .offen .offen (.verborgen 5) = some .nein ∧
    erheblichGeschaedigt ⟨2026, 1, 1⟩ .offen .ja (.verborgen 6) = some .offen := by decide

/-- Ein Beispielkind, geboren 2000. -/
def beispielGeburt : Datum := ⟨2000, 5, 17⟩

/-- § 1 Abs 3: die Buchstaben a bis d, die Altersgrenze (2024 noch, 2025 nicht mehr) und die Eltern. -/
theorem hinterbliebene_lit :
    hinterbliebenenArt .witwe .nein beispielGeburt 2026 = some (some .litA) ∧
    hinterbliebenenArt .kind .ja beispielGeburt 2024 = some (some .litB) ∧
    hinterbliebenenArt .kind .nein beispielGeburt 2024 = some (some .litD) ∧
    hinterbliebenenArt .kind .ja beispielGeburt 2025 = some none ∧
    hinterbliebenenArt .kind .ja ⟨2000, 1, 1⟩ 2024 = none ∧ hinterbliebenenArt .kind .ja ⟨2000, 1, 1⟩ 2023 = some (some .litB) ∧
    hinterbliebenenArt .enkelGeschwister .nein beispielGeburt 2020 = some none ∧
    hinterbliebenenArt .grosselternStiefPflege .offen beispielGeburt 2020 = none ∧
    hinterbliebenenArt .eltern .nein beispielGeburt 2026 = some (some .litC) := by decide

/-- § 1 Abs 3: Wer am 2. Jänner 2000 geboren ist, vollendet das 24. Lebensjahr noch im Jahr 2024. -/
theorem altersgrenze_erster_zweiter_jaenner :
    altersgrenze ⟨2000, 1, 1⟩ 2024 = none ∧ altersgrenze ⟨2000, 1, 2⟩ 2024 = some true ∧
    altersgrenze ⟨2000, 1, 2⟩ 2025 = some false := by decide

/-- § 1 Abs 3: Eltern sind mit oder ohne Unterhalt Hinterbliebene. -/
theorem eltern_immer_hinterbliebene (u : Wertung) (g : Datum) (j : Nat) (h : u ≠ .offen) :
    ∃ a, hinterbliebenenArt .eltern u g j = some (some a) := by
  cases u <;> simp_all [hinterbliebenenArt]

example : ∃ a, hinterbliebenenArt .eltern .nein beispielGeburt 2026 = some (some a) :=
  eltern_immer_hinterbliebene .nein beispielGeburt 2026 (by decide)

/-- § 1 Abs 3: Bei Eltern und bei Kindern in der Altersgrenze steht die Eigenschaft fest, auch wenn der Buchstabe offen ist. -/
theorem hinterbliebenW_offen_unterhalt :
    hinterbliebenW .eltern .offen beispielGeburt 2026 = .ja ∧ hinterbliebenW .kind .offen beispielGeburt 2024 = .ja ∧
    hinterbliebenW .kind .offen beispielGeburt 2025 = .nein ∧ hinterbliebenW .enkelGeschwister .nein ⟨2000, 1, 1⟩ 2024 = .nein ∧
    hinterbliebenW .lebensgefaehrte .offen beispielGeburt 2026 = .offen := by decide

/-- § 1 Abs 3 letzter Satz: nur lit a und b. -/
theorem nach_opferrente_nur_a_b :
    nachOpferrente (some .litA) = true ∧ nachOpferrente (some .litB) = true ∧ nachOpferrente (some .litC) = false ∧
    nachOpferrente (some .litD) = false ∧ nachOpferrente none = false := by decide

/-- § 1 Abs 4 lit b: zehn Jahre genau reichen nicht, ein Monat mehr genügt. lit a verlangt beide Zeitpunkte. -/
theorem wohnsitz_zehn_jahre :
    buergerschaftLitAB ⟨false, true, true, 120, false⟩ = .nein ∧
    buergerschaftLitAB ⟨false, true, true, 121, false⟩ = .ja ∧
    buergerschaftLitAB ⟨true, false, false, 0, false⟩ = .nein ∧
    buergerschaftLitAB ⟨true, true, false, 0, false⟩ = .ja ∧
    buergerschaftLitAB ⟨false, true, false, 200, false⟩ = .nein ∧
    buergerschaftLitAB ⟨false, false, true, 0, true⟩ = .ja ∧
    buergerschaftLitAB ⟨false, true, false, 0, true⟩ = .offen := by decide

/-- Ein Beispielfall zum Erlöschen. -/
def beispielKind : Erloeschensfall :=
  { stichtag := ⟨2024, 12, 31⟩, staatsbuergerschaftVerloren := false, neuePartnerschaft := false, verwandtschaft := .kind,
    kindNachLitB := true, geburt := beispielGeburt, erstrecktBis := none }

/-- § 15 Abs 1 lit c: Das Kind (geboren 2000) verliert den Anspruch erst im Jahr 2025, nicht am 24. Geburtstag. -/
theorem erloeschen_kinder :
    erloschen beispielKind = some none ∧ erloschen { beispielKind with stichtag := ⟨2025, 1, 1⟩ } = some (some .alter) ∧
    erloschen { beispielKind with stichtag := ⟨2024, 7, 5⟩ } = none ∧
    erloschen { beispielKind with stichtag := ⟨2024, 7, 6⟩ } = some none := by decide

/-- § 15 Abs 1 lit c Satz 2: Eine bis Ende 2026 bewilligte Erstreckung verschiebt das Erlöschen auf 2027; der Verlust der
Staatsbürgerschaft wirkt trotzdem. -/
theorem erloeschen_erstreckt :
    erloschen { beispielKind with stichtag := ⟨2026, 12, 31⟩, erstrecktBis := some 2026 } = some none ∧
    erloschen { beispielKind with stichtag := ⟨2027, 1, 1⟩, erstrecktBis := some 2026 } = some (some .alter) ∧
    erloschen { beispielKind with stichtag := ⟨2026, 1, 1⟩, erstrecktBis := some 2026, verwandtschaft := .enkelGeschwister } =
      some none ∧
    erloschen { beispielKind with erstrecktBis := some 2026, staatsbuergerschaftVerloren := true } =
      some (some .staatsbuergerschaftVerloren) := by decide

/-- § 15 Abs 1 lit c: Enkel und elternlose Geschwister verlieren ohne Erstreckung im Jahr nach dem 24. Geburtstag. -/
theorem erloeschen_enkel :
    erloschen { beispielKind with verwandtschaft := .enkelGeschwister } = some none ∧
    erloschen { beispielKind with verwandtschaft := .enkelGeschwister, stichtag := ⟨2025, 1, 1⟩ } = some (some .alter) := by decide

/-- § 15 Abs 1 lit c nennt nur die Kinder nach § 1 Abs 3 lit b: Für die der lit d antwortet das Modell nach § 15 nicht. -/
theorem erloeschen_kinder_lit_d :
    erloschen { beispielKind with kindNachLitB := false, stichtag := ⟨2030, 1, 1⟩ } = none := by decide

/-- § 15 Abs 1 lit a und b: Staatsbürgerschaftsverlust und neue Partnerschaft; Eltern verlieren wegen Heirat nichts. -/
theorem erloeschen_a_b :
    erloschen { beispielKind with staatsbuergerschaftVerloren := true } = some (some .staatsbuergerschaftVerloren) ∧
    erloschen { beispielKind with verwandtschaft := .witwe, neuePartnerschaft := true } = some (some .ehe) ∧
    erloschen { beispielKind with verwandtschaft := .eltern, neuePartnerschaft := true } = some none := by decide

/-- Ein Antrag auf Wiedergewährung nach dem Tod des neuen Ehegatten. -/
def beispielWiedergewaehrung : Wiedergewaehrung :=
  { eingestellt := ⟨2022, 1, 15⟩, antrag := ⟨2026, 3, 1⟩, staatsbuerger := true, ehe := true, endeDurchTod := true,
    schuldlosAufgeloest := false, ohneDeckung := true }

/-- § 15 Abs 5: 30 Monate nach dem 15. Jänner 2022 ist der 15. Juli 2024; ein Antrag an diesem Tag ist offen, am Tag danach besteht der Anspruch.
Eine Lebensgemeinschaft muss durch Tod geendet haben. -/
theorem wiedergewaehrung_grenze :
    wiedergewaehrung { beispielWiedergewaehrung with antrag := ⟨2024, 7, 15⟩ } = none ∧
    wiedergewaehrung { beispielWiedergewaehrung with antrag := ⟨2024, 7, 16⟩ } = some true ∧
    wiedergewaehrung beispielWiedergewaehrung = some true ∧
    wiedergewaehrung { beispielWiedergewaehrung with ehe := false, endeDurchTod := false, schuldlosAufgeloest := true } =
      some false ∧
    wiedergewaehrung { beispielWiedergewaehrung with endeDurchTod := false, schuldlosAufgeloest := true } = some true ∧
    wiedergewaehrung { beispielWiedergewaehrung with ohneDeckung := false } = some false ∧
    wiedergewaehrung { beispielWiedergewaehrung with staatsbuerger := false } = some false := by decide

end AustrianLawLean.OFG.Tatbestaende
