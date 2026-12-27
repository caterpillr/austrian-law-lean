import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Jagdgesetz 2004: Verbote bei der Ausübung der Jagd (§ 40)

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 10000088. Dokumentnummern: § 2 (`LTI40053949`, seit 1. 4. 2026), § 40 (`LTI40051040`, seit 20. 8. 2024),
§ 70 (`LTI40053961`, seit 1. 4. 2026).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 2 Abs 10:** „Die Nachtzeit ist die Zeit von neunzig Minuten nach Sonnenuntergang bis neunzig Minuten vor Sonnenaufgang.“
* **§ 40 Abs 1 lit e:** „dem Schalen- und dem Federwild sowie den Hasen zur Nachtzeit nachzustellen. Das Verbot trifft nicht die Jagd auf
  Schwarzwild und Stockenten sowie auf Auer- und Birkhahnen;“
* **§ 40 Abs 1 lit c (Auszug):** „mit Schrot, Posten oder gehacktem Blei auf Schalenwild oder Murmeltiere zu schießen; der Fangschuss und
  der Hegeabschuss mit der Faustfeuerwaffe oder mit Schrot in weidgerechter Weise ist jedoch erlaubt;“
* **§ 40 Abs 1 lit k:** „innerhalb einer Zone von 100m entlang der Jagdgebietsgrenze ohne schriftliches Einverständnis des Jagdnachbarn
  Hochstände zu halten oder zu errichten;“
* **§ 40 Abs 1 lit m (Auszug):** „die Ankirrung von Schalenwild – mit Ausnahme von Schwarzwild – außerhalb von Fütterungsanlagen.“
* **§ 40 Abs 5 (Auszug):** „ist der Bezirksverwaltungsbehörde 14 Tage vor der geplanten Durchführung […] schriftlich anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 40 in dieser Fassung gilt seit 20. August 2024, § 70 seit 1. April 2026. Die Nachtzeit des § 2 Abs 10 ist aus der Fassung ab 1. April
2026 gelesen; ob sie davor gleich lautete, ist nicht geprüft (`tageszeit` hat kein Datum, `nachtjagdVerboten` nimmt die Lage als Eingabe). Die Funktionen geben vor dem 20. August 2024 `none`; frühere
Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (VwGH, Rechtssätze): „JagdG Tir 2004 §40“ (1 Treffer).
* **VwGH Ra 2017/03/0012** (1. 3. 2017, ECLI:AT:VWGH:2017:RA2017030012.L01): »Das Verbot der Ankirrung nach § 40 Abs 1 lit m Tir JagdG
  2004 ist bereits dadurch erfüllt, dass Futtermittel zum Anlocken von Wild (vgl § 2 Abs 5 Tir JagdG 2004) ausgelegt werden, und zwar in
  einer solchen Art und Weise, dass nicht nur Schwarzwild, sondern auch anderes Schalenwild angelockt werden kann. Es reicht also aus, dass
  die Fütterung außerhalb einer dazu bestimmten Fütterungsanlage vorgenommen wird, ohne dass es darauf ankommt, dass tatsächlich ein
  bestimmtes Tier angelockt wird«. Modelliert in `ankirrungVerboten`: Es zählt, was angelockt werden **kann**. Die Entscheidung erging zur
  Fassung vor 2024.

## Befunde

* **In Tirol beginnt die Nacht erst neunzig Minuten nach Sonnenuntergang (`nacht_grenze_tirol`).**
* **Ein Futter, das auch Rotwild anlocken kann, ist außerhalb einer Fütterungsanlage verboten, auch wenn nur Schwarzwild gemeint ist,
  außer bei zulässiger Ankirrung nach Abs 5 oder behördlichem Auftrag nach § 52 (`ankirrung_auch_andere`).**
* **Hasen sind in Tirol vom Nachtverbot erfasst, Stockenten nicht (`hase_nachts`).**

## Nicht modelliert

