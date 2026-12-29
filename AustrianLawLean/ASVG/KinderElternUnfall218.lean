import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.ASVG.BemessungUnfall

/-!
# Waisen-, Eltern- und Geschwisterrente, Höchstausmaß (§§ 218, 219, 220 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 218 (`NOR12093714`), § 219 (`NOR12093715`), § 220 (`NOR12093716`).

Zitate:
* **§ 218 ASVG:**
  * § 218 Abs 1 Satz 1: „Den Kindern im Sinne des § 252 Abs. 1 Z. 1 bis 4 und Abs. 2 des Versicherten, dessen Tod durch einen Arbeitsunfall oder eine Berufskrankheit verursacht wurde, gebührt eine Waisenrente.“
  * § 218 Abs 1 Satz 2: „Nach Vollendung des 18. Lebensjahres wird die Waisenrente nur auf besonderen Antrag gewährt.“
  * § 218 Abs 2: „Die Waisenrente beträgt für jedes einfach verwaiste Kind jährlich 20 v. H., für jedes doppelt verwaiste Kind jährlich 30 v. H. der Bemessungsgrundlage.“
* **§ 219 ASVG:**
  * § 219 Abs 1: „Bedürftige Eltern (Großeltern) und unversorgte Geschwister des Versicherten, dessen Tod durch einen Arbeitsunfall oder eine Berufskrankheit verursacht wurde, haben Anspruch auf Eltern- beziehungsweise Geschwisterrente von zusammen jährlich 20 v. H. der Bemessungsgrundlage, wenn der Versicherte ihren Lebensunterhalt überwiegend bestritten hat.“
  * § 219 Abs 2 Satz 1: „Eltern (Großeltern) und Geschwistern gebührt eine Rente nur insoweit, als die Witwen(Witwer)rente und die Waisenrenten den Höchstbetrag der Hinterbliebenenrenten (§ 220) nicht erschöpfen.“
  * § 219 Abs 2 Satz 2: „Der Anspruch der Eltern geht dem der Großeltern, der Anspruch der Großeltern dem der Geschwister vor.“
  * § 219 Abs 3 Satz 1: „Den Eltern (Großeltern) gebührt die Rente für die Dauer ihrer Bedürftigkeit, den unversorgten Geschwistern bis zum vollendeten 18. Lebensjahr.“
  * § 219 Abs 3 Satz 2: „§ 252 Abs. 2 ist entsprechend anzuwenden.“
* **§ 220 ASVG:**
  * § 220 Satz 1: „Alle Hinterbliebenenrenten dürfen zusammen 80 vH der Bemessungsgrundlage nicht übersteigen und sind innerhalb dieses Höchstausmaßes verhältnismäßig zu kürzen.“
  * § 220 Satz 2: „Als Bemessungsgrundlage nach festen Beträgen gemäß § 181 Abs. 2 gilt, wenn eine Witwen(Witwer)rente beteiligt ist, die Bemessungsgrundlage gemäß § 181 Abs. 2 Z 1, in allen übrigen Fällen die Bemessungsgrundlage gemäß § 181 Abs. 2 Z 2.“
  * § 220 Satz 3: „Hiebei ist eine Witwen(Witwer)rente gemäß § 215 Abs. 3 und 4 nicht zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, Justiz (§ 218: 3 Treffer, § 219: 6, § 220: 0). VwGH und VfGH nicht abgefragt. 0 Treffer heißt nur: Unter dieser Norm ist im RIS nichts verzeichnet.

