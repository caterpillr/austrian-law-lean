import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Jagdgesetz 1986: Sachliche Verbote und Wildfolge (§ 58)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000850. Dokumentnummern: § 58 (`LST40036281`, seit 7. Juli 2026), § 77
(`LST40012153`, seit 1. Jänner 2002).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 58 Abs 2 Z 2:** „mit Schrot, Posten oder gehacktem Blei auf Schalenwild und Murmeltiere zu schießen; der Fangschuss mit Schrot ist
  erlaubt;“
* **§ 58 Abs 2 Z 3:** „auf Schalenwild mit Kugelpatronen zu schießen, deren Auftreffenergie auf 100 Meter Entfernung weniger als 2.000
  Joule, bei Rehwild weniger als 1.000 Joule beträgt;“
* **§ 58 Abs 2 Z 10:** „die Jagd auf Schalenwild und Federwild zur Nachtzeit – das ist die Zeit von einer Stunde nach Sonnenuntergang bis
  eine Stunde vor Sonnenaufgang – auszuüben; ausgenommen von diesem Verbot ist die Jagd auf Schwarzwild, Auer-, Birk- und Rackelhahnen,
  Wildgänse, Wildenten und Waldschnepfen;“
* **§ 58 Abs 2 Z 15:** „innerhalb einer Zone von 100 Meter entlang der Jagdgebietsgrenze Reviereinrichtungen wie Ansitzeinrichtungen,
  Fütterungen und Salzlecken zu errichten und für die Jagdausübung zu verwenden;“
* **§ 58 Abs 3b (Auszug):** „Voraussetzung für die Verwendung dieser Geräte ist der Nachweis der Absolvierung eines von der Steirischen
  Landesjägerschaft abzuhaltenden Schulungskurses über die ordnungsgemäße Handhabung von künstlichen Nachtzielhilfen. Die Verwendung von
  Nachtzielgeräten gemäß Z 1 und 5 bedarf darüber hinaus der Zustimmung des Jagdausübungsberechtigten des jeweiligen Reviers.“
* **§ 58 Abs 4 (Auszug):** „darf dorthin, sofern nicht mit der /dem Jagdausübungsberechtigten dieses Jagdgebietes ein schriftliches
  Wildfolgeübereinkommen besteht, nicht verfolgt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 58 in dieser Fassung gilt seit 7. Juli 2026 (§ 84 Abs 26 Z 1 nennt Abs 2a, 2c Z 6, 2e bis 2h, 3, 3a und 3b); für Abs 2 und 4 ist
dieselbe Dokumentfassung maßgeblich. Die Funktionen geben vor diesem Tag `none`; frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Stmk 1986 §58“): 0 Treffer.

## Befunde

* **Rehwild braucht nur die halbe Energie (`reh_energie`):** 1 000 statt 2 000 Joule.
* **Die Nacht beginnt eine Stunde nach Sonnenuntergang (`nacht_grenze`); Schwarzwild ist vom Nachtverbot ausgenommen (`nacht_schwarzwild`).**
* **Der Fangschuss mit Schrot ist kein Verstoß (`fangschuss_schrot`).**

## Nicht modelliert

* Die Verbote der Abs 1, 2 Z 1, 4 bis 8, 11 bis 13, 16, 17, von der Lappjagd (Abs 2 Z 9) alles außer dem Abstand,
  das Kirrverbot der Fütterungsregeln (§ 50 Abs 5, 7 und 8) und die Verbote für jedermann (Abs 2a, 2e, 2h),
  Ausnahmeverordnungen und -bewilligungen (Abs 2b bis 2g, 3, 3a), die Verfolgung bei Gefahr im Verzug.