* lit c Bolzen und Pfeile; von lit d alles außer dem Abstand der Lappjagd und den Booten; die Geldstrafe bis 2 000 Euro zu Abs 5 (§ 70 Abs 2 Z 19).
* lit a (verbotene Waffen nach dem Waffengesetz), lit b (Mindestenergie; die Verordnung nach Abs 6 ist nicht gelesen), lit f, g, h, j, l,
  die Verordnungen und Bewilligungen nach Abs 2 bis 4 (Eingabe `ausnahme`), das Verfahren des Abs 5 mit Auflagen.
* Verschulden, Verjährung und Verfall (§ 70 Abs 3).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000088/p40/abs1/lita: Verbotene Waffen und Munition samt Verweis auf das Waffengesetz; nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs1/litb: Patronen ohne ausreichende Wirkung; die Verordnung nach Abs 6 ist nicht gelesen.
* @nicht-modelliert 10000088/p40/abs1/litf: Künstliche Lichtquellen und Zielgeräte; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs1/litg: Schlingen, Leimruten und Fanggeräte; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs1/lith: Selbstschüsse, Netze, Lockvögel, Gift und ähnliche Mittel; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs1/litj: Brackierjagd auf Schalenwild; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs1/litl: Einsprünge und Wintergatter; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs5/satz2: Bestätigung durch die Behörde; ihre Zustimmung ist nur Eingabe.
* @nicht-modelliert 10000088/p2/abs1: Jagdbare Tiere nach der Anlage; der Katalog ist nicht abgebildet.
* @nicht-modelliert 10000088/p2/abs2: Begriff Haustiere; in diesem Paket nicht verwendet.
* @nicht-modelliert 10000088/p2/abs3: Begriff Nutztiere; in diesem Paket nicht verwendet.
* @nicht-modelliert 10000088/p2/abs4: Begriff Gehege; in diesem Paket nicht verwendet.
* @nicht-modelliert 10000088/p2/abs5: Begriff Jagdschutz; in diesem Paket nicht verwendet.
* @nicht-modelliert 10000088/p2/abs6: Begriff Ankirrung; ob eine Ankirrung vorliegt, ist Eingabe.
* @nicht-modelliert 10000088/p2/abs7: Begriff Wildschaden; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs8: Begriff Jagdschaden; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs9: Jagdjahr vom 1. April bis 31. März; in diesem Modul nicht gebraucht.
* @nicht-modelliert 10000088/p2/abs11: Begriff Erhaltungszustand einer Art; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs12: Begriff Erhaltungszustand eines Lebensraumes; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs13: Begriff Verjüngungsdynamik; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs14: Begriff Wildbestandserhebung; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs15: Begriff Fallwild; ob Fallwild vorliegt, ist Eingabe.
* @nicht-modelliert 10000088/p2/abs16: Begriff anerkannte Umweltorganisation; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs17: Begriff invasive gebietsfremde Arten; nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs18: Begriff Schadtiere (Großraubwild); nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p2/abs19: Begriff Risikotiere (Großraubwild); nicht Gegenstand dieses Pakets.
* @nicht-modelliert 10000088/p40/abs2: Ausnahmen vom Nachtverbot durch Verordnung; nur als Eingabe ‚ausnahme‘.
* @nicht-modelliert 10000088/p40/abs2a: Bewilligung von Ausnahmen vom Nachtverbot auf Antrag; nur als Eingabe ‚ausnahme‘.
* @nicht-modelliert 10000088/p40/abs3: Bewilligung von Ausnahmen (Nachtzeit, Narkosegewehre); die Nachtausnahme nur als Eingabe ‚ausnahme‘, Narkosegewehre nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs4: Befristung, Auflagen und Bedingungen der Bewilligungen; in diesem Paket nicht formalisiert.
* @nicht-modelliert 10000088/p40/abs6: Ermächtigung, die Mindestenergiewerte durch Verordnung festzulegen; in diesem Paket nicht formalisiert.
-/

-- Modultabelle: § 40 Tiroler Jagdgesetz 2004: Nachtzeit, Schrot, Fütterungsanlagen, Lappjagd, Boote, Hochstände, Ankirrung samt Anzeige | `nacht_grenze_tirol`, `ankirrung_auch_andere`

namespace AustrianLawLean.TirJagdG.Verbote

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der gelesenen Fassung des § 40. -/
def giltAb : Datum := ⟨2024, 8, 20⟩