* **OGH RS0084462** (`ECLI:AT:OGH0002:1990:RS0084462`): Ein uneheliches Kind, dessen Vater nicht festgestellt ist, gilt nach dem Tod der Mutter als doppelt verwaist.
* **OGH RS0084457** (`ECLI:AT:OGH0002:1981:RS0084457`): Der höhere Satz für doppelt Verwaiste gilt auch, wenn der zweite Elternteil nicht versichert war.
* **OGH RS0108297** (`ECLI:AT:OGH0002:1997:RS0108297`): Die verstorbene Person muss vor dem Tod tatsächlich zu mehr als der Hälfte den Lebensunterhalt bestritten haben.
* **OGH RS0128950** (`ECLI:AT:OGH0002:2013:RS0128950`): Elternrente kommt im Wesentlichen nur in Betracht, wenn das eigene Einkommen unter dem halben Richtsatz liegt und die Differenz abgedeckt wurde.
* **OGH RS0108296** (`ECLI:AT:OGH0002:1997:RS0108296`) und **RS0108500** (`ECLI:AT:OGH0002:1997:RS0108500`): Bedürftigkeit wird zum Todeszeitpunkt geprüft; fällt sie später weg, endet die Elternrente.
* **OGH RS0108501** (`ECLI:AT:OGH0002:1997:RS0108501`): Reicht der Nachlass für fast zehn Jahre, besteht keine Bedürftigkeit.
* **OGH RS0126974** (`ECLI:AT:OGH0002:2011:RS0126974`): Auch Adoptiveltern.
* Ein Rechtssatz eines Oberlandesgerichtes (RW0000148) betrifft die Entziehung der Waisenrente eines Stiefkindes; nicht modelliert.

## Befunde

* Waisenrente ist 20 vom Hundert je einfach, 30 je doppelt verwaistem Kind, bis 18 ohne Antrag, danach nach den Regeln der Kindeseigenschaft (`asvg_218_waise`).
* Alle Hinterbliebenenrenten zusammen höchstens 80 vom Hundert der Bemessungsgrundlage, verhältnismäßig gekürzt; Eltern und Geschwister bekommen nur den Rest (`asvg_220_kuerzung`, `asvg_219_rest`).

## Spannungen

* **‚Hiebei‘ in § 220 Satz 3.** Ob die geschiedene Witwe nur bei der Wahl der festen Bemessungsgrundlage (Satz 2) oder schon beim Höchstausmaß (Satz 1) außer Betracht bleibt, sagt der Text nicht sicher. Gerechnet werden beide Lesarten; nur wo sie dasselbe ergeben, gibt es eine Antwort.

## Annahmen

* Gerechnet ab 1. Jänner 1979 (§ 218), 1. Jänner 1973 (§ 219) und 1. Jänner 1988 (§ 220); davor offen.
* Die festen Beträge des § 181 Abs 2 sind die des Jahres 2026 (`ASVG.BemessungUnfall`).

## Nicht modelliert

* Die Prüfung der Bedürftigkeit, der Unversorgtheit und des überwiegenden Unterhalts (Wertungen als Eingabe), das Ende der Elternrente und die Kindeseigenschaft der Enkel.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen
-/

-- Modultabelle: §§ 218 bis 220 ASVG, OGH RS0084462, RS0108297 | `asvg_218_waise`, `asvg_219_rest`, `asvg_220_kuerzung`

namespace AustrianLawLean.ASVG.KinderElternUnfall218

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG

/-- § 218 Abs 1: Anspruch auf Waisenrente. Die Kinder sind die des § 252 Abs 1 Z 1 bis 4 und Abs 2 (Enkel nicht); nach dem
    18. Lebensjahr nur auf besonderen Antrag (`Kindeseigenschaft.waisenpension`).
    @key 10008147/p218/abs1/satz1
    @key 10008147/p218/abs1/satz2 -/
def waisenrente (tag : Datum) (todDurchVersicherungsfall : Wertung) (k : Kindeseigenschaft.Kind) (enkel antrag : Bool)
    (freiwilligendienst : Wertung) : Wertung :=
  if Datum.lt tag ⟨1979, 1, 1⟩ then .offen
  else Wertung.und todDurchVersicherungsfall (Kindeseigenschaft.waisenpension k enkel antrag freiwilligendienst)

/-- § 218 Abs 2: Hundertsatz je Kind: 20 für einfach, 30 für doppelt verwaiste.
    @key 10008147/p218/abs2 -/
def waisenSatz (doppeltVerwaist : Bool) : Nat := if doppeltVerwaist then 30 else 20

