import AustrianLawLean.SbgSHG.Ersatz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Übergang von Ansprüchen, frühere Fassungen der Ersatzregeln und Auskunftspflicht (§§ 43 bis 45, 48 Salzburger Sozialhilfegesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (Gesetzesnummer `10000242`). Dokumentnummern:
§ 43 (`LSB40028127`, seit 1. Juni 2024; davor `LSB40024118` ab 18. Juli 2020 und `LSB40012694` ab 1. Juni 2011), § 44
(`LSB40009622`, seit 1. Juli 2008), § 45 (`LSB40024120`, seit 18. Juli 2020; davor `LSB40012695` ab 1. Juni 2011), § 48
(`LSB40031124`, seit 17. Juli 2026; die Strafe auch in `LSB40023306` ab 2020 und `LSB40021788` ab 23. November 2018).

Zitate (wörtlich, Auszüge):
* **§ 44 Abs 1** (`LSB40009622`): „gehen für die Dauer der Hilfeleistung bis zur Höhe der Kosten auf den Sozialhilfeträger über, sobald
  dieser dem Dritten hievon schriftlich Anzeige erstattet.“
* **§ 44 Abs 2** (`LSB40009622`): „Der Kostenersatz im Rahmen der Sozialhilfe entfällt: a) für Kinder gegenüber Eltern, b) für Eltern
  gegenüber großjährigen Kindern.“
* **§ 45 Abs 1, frühere Fassung** (`LSB40012695`): „längstens innerhalb von drei, bei der Hilfegewährung nach § 17 längstens innerhalb
  von fünf Jahren nach Ablauf des Kalenderjahres, in dem die Hilfe gewährt worden ist, geltend zu machen“
* **§ 45 Abs 1 letzter Satz, frühere Fassung** (`LSB40012695`): „Ersatzansprüche, die gemäß § 8 Abs. 4 sichergestellt sind,
  unterliegen nicht der Verjährung.“
* **§ 45 Abs 2, frühere Fassung** (`LSB40012695`): „Großeltern, Enkel und weiter entfernte Verwandte dürfen vorbehaltlich § 44a nicht
  zum Ersatz herangezogen werden.“
* **§ 43 Abs 2, frühere Fassung** (`LSB40012694`): „Keinesfalls können zum Gegenstand einer Ersatzforderung gemacht werden: 1. alle
  Leistungen, die für Personen vor Erreichung der Großjährigkeit gewährt wurden; 2. die Hilfe für werdende Mütter oder
  Wöchnerinnen; 3. Leistungen der Krankenhilfe gemäß § 14; 4. die Hilfe zur Erziehung und Erwerbsbefähigung.“
* **§ 48 Abs 3** (`LSB40031124`): „Wer dieser Verpflichtung nicht nachkommt, begeht eine Verwaltungsübertretung und ist hiefür von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 € zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen wählen nach dem Datum: frühere Fassungen von 1. Juni 2011 bis 17. Juli 2020, die geltende seit 18. Juli 2020 (§ 61
Abs 13 Z 1, `LSB40031126`, der auch § 44a außer Kraft setzt). § 61 enthält dazu keine Übergangsbestimmung für Ersatzansprüche. Liegt die Hilfe vor dem 18. Juli 2020 und die
Geltendmachung danach, gilt die Lesart unter ‚Lesarten‘ (`fristEnde`). Vor dem 1. Juni 2011 antwortet das Modell mit `none`.

## Rechtsprechung

Abgefragt (25. 12. 2026, RIS): `judikatur "SHG Slbg 1975 §44" --gericht Vwgh` (4 Treffer), `judikatur "SHG Slbg 1975 §44"
--gericht Justiz` (0 Treffer), `judikatur "SHG Slbg 1975 §45" --gericht Vwgh` (1 Treffer).

* VwGH 22. 4. 2015, 2012/10/0239 (ECLI:AT:VWGH:2015:2012100239.X01), zur früheren Fassung: »Die Geltendmachung von Ersatzansprüchen nach
  § 43 Slbg. SHG 1975 unterliegt einer zeitlichen Beschränkung.« Er nennt drei Jahre, bei § 17 fünf.