/-- Wild, soweit § 40 Abs 1 lit c, e und m unterscheidet. **Lesart:** Schalenwild wie in `TirJagdG.Abschuss.Art`. -/
inductive Wild where
  | schalenOhneSchwarz
  | schwarz
  | murmel
  | hase
  | stockente
  | auerOderBirkhahn
  | sonstigesFederwild
  | haarwildSonst
  deriving DecidableEq, Repr

/-- Schalenwild (siehe `Wild`). -/
def schalenwild : Wild → Bool
  | .schalenOhneSchwarz | .schwarz => true
  | _ => false

/-- § 40 Abs 1 lit e: Vom Nachtverbot erfasst sind Schalen- und Federwild sowie Hasen, ausgenommen Schwarzwild, Stockenten und Auer- und
    Birkhahnen. -/
def nachtverbotErfasst : Wild → Bool
  | .schalenOhneSchwarz | .hase | .sonstigesFederwild => true
  | _ => false

/-- Lage zur Nachtzeit. -/
inductive Tageszeit where
  | tag
  | nacht
  /-- Genau am Beginn oder Ende. -/
  | grenze
  deriving DecidableEq, Repr

/-- § 2 Abs 10: Nachtzeit von neunzig Minuten nach Sonnenuntergang `su` bis neunzig Minuten vor Sonnenaufgang `sa`, in Minuten ab
    Mitternacht desselben Tages. `none`, wenn der Aufgang nicht vor dem Untergang liegt oder eine Zeit nicht in den Tag passt.
    @key 10000088/p2/abs10 -/
def tageszeit (sa su uhrzeit : Nat) : Option Tageszeit :=
  if ¬ (sa < su ∧ su < 1440 ∧ uhrzeit < 1440) then none
  else some <|
    if su + 90 < uhrzeit ∨ uhrzeit + 90 < sa then .nacht
    else if uhrzeit = su + 90 ∨ uhrzeit + 90 = sa then .grenze
    else .tag

/-- § 40 Abs 1 lit e mit Abs 2, 2a, 3 und § 39 Abs 1: Ist das Nachstellen verboten? `ausnahme` sagt, ob eine Verordnung, eine
    Bewilligung oder ein Auftrag der Behörde nach § 52 greift; kümmerndes und krankes Wild darf auch zur Nachtzeit erlegt werden. `none` vor dem 20. August 2024.
    @key 10000088/p40/abs1/satz1
    @key 10000088/p40/abs1/lite
    @key 10000088/p39/abs1/satz1 -/
def nachtjagdVerboten (d : Datum) (wild : Wild) (zeit : Tageszeit) (ausnahme : Bool) (kuemmerndOderKrank : Wertung) :
    Option Wertung :=
  if Datum.lt d giltAb then none
  else some <|
    if !nachtverbotErfasst wild || ausnahme then nein
    else match zeit with
      | .tag => nein
      | .nacht => nicht kuemmerndOderKrank
      | .grenze => und (nicht kuemmerndOderKrank) offen

/-- § 40 Abs 1 lit c: Schrot, Posten oder gehacktes Blei auf Schalenwild oder Murmeltiere; der Fangschuss und der Hegeabschuss mit Schrot
    in weidgerechter Weise sind erlaubt (`fangOderHegeschussMitSchrot`, `weidgerecht`). **Annahme:** keine Zulässigkeit nach § 52a Abs 2
    dritter Satz, § 52b Abs 8 oder einer Verordnung nach § 52a Abs 8 (§ 70 Abs 1 Z 16 nimmt diese Fälle aus).
    @key 10000088/p40/abs1/litc -/
def schrotVerboten (d : Datum) (wild : Wild) (fangOderHegeschussMitSchrot : Bool) (weidgerecht : Wertung) : Option Wertung :=
  if Datum.lt d giltAb then none
  else some <|
    if !(schalenwild wild || decide (wild = .murmel)) then nein
    else if fangOderHegeschussMitSchrot then nicht weidgerecht else ja

/-- § 40 Abs 1 lit d: Lappjagd innerhalb von 300 Metern zur Jagdgebietsgrenze. **Lesart:** die 300 Meter gehören zur Zone. Das
    Abklingeln der Felder und die Jagd aus Flugzeugen oder fahrenden Kraftfahrzeugen sind nicht abgebildet.
    @key 10000088/p40/abs1/litd -/