/-- § 219 Abs 2 Satz 2: Welche Gruppe den Vorrang hat. -/
inductive Gruppe where
  | eltern | grosseltern | geschwister
  deriving DecidableEq, Repr

/-- § 219 Abs 1: Anspruch auf Eltern- (Großeltern-) bzw. Geschwisterrente für die Gruppe `g`. Eltern und Großeltern müssen
    `beduerftig`, Geschwister `unversorgt` sein; `ueberwiegend`: Die verstorbene Person hat den Lebensunterhalt überwiegend bestritten (RS0108297).
    @key 10008147/p219/abs1 -/
def elternGeschwisterAnspruch (tag : Datum) (g : Gruppe) (todDurchVersicherungsfall beduerftig unversorgt ueberwiegend : Wertung) :
    Wertung :=
  if Datum.lt tag ⟨1973, 1, 1⟩ then .offen
  else
    let lage := match g with
      | .eltern | .grosseltern => beduerftig
      | .geschwister => unversorgt
    Wertung.und todDurchVersicherungsfall (Wertung.und lage ueberwiegend)

/-- § 219 Abs 2 Satz 1: Von den zusammen 20 v. H. bleibt nur, was Witwen- und Waisenrenten unter 80 v. H. frei lassen.
    `belegt`: deren Hundertsätze zusammen.
    @key 10008147/p219/abs2/satz1 -/
def elternSatz (belegt : Nat) : Nat := min 20 (80 - belegt)

/-- § 219 Abs 2 Satz 2: Die Eltern gehen den Großeltern, diese den Geschwistern vor.
    @key 10008147/p219/abs2/satz2 -/
def vorrang (eltern grosseltern geschwister : Bool) : Option Gruppe :=
  if eltern then some .eltern else if grosseltern then some .grosseltern else if geschwister then some .geschwister else none

/-- § 219 Abs 3: Den Eltern und Großeltern gebührt die Rente, solange sie bedürftig sind; den Geschwistern, solange sie
    unversorgt sind, bis zum vollendeten 18. Lebensjahr, darüber hinaus nach § 252 Abs 2 entsprechend.
    @key 10008147/p219/abs3/satz1
    @key 10008147/p219/abs3/satz2 -/
def laeuft (g : Gruppe) (beduerftig unversorgt : Wertung) (k : Kindeseigenschaft.Kind) (freiwilligendienst : Wertung) : Wertung :=
  match g with
  | .eltern | .grosseltern => beduerftig
  | .geschwister => Wertung.und unversorgt (Kindeseigenschaft.kindeseigenschaft k freiwilligendienst)

/-! ## § 220: Höchstausmaß -/

/-- Eine Hinterbliebenenrente mit ihrem Hundertsatz; `geschieden`: Witwen(Witwer)rente nach § 215 Abs 3 und 4;
    `nachrangig`: Eltern-, Großeltern- oder Geschwisterrente (§ 219 Abs 2). -/
structure Anteil where
  prozent : Nat
  geschieden : Bool
  nachrangig : Bool
  deriving DecidableEq, Repr

/-- § 219 Abs 2 Satz 1 und § 220 Satz 1 und 3: Die Rente in Cent für jeden Anteil (Reihenfolge wie die Eingabe),
    abgerundet. Witwen(Witwer)- und Waisenrenten werden verhältnismäßig auf höchstens 80 v. H. gekürzt; Eltern-,
    Großeltern- und Geschwisterrenten bekommen nur, was jene frei lassen (höchstens zusammen 20 v. H., `elternSatz`), unter
    sich verhältnismäßig. Nach § 219 Abs 2 Satz 2 sind als `nachrangig` nur die Renten der vorrangigen Gruppe einzugeben.
    `mitGeschiedenen`: Zählt die geschiedene Rente beim Höchstausmaß mit (Lesart)?
    @key 10008147/p219/abs2/satz1 -/