* VwGH 22. 2. 2017, Ra 2017/10/0010 (ECLI:AT:VWGH:2017:RA2017100010.L02): »Die Bestimmung des § 44 Slbg SHG 1975 steht der
  Berücksichtigung von Unterhaltsleistungen im Verfahren über einen Antrag auf Gewährung von Sozialhilfe nicht entgegen, weil diese
  Bestimmung lediglich eine Kostenersatzregelung für geleistete Sozialhilfe trifft«. Der Entfall des § 44 Abs 2 heißt also nicht, dass
  Unterhalt bei der Bemessung der Hilfe außer Betracht bleibt. Das Modul rechnet nur den Ersatz, nicht die Bemessung.

## Befunde

* **Der Ersatz unterhaltspflichtiger Kinder entfällt auch beim Übergang (`uebergang_kinder`):** § 44 Abs 1 lässt Unterhaltsansprüche
  übergehen, Abs 2 lässt den Kostenersatz für Kinder gegenüber Eltern entfallen. Das Modell liest Abs 2 als Schranke auch des
  Übergangs (**Lesart**); die Gegenlesart zeigt `uebergangOhneAbs2`.
* **Frühere Fassung: drei Jahre außerhalb von § 17, fünf bei § 17 (`frist_frueher_kuerzer`):** So galt es bis 17. Juli 2020; für Hilfe
  außerhalb von § 17 nennt die geltende Fassung keine Frist ausdrücklich (siehe
  `SbgSHG.Ersatz.geltendmachungsfrist`).

## Lesarten

* Hilfe vor, Geltendmachung ab dem 18. Juli 2020: Bei § 17 nennen beide Fassungen fünf Jahre. Sonst läuft die Frist innerhalb von drei
  Jahren nach beiden; eine vor 2020 abgelaufene Frist lebt nicht wieder auf (die Neufassung ordnet das nicht an). War sie bei der
  Änderung noch offen, ist das Ergebnis `offen`, ebenso nach Ablauf dieser Jahre bei Sicherstellung nach früherem § 8 Abs 4.
* § 45 Abs 2 früherer Fassung schränkt auch den Übergang nach § 44 Abs 1 ein (`uebergangCent`).

## Nicht modelliert

* § 43 Abs 1 Satz 2 (Bemessung nach Kalendermonaten), § 44a und § 45 Abs 3 früherer Fassungen (Geschenknehmer, Heirat), Hemmung und
  Unterbrechung (§§ 1494 bis 1497 ABGB), Ersatz nach § 1042 ABGB, Entscheidung im Verwaltungsweg (§ 46), Strafverfahren zu § 48 Abs 3.
-/

-- Modultabelle: §§ 43 bis 45, 48 Sbg. SHG (Übergang, frühere Ersatzregeln, Auskunftspflicht) | `uebergang_kinder`, `frist_frueher_kuerzer`

namespace AustrianLawLean.SbgSHG.Ansprueche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgSHG.Ersatz (Fristlage Verhaeltnis kostenersatzEntfaellt geltendmachungsfrist)

/-! ## § 44: Übergang -/

/-- § 44 Abs 1 und 2: Der übergegangene Betrag: nach schriftlicher Anzeige höchstens Anspruch und Kosten, nur für Ansprüche, die den Lebensbedarf decken können; entfällt der Ersatz nach
    Abs 2, geht nichts über (**Lesart**). `kindGrossjaehrig` ist die Eingabe zu Abs 2 lit b. `anspruchCent` ist der Teil des Anspruchs,
    der auf die Dauer der Hilfeleistung entfällt. Für eine Anzeige bis 17. Juli 2020 geht auch gegen Großeltern, Enkel und weiter
    Entfernte (`weiterEntfernt`) nichts über, außer § 44a greift (`vorbehalt44a`; § 45 Abs 2 früherer Fassung als Schranke auch des
    Übergangs, **Lesart**; bei offenem § 44a `none`, § 45 Abs 3 früherer Fassung nicht geprüft). `none` auch für Anzeigen vor dem
    1. Juli 2008 und, gegen weiter Entfernte, vor dem 1. Juni 2011.
    @nicht-modelliert 10000242/p45/abs2: Schutz der wirtschaftlichen Existenz der Unterhaltspflichtigen, Wertung im Einzelfall
    @nicht-modelliert 10000242/p48/abs1: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs2: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs4: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs5: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs6: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs7: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs8: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @key 10000242/p44/abs1
    @key 10000242/p44/abs2 -/