def lappjagdVerboten (d : Datum) (abstandMeter : Nat) : Option Bool :=
  if Datum.lt d giltAb then none else some (decide (abstandMeter ≤ 300))

/-- § 40 Abs 1 lit d: Jagd aus Booten mit mehr als fünf Kilometern pro Stunde Antriebsgeschwindigkeit (in Metern pro Stunde). -/
def bootVerboten (d : Datum) (meterProStunde : Nat) : Option Bool :=
  if Datum.lt d giltAb then none else some (decide (5000 < meterProStunde))

/-- § 40 Abs 1 lit i: Schalenwild während der Fütterungszeit an der für die Art bestimmten Fütterungsanlage erlegen; kümmerndes und
    krankes Wild ist ausgenommen (§ 39 Abs 1).
    @key 10000088/p40/abs1/liti -/
def fuetterungVerboten (d : Datum) (wild : Wild) (anlageFuerArt fuetterungszeit : Bool) (kuemmerndOderKrank : Wertung) :
    Option Wertung :=
  if Datum.lt d giltAb then none
  else some <|
    if schalenwild wild && anlageFuerArt && fuetterungszeit then nicht kuemmerndOderKrank else nein

/-- § 40 Abs 1 lit k: Hochstand in `abstandMeter` zur Grenze ohne schriftliches Einverständnis des Jagdnachbarn.
    @key 10000088/p40/abs1/litk -/
def hochstandVerboten (d : Datum) (abstandMeter : Nat) (einverstaendnisSchriftlich : Bool) : Option Bool :=
  if Datum.lt d giltAb then none else some (decide (abstandMeter ≤ 100) && !einverstaendnisSchriftlich)

/-- § 40 Abs 1 lit m: Ankirrung außerhalb von Fütterungsanlagen. `kannAndereAnlocken`: Kann das ausgelegte Futter auch Schalenwild außer
    Schwarzwild anlocken (VwGH Ra 2017/03/0012)? `zulaessigNachAbs5`: eine nach Abs 5 zulässige Ankirrung von Rot- und Rehwild.
    `behoerdlicherAuftrag`: Ankirrung auf Grund eines Auftrags der Behörde nach § 52 (dort nicht näher modelliert).
    @key 10000088/p40/abs1/litm -/
def ankirrungVerboten (d : Datum) (kannAndereAnlocken inFuetterungsanlage zulaessigNachAbs5 behoerdlicherAuftrag : Bool) :
    Option Bool :=
  if Datum.lt d giltAb then none
  else some (kannAndereAnlocken && !inFuetterungsanlage && !zulaessigNachAbs5 && !behoerdlicherAuftrag)

/-- § 40 Abs 5: Stand der Behörde zur angezeigten Ankirrung. -/
inductive Behoerde where
  | schweigt
  | stimmtZu
  | untersagt (am : Datum)
  deriving DecidableEq, Repr

/-- § 40 Abs 5: Darf die angezeigte Ankirrung am Tag `am` ausgeführt werden, wenn die Anzeige am Tag `anzeige` vorlag? Zustimmung: ja;
    fristgerecht (14 Tage) untersagt: nein; sonst erst nach den 14 Tagen (bei freiem letztem Tag offen, **Lesart**). Liegt am Tag `am`
    schon ein verspäteter Bescheid vor, ist das Ergebnis `offen`: Nach Satz 4 darf ausgeführt werden, § 70 Abs 2 Z 19 bestraft aber das
    Zuwiderhandeln gegen „einem schriftlichen Untersagungsbescheid“ ohne Rücksicht auf die Frist (**Lesart**: der Bescheid ist bis zu
    seiner Aufhebung wirksam). `none` vor dem 20. August 2024 und wenn `am` oder der Bescheid vor der Anzeige liegen.
    @key 10000088/p40/abs5/satz3-5 -/