* Die Befristung der Reviereinrichtung nach Abs 3c auf die Dauer der Jagdperiode und die Entfernung binnen eines Jahres.
* Ob Wild ‚verletzt, krank oder in Not geraten‘ ist (Abs 3d): Eingabe.
* Verjährung und Verwaltungsstrafverfahren (VStG).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000850/p58/abs1: Verbot von Abzugeisen, Schlingen, Netzen und anderen Fangvorrichtungen; Fangjagd ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert 20000850/p58/abs2/z1: Verbotene Waffen und Munition; die Ausnahme für den Fangschuss geht als Lesart in `kugelVerboten` ein.
* @nicht-modelliert 20000850/p58/abs2/z4: Gefährdung durch Fanggeräte; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z6: Künstliche Lichtquellen; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z7: Entfallen.
* @nicht-modelliert 20000850/p58/abs2/z8: Schießen aus Fahrzeugen und Seilbahnen; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z11: Schutz der Elterntiere in Setz- und Brutzeiten; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z12: Nester, Gelege und Brutstätten; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z13: Sicherheit des Weideviehs; Wertung, nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z16: Gift; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2/z17: Unterlassene Nachsuche; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs6/satz1: Wem Trophäen und Wildbret gehören; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs6/satz4: Anmerkung des RIS zu den Fassungen, kein Gesetzeswortlaut.
* @nicht-modelliert 20000850/p58/abs2a: Schutz der Vogelarten der Vogelschutz-Richtlinie; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2b: Ausnahmen durch Verordnung zu Abs 2a; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2c: Ausnahmen von den Verboten des Abs 2a; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2d: Pflichtinhalt der Ausnahmeregelungen nach Abs 2c; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2e: Schutz der Arten der Anhänge IV und V der FFH-Richtlinie; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2f: Ausnahmen zu Abs 2e; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2g: Pflichtinhalt und Auflagen der Ausnahmen nach Abs 2f; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs2h: Vorhaben für Anlagen zur Erzeugung erneuerbarer Energie; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs3: Ausnahmen bei Gefahr im Verzug für das Jagdschutzpersonal; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs3a: Ausnahmen zu Forschungs- und Unterrichtszwecken; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p58/abs5: Strafbarkeit unterlassener Meldung und Nachsuche, Entzug der Jagdkarte bei Wiederholung; die Wildfolge ist in diesem Paket nur beim Verfolgungsverbot (Abs 4) und bei der Anrechnung (Abs 6) formalisiert.
-/

-- Modultabelle: § 58 Steiermärkisches Jagdgesetz 1986: Kugelenergie, Schrot, Nachtzeit, Nachtzielgeräte, Grenzabstände, Wildfolge | `reh_energie`, `nacht_schwarzwild`, `fangschuss_schrot`

namespace AustrianLawLean.StmkJagdG.Verbote

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der gelesenen Fassung. -/
def giltAb : Datum := ⟨2026, 7, 7⟩

/-- Wild, soweit § 58 unterscheidet. **Lesart:** Schalenwild sind die in § 2 Abs 1 lit a genannten Arten (Elch-, Rot-, Dam-, Sika-,
    Reh-, Stein-, Gams-, Muffel- und Schwarzwild). -/
inductive Wild where
  | rehwild
  /-- Schalenwild außer Rehwild und Schwarzwild. -/
  | sonstigesSchalenwild
  | schwarzwild
  | murmeltier
  /-- Auer-, Birk- und Rackelhahnen, Wildgänse, Wildenten und Waldschnepfen. -/
  | ausgenommenesFederwild
  | sonstigesFederwild
  | haarwildSonst
  deriving DecidableEq, Repr

/-- Schalenwild (siehe `Wild`). -/
def schalenwild : Wild → Bool
  | .rehwild | .sonstigesSchalenwild | .schwarzwild => true
  | _ => false

/-- § 58 Abs 2 Z 3: Mindestenergie der Kugelpatrone auf 100 Meter in Joule; `none` für Wild, für das Z 3 nichts verlangt. -/
def mindestEnergie : Wild → Option Nat
  | .rehwild => some 1000
  | .sonstigesSchalenwild | .schwarzwild => some 2000
  | _ => none