def uebergangCent (anzeige : Datum) (angezeigt dientLebensbedarf : Bool) (v : Verhaeltnis) (kindGrossjaehrig weiterEntfernt : Bool)
    (vorbehalt44a : Wertung) (anspruchCent kostenCent : Nat) : Option Nat :=
  let betrag := if angezeigt && dientLebensbedarf && !kostenersatzEntfaellt v kindGrossjaehrig then min anspruchCent kostenCent else 0
  if Datum.lt anzeige ⟨2008, 7, 1⟩ then none
  else if weiterEntfernt && Datum.lt anzeige ⟨2020, 7, 18⟩ then
    if Datum.lt anzeige ⟨2011, 6, 1⟩ then none
    else match vorbehalt44a with
      | .ja => some betrag
      | .nein => some 0
      | .offen => if betrag = 0 then some 0 else none
  else some betrag

/-- Gegenlesart: Abs 2 schränkt nur den Kostenersatz ein, nicht den Übergang des Anspruchs. -/
def uebergangOhneAbs2 (angezeigt : Bool) (anspruchCent kostenCent : Nat) : Nat :=
  if angezeigt then min anspruchCent kostenCent else 0

/-! ## Fassungen der Frist und der Ausschlüsse -/

/-- Seit wann die geltende Fassung der §§ 43 und 45 gilt. -/
def geltungsbeginnNeu : Datum := ⟨2020, 7, 18⟩

/-- Ab wann die frühere Fassung modelliert ist. -/
def geltungsbeginnAlt : Datum := ⟨2011, 6, 1⟩

/-- § 45 Abs 1 frühere Fassung: drei Jahre, bei § 17 fünf, nach dem Kalenderjahr der Hilfe; nach § 8 Abs 4 sichergestellte Ansprüche
    verjährten nicht. -/
def fristAlt (heim sichergestellt : Bool) (jahrHilfe jahrGeltend : Nat) : Fristlage :=
  if sichergestellt || jahrGeltend ≤ jahrHilfe + (if heim then 5 else 3) then .laeuft else .abgelaufen

/-- Kann der Ersatz noch geltend gemacht werden? `hilfe` ist der Tag der Hilfe, `geltend` der Tag der Geltendmachung, `sichergestellt`
    die Sicherstellung nach § 8 Abs 4 früherer Fassung. Beide ab 18. Juli 2020: geltende Fassung; beide davor: frühere. Hilfe davor,
    Geltendmachung danach (keine Übergangsbestimmung): bei § 17 nennen beide Fassungen fünf Jahre; sonst läuft die Frist innerhalb der
    drei Jahre nach beiden (bei § 17 innerhalb der fünf), war sie vor 2020 abgelaufen, bleibt sie es (**Lesart**: kein Wiederaufleben),
    dazwischen offen; Sicherstellung macht erst nach Ablauf dieser Jahre einen Unterschied (dann offen). `none` für Hilfe vor dem 1. Juni 2011.
    @key 10000242/p45/abs1 -/
def fristEnde (heim sichergestellt : Bool) (hilfe geltend : Datum) : Option Fristlage :=
  if Datum.lt hilfe geltungsbeginnAlt then none
  else if Datum.le geltungsbeginnNeu hilfe then some (geltendmachungsfrist heim hilfe.jahr geltend.jahr)
  else if Datum.lt geltend geltungsbeginnNeu then some (fristAlt heim sichergestellt hilfe.jahr geltend.jahr)
  else if geltend.jahr ≤ hilfe.jahr + (if heim then 5 else 3) then some .laeuft
  else if sichergestellt then some .offen
  else if heim then some .abgelaufen
  else if hilfe.jahr + 3 < geltungsbeginnNeu.jahr then some .abgelaufen
  else some .offen