def ankirrungDarf (anzeige am : Datum) (b : Behoerde) : Option Wertung :=
  if Datum.lt anzeige giltAb || Datum.lt am anzeige then none
  else
    let ende := anzeige.plusTage 14
    let abgelaufen := nicht (rechtzeitigMitOderOhneVerschiebung ende am)
    match b with
    | .stimmtZu => some ja
    | .untersagt v =>
        if Datum.lt v anzeige then none
        else some <| match rechtzeitigMitOderOhneVerschiebung ende v with
          | .nein => if Datum.le v am then offen else abgelaufen
          | r => und (nicht r) abgelaufen
    | .schweigt => some abgelaufen

/-- § 40 Abs 5 Satz 1: Die Ankirrung ist „14 Tage vor der geplanten Durchführung“ anzuzeigen. Zurückberechnete Frist gegenüber einer
    Behörde: fällt der 14. Tag davor auf einen freien Tag, ist offen, ob er oder der vorangehende Tag gilt
    (`Fristfunktion.rueckwaertsBehoerde`, **Lesart**). `none` vor dem 20. August 2024.
    @key 10000088/p40/abs5/satz1 -/
def ankirrungAnzeigeRechtzeitig (anzeige durchfuehrung : Datum) : Option Wertung :=
  if Datum.lt anzeige giltAb then none
  else if Datum.lt durchfuehrung giltAb then none
  else some ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (durchfuehrung.toTag - 14)).rechtzeitig anzeige.toTag)

/-- § 70 Abs 1 Z 16 und 17: Höchststrafe für Verstöße gegen § 40 Abs 1 in Euro; der Versuch ist strafbar (Abs 4). `none` vor dem
    1. April 2026. -/
def hoechststrafeEuro (tattag : Datum) : Option Nat :=
  if Datum.lt tattag ⟨2026, 4, 1⟩ then none else some 6000

/-! ## Sätze -/

/-- Untergang 17:00 (1020), Aufgang 07:00 (420): Nacht erst nach 18:30. -/
theorem nacht_grenze_tirol :
    tageszeit 420 1020 1111 = some .nacht ∧ tageszeit 420 1020 1110 = some .grenze ∧ tageszeit 420 1020 1109 = some .tag ∧
    tageszeit 420 1020 329 = some .nacht ∧ tageszeit 420 1020 330 = some .grenze ∧ tageszeit 420 1020 331 = some .tag := by decide

/-- Ein Untergang vor dem Aufgang oder eine Uhrzeit ab 24:00 ist keine mögliche Eingabe. -/
theorem tageszeit_tirol_unmoeglich :
    tageszeit 1020 420 600 = none ∧ tageszeit 420 420 600 = none ∧ tageszeit 420 1440 600 = none ∧
    tageszeit 420 1020 1440 = none := by decide

/-- Hasen sind vom Nachtverbot erfasst, Stockenten, Schwarzwild und Birkhahnen nicht. -/
theorem hase_nachts :
    nachtjagdVerboten ⟨2026, 11, 1⟩ .hase .nacht false nein = some ja ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .stockente .nacht false nein = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .schwarz .nacht false nein = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .auerOderBirkhahn .nacht false nein = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .hase .nacht true nein = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .schalenOhneSchwarz .nacht false ja = some nein ∧
    nachtjagdVerboten ⟨2024, 8, 19⟩ .hase .nacht false nein = none := by decide +kernel

/-- Schrot auf ein Murmeltier ist verboten, beim weidgerechten Fangschuss erlaubt, bei ungeklärter Weidgerechtigkeit offen. -/
theorem schrot_fangschuss :
    schrotVerboten ⟨2026, 9, 1⟩ .murmel false ja = some ja ∧ schrotVerboten ⟨2026, 9, 1⟩ .murmel true ja = some nein ∧
    schrotVerboten ⟨2026, 9, 1⟩ .schalenOhneSchwarz true offen = some offen ∧
    schrotVerboten ⟨2026, 9, 1⟩ .hase false ja = some nein := by decide +kernel

/-- Ein Futter, das auch anderes Schalenwild anlocken kann, ist außerhalb einer Fütterungsanlage verboten. -/
theorem ankirrung_auch_andere :
    ankirrungVerboten ⟨2026, 9, 1⟩ true false false false = some true ∧
    ankirrungVerboten ⟨2026, 9, 1⟩ false false false false = some false ∧
    ankirrungVerboten ⟨2026, 9, 1⟩ true true false false = some false ∧
    ankirrungVerboten ⟨2026, 9, 1⟩ true false true false = some false ∧
    ankirrungVerboten ⟨2026, 9, 1⟩ true false false true = some false := by decide +kernel