def renten (mitGeschiedenen : Bool) (bgl : Nat) (anteile : List Anteil) : List Nat :=
  let zaehlt := fun (a : Anteil) => mitGeschiedenen || !a.geschieden
  let summe := (anteile.filter (fun a => zaehlt a && !a.nachrangig)).foldl (fun s a => s + a.prozent) 0
  let nach := (anteile.filter (·.nachrangig)).foldl (fun s a => s + a.prozent) 0
  let rest := min nach (elternSatz (min summe 80))
  anteile.map (fun a =>
    if a.nachrangig then bgl * a.prozent * rest / (100 * nach)
    else if zaehlt a && decide (80 < summe) then bgl * a.prozent * 80 / (100 * summe)
    else bgl * a.prozent / 100)

/-- § 220: die Renten, wenn beide Lesarten von ‚Hiebei‘ dasselbe ergeben, sonst `none`; vor 1988 `none`.
    @key 10008147/p220/t1/satz1
    @key 10008147/p220/t1/satz3 -/
def gekuerzt (tag : Datum) (bgl : Nat) (anteile : List Anteil) : Option (List Nat) :=
  if Datum.lt tag ⟨1988, 1, 1⟩ then none
  else if renten true bgl anteile = renten false bgl anteile then some (renten true bgl anteile) else none

/-- § 220 Satz 2 und 3: die feste Bemessungsgrundlage nach § 181 Abs 2 (2026): Z 1, wenn eine Witwen(Witwer)rente beteiligt
    ist (eine geschiedene zählt nicht), sonst Z 2.
    @key 10008147/p220/t1/satz2 -/
def festeGrundlage (witwenrenteBeteiligt : Bool) : Nat :=
  if witwenrenteBeteiligt then BemessungUnfall.fest181Abs2Z1_2026 else BemessungUnfall.fest181Abs2Z2_2026

/-! ## Sätze -/

/-- § 218: Bis 18 ohne Antrag, Enkel nie; der Tod muss Unfallfolge sein; 20 bzw. 30 v. H. -/
theorem asvg_218_waise :
    let k := Kindeseigenschaft.ohneGrund 17
    waisenrente ⟨2026, 1, 1⟩ .ja k false false .nein = .ja ∧
    waisenrente ⟨2026, 1, 1⟩ .nein k false false .nein = .nein ∧
    waisenrente ⟨2026, 1, 1⟩ .offen k false false .nein = .offen ∧
    waisenrente ⟨2026, 1, 1⟩ .ja k true true .nein = .nein ∧
    waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.ohneGrund 18) false true .nein = .nein ∧
    waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.lernend 18) false true .nein = .ja ∧
    waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.lernend 18) false false .nein = .nein ∧
    waisenrente ⟨1978, 12, 31⟩ .ja k false false .nein = .offen ∧
    waisenSatz false = 20 ∧ waisenSatz true = 30 := by decide

/-- § 219: Alle Voraussetzungen der Gruppe; vom Höchstausmaß bleibt nur der Rest; Eltern vor Großeltern vor Geschwistern. -/
theorem asvg_219_rest :
    elternGeschwisterAnspruch ⟨2026, 1, 1⟩ .eltern .ja .ja .nein .ja = .ja ∧
    elternGeschwisterAnspruch ⟨2026, 1, 1⟩ .grosseltern .ja .nein .ja .offen = .nein ∧
    elternGeschwisterAnspruch ⟨2026, 1, 1⟩ .geschwister .ja .nein .ja .ja = .ja ∧
    elternGeschwisterAnspruch ⟨2026, 1, 1⟩ .geschwister .ja .ja .nein .ja = .nein ∧
    elternGeschwisterAnspruch ⟨2026, 1, 1⟩ .eltern .ja .ja .ja .nein = .nein ∧
    elternGeschwisterAnspruch ⟨1972, 12, 31⟩ .eltern .ja .ja .ja .ja = .offen ∧
    elternSatz 0 = 20 ∧ elternSatz 60 = 20 ∧ elternSatz 61 = 19 ∧ elternSatz 80 = 0 ∧ elternSatz 100 = 0 ∧
    vorrang true true true = some .eltern ∧ vorrang false true true = some .grosseltern ∧
    vorrang false false true = some .geschwister ∧ vorrang false false false = none ∧
    laeuft .eltern .ja .nein (Kindeseigenschaft.ohneGrund 40) .nein = .ja ∧
    laeuft .grosseltern .nein .ja (Kindeseigenschaft.ohneGrund 10) .nein = .nein ∧
    laeuft .geschwister .nein .ja (Kindeseigenschaft.ohneGrund 17) .nein = .ja ∧
    laeuft .geschwister .nein .ja (Kindeseigenschaft.ohneGrund 18) .nein = .nein ∧
    laeuft .geschwister .nein .ja (Kindeseigenschaft.lernend 20) .nein = .ja ∧
    laeuft .geschwister .ja .nein (Kindeseigenschaft.ohneGrund 17) .nein = .nein := by decide