/-- § 45 Abs 2 frühere Fassung: Großeltern, Enkel und weiter entfernte Verwandte waren vom Ersatz ausgenommen, vorbehaltlich § 44a
    (`vorbehalt44a`: greift § 44a?). `none` seit dem 18. Juli 2020: Die geltende Fassung nennt diese Ausnahme nicht.
 -/
def weiterEntfernteAusgenommenAlt (geltend : Datum) (weiterEntfernt : Bool) (vorbehalt44a : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginnAlt geltend && Datum.lt geltend geltungsbeginnNeu then
    some (Wertung.und (Wertung.ofBool weiterEntfernt) (Wertung.nicht vorbehalt44a))
  else none

/-- Die Leistungen, die nach § 43 Abs 2 der früheren Fassung nie Gegenstand einer Ersatzforderung waren. -/
inductive Leistungsart where
  /-- Z 1: für Personen vor Erreichung der Großjährigkeit gewährt. -/
  | minderjaehrig
  /-- Z 2: Hilfe für werdende Mütter oder Wöchnerinnen. -/
  | mutterschaft
  /-- Z 3: Krankenhilfe nach § 14. -/
  | krankenhilfe
  /-- Z 4: Hilfe zur Erziehung und Erwerbsbefähigung. -/
  | erziehung
  | sonstige
  deriving DecidableEq, Repr

/-- § 43 Abs 2 frühere Fassung: War die Leistung von der Ersatzforderung ausgeschlossen? Nach dem Tag der Geltendmachung; `none`
    außerhalb der früheren Fassung. -/
def ausgeschlossenAlt (geltend : Datum) (a : Leistungsart) : Option Bool :=
  if Datum.le geltungsbeginnAlt geltend && Datum.lt geltend geltungsbeginnNeu then some (a != .sonstige) else none

/-! ## § 48 Abs 3: Auskunftspflicht des Dienstgebers -/

/-- § 48 Abs 3: Höchststrafe für den Dienstgeber, der die Auskunft nicht erteilt, in Cent; derselbe Betrag in den Fassungen seit 23. November 2018, davor `none`.
    @key 10000242/p48/abs3 -/
def auskunftHoechststrafeCent (tat : Datum) : Option Nat :=
  if Datum.lt tat ⟨2018, 11, 23⟩ then none else some 22000

/-! ## Beispiele -/

example : uebergangCent ⟨2026, 1, 1⟩ true true .sonstige false false .nein 500 900 = some 500 ∧
    uebergangCent ⟨2026, 1, 1⟩ true true .sonstige false false .nein 900 500 = some 500 ∧
    uebergangCent ⟨2026, 1, 1⟩ false true .sonstige false false .nein 500 900 = some 0 ∧
    uebergangCent ⟨2026, 1, 1⟩ true false .sonstige false false .nein 500 900 = some 0 ∧
    uebergangCent ⟨2026, 1, 1⟩ true true .elternGegenueberKind false false .nein 500 900 = some 500 ∧
    uebergangCent ⟨2026, 1, 1⟩ true true .elternGegenueberKind true false .nein 500 900 = some 0 ∧
    uebergangCent ⟨2008, 6, 30⟩ true true .sonstige false false .nein 500 900 = none := by decide

example : uebergangCent ⟨2015, 3, 1⟩ true true .sonstige false true .nein 500 900 = some 0 ∧
    uebergangCent ⟨2015, 3, 1⟩ true true .sonstige false true .ja 500 900 = some 500 ∧
    uebergangCent ⟨2015, 3, 1⟩ true true .sonstige false true .offen 500 900 = none ∧
    uebergangCent ⟨2020, 7, 17⟩ true true .sonstige false true .nein 500 900 = some 0 ∧
    uebergangCent ⟨2020, 7, 18⟩ true true .sonstige false true .nein 500 900 = some 500 ∧
    uebergangCent ⟨2011, 5, 31⟩ true true .sonstige false true .nein 500 900 = none := by decide

example : fristEnde false false ⟨2015, 3, 1⟩ ⟨2018, 12, 31⟩ = some .laeuft ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ = some .abgelaufen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ = some .laeuft ∧
    fristEnde false true ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ = some .laeuft ∧
    fristEnde false false ⟨2016, 3, 1⟩ ⟨2020, 7, 18⟩ = some .abgelaufen ∧
    fristEnde false false ⟨2017, 3, 1⟩ ⟨2020, 7, 18⟩ = some .laeuft ∧
    fristEnde false false ⟨2017, 3, 1⟩ ⟨2021, 1, 1⟩ = some .offen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ = some .abgelaufen ∧
    fristEnde true false ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ = some .laeuft ∧
    fristEnde false true ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ = some .offen ∧
    fristEnde true true ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ = some .laeuft ∧
    fristEnde false true ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ = some .laeuft ∧
    fristEnde true true ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ = some .offen ∧
    fristEnde true false ⟨2021, 3, 1⟩ ⟨2026, 12, 31⟩ = some .laeuft ∧
    fristEnde false false ⟨2021, 3, 1⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    fristEnde false false ⟨2011, 5, 31⟩ ⟨2012, 1, 1⟩ = none := by decide

example : weiterEntfernteAusgenommenAlt ⟨2020, 7, 17⟩ true .nein = some .ja ∧
    weiterEntfernteAusgenommenAlt ⟨2020, 7, 17⟩ true .offen = some .offen ∧
    weiterEntfernteAusgenommenAlt ⟨2020, 7, 17⟩ false .nein = some .nein ∧
    weiterEntfernteAusgenommenAlt ⟨2020, 7, 18⟩ true .nein = none ∧
    weiterEntfernteAusgenommenAlt ⟨2011, 5, 31⟩ true .nein = none := by decide

example : ausgeschlossenAlt ⟨2019, 1, 1⟩ .minderjaehrig = some true ∧ ausgeschlossenAlt ⟨2019, 1, 1⟩ .mutterschaft = some true ∧
    ausgeschlossenAlt ⟨2019, 1, 1⟩ .krankenhilfe = some true ∧ ausgeschlossenAlt ⟨2019, 1, 1⟩ .erziehung = some true ∧
    ausgeschlossenAlt ⟨2019, 1, 1⟩ .sonstige = some false ∧ ausgeschlossenAlt ⟨2020, 7, 18⟩ .erziehung = none := by decide

example : auskunftHoechststrafeCent ⟨2026, 8, 1⟩ = some 22000 ∧ auskunftHoechststrafeCent ⟨2018, 11, 23⟩ = some 22000 ∧
    auskunftHoechststrafeCent ⟨2018, 11, 22⟩ = none := by decide

/-! ## Sätze -/

/-- **Kinder gegenüber Eltern:** Seit 2008 geht nichts über, während die Gegenlesart den Anspruch übergehen ließe. -/
theorem uebergang_kinder (anzeige : Datum) (h : Datum.lt anzeige ⟨2008, 7, 1⟩ = false) (angezeigt dient kindGrossjaehrig : Bool)
    (vorbehalt : Wertung) (a k : Nat) :
    uebergangCent anzeige angezeigt dient .kindGegenueberEltern kindGrossjaehrig false vorbehalt a k = some 0 ∧
      uebergangOhneAbs2 true 500 900 = 500 := by
  refine ⟨?_, by decide⟩
  unfold uebergangCent
  simp [h, kostenersatzEntfaellt]

example : uebergangCent ⟨2026, 1, 1⟩ true true .kindGegenueberEltern true false .nein 500 900 = some 0 :=
  (uebergang_kinder ⟨2026, 1, 1⟩ (by decide) true true true .nein 500 900).1

/-- **Frühere Fassung außerhalb von Heimen:** Ohne Sicherstellung war der Ersatz ab dem vierten Jahr nach dem Hilfejahr abgelaufen, bei
    § 17 erst ab dem sechsten. -/
theorem frist_frueher_kuerzer (j g : Nat) (h : j + 3 < g) (h' : g ≤ j + 5) :
    fristAlt false false j g = .abgelaufen ∧ fristAlt true false j g = .laeuft := by
  unfold fristAlt
  constructor
  · have : ¬ g ≤ j + 3 := by omega
    simp [this]
  · simp [h']

example : fristAlt false false 2015 2019 = .abgelaufen ∧ fristAlt true false 2015 2019 = .laeuft :=
  frist_frueher_kuerzer 2015 2019 (by decide) (by decide)

end AustrianLawLean.SbgSHG.Ansprueche