/-- Zustimmung oder Schweigen: ohne Antwort erst nach dem 14. Tag. -/
theorem ankirrung_anzeige_grenze :
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ .schweigt = some nein ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ .schweigt = some ja ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ .stimmtZu = some ja ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩ (.untersagt ⟨2026, 10, 10⟩) = some nein := by decide +kernel

/-- Ein Bescheid vom 20. Oktober kommt zu spät: Am 19. durfte gekirrt werden, ab dem 20. ist es offen. Vor der Anzeige gibt es keine
    Antwort. -/
theorem verspaetet_untersagt_ankirrung :
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 19⟩ (.untersagt ⟨2026, 10, 20⟩) = some ja ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 20⟩ (.untersagt ⟨2026, 10, 20⟩) = some offen ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ .stimmtZu = none ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 20⟩ (.untersagt ⟨2026, 9, 30⟩) = none := by decide +kernel

/-- Durchführung am Freitag, 16. Oktober 2026: Die Anzeige am 2. Oktober ist rechtzeitig, am 3. zu spät. Bei Durchführung am Samstag,
    17. Oktober, fällt der 14. Tag davor auf Samstag, den 3.: Für den 3. ist offen, der 2. reicht sicher. -/
theorem anzeige_vorlauf :
    ankirrungAnzeigeRechtzeitig ⟨2026, 10, 2⟩ ⟨2026, 10, 16⟩ = some ja ∧
    ankirrungAnzeigeRechtzeitig ⟨2026, 10, 3⟩ ⟨2026, 10, 16⟩ = some nein ∧
    ankirrungAnzeigeRechtzeitig ⟨2026, 10, 2⟩ ⟨2026, 10, 17⟩ = some ja ∧
    ankirrungAnzeigeRechtzeitig ⟨2026, 10, 3⟩ ⟨2026, 10, 17⟩ = some offen := by decide +kernel

/-- Die Grenzen: 300 und 100 Meter gehören zur Zone, 5 km/h sind noch erlaubt. -/
theorem abstand_grenzen_tirol :
    lappjagdVerboten ⟨2026, 9, 1⟩ 300 = some true ∧ lappjagdVerboten ⟨2026, 9, 1⟩ 301 = some false ∧
    hochstandVerboten ⟨2026, 9, 1⟩ 100 false = some true ∧ hochstandVerboten ⟨2026, 9, 1⟩ 101 false = some false ∧
    hochstandVerboten ⟨2026, 9, 1⟩ 100 true = some false ∧
    bootVerboten ⟨2026, 9, 1⟩ 5000 = some false ∧ bootVerboten ⟨2026, 9, 1⟩ 5001 = some true := by decide +kernel

example : fuetterungVerboten ⟨2027, 1, 10⟩ .schalenOhneSchwarz true true nein = some ja := by decide +kernel
example : fuetterungVerboten ⟨2027, 1, 10⟩ .schalenOhneSchwarz true true ja = some nein := by decide +kernel
example : fuetterungVerboten ⟨2027, 1, 10⟩ .schalenOhneSchwarz true false nein = some nein := by decide +kernel
example : hoechststrafeEuro ⟨2026, 4, 1⟩ = some 6000 := by decide +kernel
example : hoechststrafeEuro ⟨2026, 3, 31⟩ = none := by decide +kernel

/-- Randtage der Ankirrung und die letzte Minute des Tages. -/
example : ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ .stimmtZu = some ja ∧
    ankirrungDarf ⟨2024, 8, 20⟩ ⟨2024, 8, 20⟩ .stimmtZu = some ja ∧
    ankirrungDarf ⟨2026, 10, 1⟩ ⟨2026, 10, 5⟩ (.untersagt ⟨2026, 10, 1⟩) = some nein ∧
    tageszeit 420 1439 1439 = some .tag := by decide +kernel

end AustrianLawLean.TirJagdG.Verbote