/-- § 58 Abs 2 Z 3: Verstößt ein Kugelschuss mit `joule` Auftreffenergie auf 100 Meter gegen das Verbot? `fangschussFaustfeuerwaffe`:
    Fangschuss mit der Faustfeuerwaffe. Z 1 nimmt ihn vom Verbot der Faustfeuerwaffen aus; ob dafür auch die Mindestenergie der Z 3
    gilt, sagt der Text nicht: unter der Grenze `offen`. `none` vor dem 7. Juli 2026.
    @key 20000850/p58/abs2/z3 -/
def kugelVerboten (d : Datum) (wild : Wild) (joule : Nat) (fangschussFaustfeuerwaffe : Bool) : Option Wertung :=
  if Datum.lt d giltAb then none
  else some (match mindestEnergie wild with
    | none => nein
    | some m => if joule < m then (if fangschussFaustfeuerwaffe then offen else ja) else nein)

/-- § 58 Abs 2 Z 2: Schrot, Posten oder gehacktes Blei auf Schalenwild und Murmeltiere; der Fangschuss mit Schrot ist erlaubt.
    `fangschussMitSchrot` sagt, ob es ein Fangschuss mit Schrot ist (nicht mit Posten oder Blei). `none` vor dem 7. Juli 2026.
    @key 20000850/p58/abs2/z2 -/
def schrotVerboten (d : Datum) (wild : Wild) (fangschussMitSchrot : Bool) : Option Bool :=
  if Datum.lt d giltAb then none
  else some ((schalenwild wild || decide (wild = .murmeltier)) && !fangschussMitSchrot)

/-- Die Lage des Zeitpunkts zur Nachtzeit; Zeiten in Minuten ab Mitternacht desselben Tages. -/
inductive Tageszeit where
  | tag
  | nacht
  /-- Genau am Beginn oder Ende der Nachtzeit; der Text sagt nicht, ob die Minute dazugehört. -/
  | grenze
  deriving DecidableEq, Repr

/-- § 58 Abs 2 Z 10: Nachtzeit ist von einer Stunde nach Sonnenuntergang `su` bis eine Stunde vor Sonnenaufgang `sa`. `none`, wenn
    der Aufgang nicht vor dem Untergang desselben Kalendertags liegt oder eine Zeit nicht in den Tag passt. -/
def tageszeit (sa su uhrzeit : Nat) : Option Tageszeit :=
  if ¬ (sa < su ∧ su < 1440 ∧ uhrzeit < 1440) then none
  else some <|
    if su + 60 < uhrzeit ∨ uhrzeit + 60 < sa then .nacht
    else if uhrzeit = su + 60 ∨ uhrzeit + 60 = sa then .grenze
    else .tag

/-- § 58 Abs 2 Z 10: Ist die Art vom Nachtverbot erfasst? Schalenwild und Federwild außer den genannten. -/
def nachtverbotErfasst : Wild → Bool
  | .rehwild | .sonstigesSchalenwild | .sonstigesFederwild => true
  | _ => false

/-- § 58 Abs 2 Z 10 und Abs 3d: Ist die Jagd verboten? **Annahme:** keine Ausnahmegenehmigung nach § 58 Abs 3 oder 3a. `notWild`
    sagt, ob das Wild verletzt, krank oder in Not ist (Abs 3d);
    an der Grenzminute bleibt es `offen`. `none` vor dem 7. Juli 2026.
    @key 20000850/p58/abs2/satz1
    @key 20000850/p58/abs2/z10
    @key 20000850/p58/abs3d -/
def nachtjagdVerboten (d : Datum) (wild : Wild) (zeit : Tageszeit) (notWild : Bool) : Option Wertung :=
  if Datum.lt d giltAb then none
  else some <|
    if !nachtverbotErfasst wild || notWild then nein
    else match zeit with
      | .tag => nein
      | .nacht => ja
      | .grenze => offen