/-- § 220: 20 und zweimal 30 v. H. sind genau 80 und bleiben; dreimal 30 und 20 (110) werden verhältnismäßig gekürzt. Mit
    einer geschiedenen Rente hängt die Antwort an der Lesart. -/
theorem asvg_220_kuerzung :
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨20, false, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩] = some [880000, 1320000, 1320000] ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨20, false, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩] =
      some [640000, 960000, 960000, 960000] ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨20, true, false⟩, ⟨30, false, false⟩, ⟨30, false, false⟩] = some [880000, 1320000, 1320000] ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨20, true, false⟩, ⟨40, false, false⟩, ⟨30, false, false⟩] = none ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨40, false, false⟩, ⟨30, false, false⟩, ⟨20, false, true⟩] = some [1760000, 1320000, 440000] ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨40, false, false⟩, ⟨40, false, false⟩, ⟨20, false, true⟩] = some [1760000, 1760000, 0] ∧
    gekuerzt ⟨2026, 1, 1⟩ 4400000 [⟨40, false, false⟩, ⟨40, false, false⟩, ⟨20, false, false⟩, ⟨20, false, true⟩] =
      some [1408000, 1408000, 704000, 0] ∧
    gekuerzt ⟨2026, 1, 1⟩ 1000000 [⟨60, false, false⟩, ⟨10, false, true⟩, ⟨20, false, true⟩] =
      some [600000, 66666, 133333] ∧
    gekuerzt ⟨2026, 1, 1⟩ 1000000 [⟨10, false, true⟩, ⟨10, false, true⟩] = some [100000, 100000] ∧
    gekuerzt ⟨1987, 12, 31⟩ 4400000 [⟨20, false, false⟩] = none ∧
    festeGrundlage true = 1705765 ∧ festeGrundlage false = 852818 := by decide

/-- Die ersten gerechneten Tage der §§ 218 bis 220. -/
theorem asvg_218_stichtage :
    waisenrente ⟨1979, 1, 1⟩ .ja (Kindeseigenschaft.ohneGrund 17) false false .nein = .ja ∧
    elternGeschwisterAnspruch ⟨1973, 1, 1⟩ .eltern .ja .ja .ja .ja = .ja ∧
    gekuerzt ⟨1988, 1, 1⟩ 1000000 [⟨40, false, false⟩] = some [400000] := by decide

/-- § 220: Gekürzt wird erst über 80 v. H.; die beiden Lesarten von ‚Hiebei‘ liefern bei einer geschiedenen Witwe
    verschiedene Beträge. -/
theorem asvg_220_schwelle :
    renten true 1000000 [⟨41, false, false⟩, ⟨40, false, false⟩] = [404938, 395061] ∧
    renten true 1000000 [⟨40, false, false⟩, ⟨40, false, false⟩, ⟨20, true, false⟩] = [320000, 320000, 160000] ∧
    renten false 1000000 [⟨40, false, false⟩, ⟨40, false, false⟩, ⟨20, true, false⟩] = [400000, 400000, 200000] := by decide

end AustrianLawLean.ASVG.KinderElternUnfall218