/-- § 58 Abs 3b: Die fünf Fälle, in denen das Verbot der Nachtzielgeräte nicht gilt. -/
inductive Nachtfall where
  /-- Z 1: ausschließlich Schwarzwild auf landwirtschaftlichen Flächen zur Verhinderung von Wildschäden. -/
  | schwarzwildLandwirtschaft
  /-- Z 2: tierseuchenrechtliche Anordnung. -/
  | seuchenanordnung
  /-- Z 3: Entnahme von Wölfen und Fischottern, deren Voraussetzungen vorliegen. -/
  | wolfFischotter
  /-- Z 4: Entnahme von Bibern, deren Voraussetzungen nach dem Naturschutzgesetz vorliegen. -/
  | biber
  /-- Z 5: Marder, Iltis, Waschbär, Bisam, Nutria, Fuchs, Goldschakal, Dachs auf landwirtschaftlichen Flächen. -/
  | raubwildLandwirtschaft
  deriving DecidableEq, Repr

/-- § 58 Abs 3b: Dürfen Nachtzielgeräte (Restlichtverstärker, Infrarot- oder elektronische Zielgeräte) verwendet werden? Ohne Fall
    (`none` als `fall`) gilt das Verbot des Abs 2 Z 5. In allen Fällen braucht es den Schulungskurs; in Z 1 und 5 auch die Zustimmung der
    oder des Jagdausübungsberechtigten. Bei verletztem, krankem oder in Not geratenem Wild (`notWild`, Abs 3d) gilt das Verbot
    nicht (**Annahme:** die Methode ist nicht tierquälerisch). **Annahme:** keine Genehmigung nach § 58 Abs 3 oder 3a. `none` vor dem 7. Juli 2026.
    Von Abs 2 Z 5 sind nur die Nachtzielgeräte abgebildet.
    @key 20000850/p58/abs2/z5
    @key 20000850/p58/abs3b -/
def nachtzielgeraetErlaubt (d : Datum) (fall : Option Nachtfall) (kurs zustimmung notWild : Bool) : Option Bool :=
  if Datum.lt d giltAb then none
  else if notWild then some true
  else some <|
    match fall with
    | none => false
    | some .schwarzwildLandwirtschaft | some .raubwildLandwirtschaft => kurs && zustimmung
    | some _ => kurs

/-- § 58 Abs 2 Z 9: Lappjagd in weniger als 300 Metern Abstand zur Jagdgebietsgrenze. **Lesart:** „innerhalb einer Zone von 300 Meter“
    schließt die Grenze der Zone ein. Abklingeln der Felder und Treibjagd bei Mondschein sind nicht abgebildet.
    @key 20000850/p58/abs2/z9 -/
def lappjagdVerboten (d : Datum) (abstandMeter : Nat) : Option Bool :=
  if Datum.lt d giltAb then none else some (decide (abstandMeter ≤ 300))

/-- § 58 Abs 2 Z 15 und Abs 3c: Ist eine Reviereinrichtung in `abstandMeter` zur Grenze verboten? Innerhalb von 100 Metern nur mit
    schriftlicher Zustimmung der Nachbarin oder des Nachbarn oder mit Genehmigung der Behörde. **Lesart:** die 100 Meter gehören zur Zone.
    `none` vor dem 7. Juli 2026.
    @key 20000850/p58/abs2/z15
    @key 20000850/p58/abs3c -/
def einrichtungVerboten (d : Datum) (abstandMeter : Nat) (nachbarSchriftlich behoerdeGenehmigt : Bool) : Option Bool :=
  if Datum.lt d giltAb then none
  else some (decide (abstandMeter ≤ 100) && !nachbarSchriftlich && !behoerdeGenehmigt)

/-- § 58 Abs 2 Z 14: Auswildern gemäß § 59 Abs 1a (Fasan und Rebhuhn) nach dem 31. Juli eines Jahres. `none` für anderes Wild
    (Z 14 sagt darüber nichts) und vor dem 7. Juli 2026.
    @key 20000850/p58/abs2/z14 -/
def auswildernVerboten (d : Datum) (fasanOderRebhuhn : Bool) : Option Bool :=
  if Datum.lt d giltAb || !fasanOderRebhuhn then none else some (decide (8 ≤ d.monat))

/-- § 58 Abs 4: Greift das Verbot, angeschossenes Wild in ein fremdes Jagdgebiet zu verfolgen, nicht? `some true` heißt nur, dass
    dieses Verbot mit dem schriftlichen Wildfolgeübereinkommen nicht greift, nicht, dass sonst alles erlaubt ist.
    @key 20000850/p58/abs4 -/
def darfVerfolgen (d : Datum) (wildfolgeSchriftlich : Bool) : Option Bool :=
  if Datum.lt d giltAb then none else some wildfolgeSchriftlich

/-- § 58 Abs 6: Auf wessen Abschussplan wird übergewechseltes Wild angerechnet? Auf den der oder des am Fundort
    Jagdausübungsberechtigten; bleibt bei Schalenwild das Wildbret auf Grund einer Wildfolgevereinbarung beim anschießenden Gebiet, auf
    dessen Plan. -/
inductive Anrechnung where
  /-- Für das Wild besteht kein Abschussplan. -/
  | keine
  | fundort
  | anschuss
  deriving DecidableEq, Repr

/-- § 58 Abs 6 Satz 2 und 3.
    @key 20000850/p58/abs6/satz2-3 -/
def anrechnung (wild : Wild) (abschussplanBesteht wildbretBeimAnschuss : Bool) : Anrechnung :=
  if !abschussplanBesteht then .keine
  else if schalenwild wild && wildbretBeimAnschuss then .anschuss else .fundort

/-! ## Sätze -/

/-- Rehwild: 1 000 Joule reichen, 999 nicht; anderes Schalenwild braucht 2 000. -/
theorem reh_energie :
    kugelVerboten ⟨2026, 9, 1⟩ .rehwild 1000 false = some nein ∧ kugelVerboten ⟨2026, 9, 1⟩ .rehwild 999 false = some ja ∧
    kugelVerboten ⟨2026, 9, 1⟩ .sonstigesSchalenwild 1999 false = some ja ∧
    kugelVerboten ⟨2026, 9, 1⟩ .sonstigesSchalenwild 2000 false = some nein ∧
    kugelVerboten ⟨2026, 9, 1⟩ .rehwild 999 true = some offen ∧
    kugelVerboten ⟨2026, 7, 6⟩ .rehwild 999 false = none := by decide +kernel

/-- Mehr Energie macht aus einem erlaubten Schuss nie einen verbotenen. -/
theorem kugel_monoton (d : Datum) (w : Wild) (a b : Nat) (p : Bool) (h : a ≤ b) (ha : kugelVerboten d w a p = some nein) :
    kugelVerboten d w b p = some nein := by
  unfold kugelVerboten at *
  split at ha
  · cases ha
  · rename_i hd
    rw [ite_eq_right hd]
    cases hm : mindestEnergie w with
    | none => rfl
    | some m =>
      simp only [hm, Option.some.injEq] at ha ⊢
      split at ha
      · split at ha <;> cases ha
      · rw [ite_eq_right (by omega)]

example : kugelVerboten ⟨2026, 9, 1⟩ .schwarzwild 2500 false = some nein :=
  kugel_monoton _ .schwarzwild 2000 2500 false (by decide) (by decide +kernel)

/-- Der Fangschuss mit Schrot ist erlaubt, der gewöhnliche Schrotschuss auf Schalenwild und Murmeltiere nicht. -/
theorem fangschuss_schrot (w : Wild) : schrotVerboten ⟨2026, 9, 1⟩ w true = some false ∧
    schrotVerboten ⟨2026, 9, 1⟩ .murmeltier false = some true ∧
    schrotVerboten ⟨2026, 9, 1⟩ .rehwild false = some true ∧
    schrotVerboten ⟨2026, 9, 1⟩ .haarwildSonst false = some false := by
  cases w <;> decide +kernel

/-- Untergang 17:00 (Minute 1020), Aufgang 07:00 (420): 18:01 ist Nacht, 18:00 die offene Grenzminute, 17:59 Tag. -/
theorem nacht_grenze :
    tageszeit 420 1020 1081 = some .nacht ∧ tageszeit 420 1020 1080 = some .grenze ∧ tageszeit 420 1020 1079 = some .tag ∧
    tageszeit 420 1020 359 = some .nacht ∧ tageszeit 420 1020 360 = some .grenze ∧ tageszeit 420 1020 361 = some .tag := by decide

/-- Ein Untergang vor dem Aufgang oder eine Uhrzeit ab 24:00 ist keine mögliche Eingabe. -/
theorem tageszeit_stmk_unmoeglich :
    tageszeit 1020 420 600 = none ∧ tageszeit 420 420 600 = none ∧ tageszeit 420 1440 600 = none ∧
    tageszeit 420 1020 1440 = none := by decide

/-- Schwarzwild darf nachts bejagt werden, gesundes Rehwild nicht, verletztes schon (Abs 3d). -/
theorem nacht_schwarzwild :
    nachtjagdVerboten ⟨2026, 11, 1⟩ .schwarzwild .nacht false = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .rehwild .nacht false = some ja ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .rehwild .grenze false = some offen ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .rehwild .nacht true = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .ausgenommenesFederwild .nacht false = some nein := by decide +kernel

/-- Bei gesundem Wild gibt es ohne Kurs in keinem Fall ein Nachtzielgerät. -/
theorem ohne_kurs_kein_nachtziel (f : Option Nachtfall) (z : Bool) :
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ f false z false = some false := by
  cases f with
  | none => cases z <;> decide +kernel
  | some g => cases g <;> cases z <;> decide +kernel

/-- Bei Schwarzwild auf Feldern braucht es auch die Zustimmung, beim Wolf nicht. -/
theorem zustimmung_nur_z1_z5 :
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .schwarzwildLandwirtschaft) true false false = some false ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .raubwildLandwirtschaft) true false false = some false ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .wolfFischotter) true false false = some true ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .schwarzwildLandwirtschaft) true true false = some true ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ none true true false = some false ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ none false false true = some true := by decide +kernel

/-- 100 Meter gehören zur Zone, 101 Meter nicht; die schriftliche Zustimmung oder die Genehmigung hebt das Verbot auf. -/
theorem zone_grenze_stmk :
    einrichtungVerboten ⟨2026, 9, 1⟩ 100 false false = some true ∧
    einrichtungVerboten ⟨2026, 9, 1⟩ 101 false false = some false ∧
    einrichtungVerboten ⟨2026, 9, 1⟩ 50 true false = some false ∧
    einrichtungVerboten ⟨2026, 9, 1⟩ 50 false true = some false ∧
    lappjagdVerboten ⟨2026, 9, 1⟩ 300 = some true ∧ lappjagdVerboten ⟨2026, 9, 1⟩ 301 = some false := by decide +kernel

example : auswildernVerboten ⟨2027, 7, 31⟩ true = some false := by decide +kernel
example : auswildernVerboten ⟨2027, 8, 1⟩ true = some true := by decide +kernel
example : auswildernVerboten ⟨2027, 8, 1⟩ false = none := by decide +kernel
example : darfVerfolgen ⟨2026, 9, 1⟩ false = some false := by decide +kernel
example : darfVerfolgen ⟨2026, 9, 1⟩ true = some true := by decide +kernel
example : anrechnung .rehwild true true = .anschuss := by decide
example : anrechnung .murmeltier true true = .fundort := by decide
example : anrechnung .schwarzwild false true = .keine := by decide

/-- Die letzte Minute des Tages ist eine gültige Eingabe. -/
example : tageszeit 420 1439 1439 = some .tag := by decide +kernel

end AustrianLawLean.StmkJagdG.Verbote
