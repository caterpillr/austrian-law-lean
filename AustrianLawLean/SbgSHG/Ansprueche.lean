import AustrianLawLean.SbgSHG.Ersatz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburg: Übergang von Ansprüchen, frühere Fassungen der Ersatzregeln und Auskunftspflicht (§§ 43 bis 45, 48 Salzburger Sozialhilfegesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (Gesetzesnummer `10000242`). Dokumentnummern:
§ 43 (`LSB40028127`, seit 1. Juni 2024; davor `LSB40024118` ab 18. Juli 2020 und `LSB40012694` ab 1. Juni 2011), § 44
(`LSB40009622`, seit 1. Juli 2008), § 45 (`LSB40024120`, seit 18. Juli 2020; davor `LSB40012695` ab 1. Juni 2011), § 48
(`LSB40031124`, seit 17. Juli 2026; die Strafe auch in `LSB40023306` ab 2020 und `LSB40021788` ab 23. November 2018). Außerdem
§§ 330a, 707a ASVG (`NOR40196124`, `NOR40196132`).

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
  Er sagt auch: »Dieser Fristenlauf wird ua durch die Gewährung des Parteiengehörs gemäß § 45 Abs. 3 AVG unterbrochen«.
* VwGH 22. 2. 2017, Ra 2017/10/0010 (ECLI:AT:VWGH:2017:RA2017100010.L02): »Die Bestimmung des § 44 Slbg SHG 1975 steht der
  Berücksichtigung von Unterhaltsleistungen im Verfahren über einen Antrag auf Gewährung von Sozialhilfe nicht entgegen, weil diese
  Bestimmung lediglich eine Kostenersatzregelung für geleistete Sozialhilfe trifft«. Der Entfall des § 44 Abs 2 heißt also nicht, dass
  Unterhalt bei der Bemessung der Hilfe außer Betracht bleibt. Das Modul rechnet nur den Ersatz, nicht die Bemessung.

**Pflegeregress** (Bund, §§ 330a, 707a Abs 2 ASVG): Seit 1. Jänner 2018 ist der Zugriff auf das Vermögen von in stationären
Pflegeeinrichtungen Aufgenommenen, deren Angehörigen, Erben und Geschenknehmern zur Abdeckung der Pflegekosten unzulässig, und
Ersatzansprüche dürfen nicht mehr geltend gemacht werden.

* VwGH 30. 4. 2019, Ro 2018/10/0035 (ECLI:AT:VWGH:2019:RO2018100035.J00), zu § 17 Abs 2 Slbg. Behindertengesetz 1981: »Liegt eine
  Unterbringung in einer stationären Pflegeeinrichtung vor, so greift das Verbot des Pflegeregresses des § 330a ASVG, der auch einen
  Vermögenszugriff auf die Geschenknehmer zur Abdeckung der Pflegekosten für unzulässig erklärt, sodass die stationär gepflegte Person
  nicht dazu verpflichtet werden kann, Schenkungszinsen gemäß § 947 ABGB zu fordern.«
* VwGH 30. 1. 2019, Ra 2018/10/0100 (ECLI:AT:VWGH:2019:RA2018100100.L01): Das Verbot umfasst »auch Kosten, die vor dem 1. Jänner 2018
  angefallen sind«.
* OGH RS0132059: »Das Verbot des Pflegeregresses nach § 330a ASVG erfasst auch vor dem 1. 1. 2018 verwirklichte Sachverhalte.«
* OGH RS0132711, zu § 6 Abs 2 K-MSG: »Ein nachträglich hervorgekommenes Einkommensteuerguthaben ist nicht als Vermögen iSd § 330a
  ASVG, sondern als Einkommen (hier iSd § 6 Abs 2 K-MSG) zu qualifizieren.«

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
* Hilfe vor, Anzeige ab dem 18. Juli 2020 gegen Großeltern, Enkel oder weiter Entfernte: Die frühere Fassung nahm sie aus, § 61 hat
  keine Übergangsregel: `offen`.
* § 330a ASVG sperrt auch den Übergang eines Anspruchs, der ein Zugriff auf Vermögen wäre (etwa Rückforderung einer Schenkung), wenn
  es um Pflegekosten bei stationärer Aufnahme geht; bei Anzeige vor 2018 ist das Ergebnis `offen`. Einkommen bleibt heranziehbar.
* § 45 Abs 1 Satz 2: Fiel das Parteiengehör in die noch laufende Frist, beginnt sie neu (§ 1497 ABGB sinngemäß). Ob die neuen Jahre
  vom Tag oder vom Ende des Kalenderjahres zählen, sagt der Text nicht: bis zum Jahrestag läuft sie, nach dem Ende des Kalenderjahres
  ist sie abgelaufen, dazwischen `offen`. Die übrigen Hemmungs- und Unterbrechungsgründe (§§ 1494 bis 1497 ABGB) rechnet das Modell
  nicht: Wo sie nicht ausgeschlossen sind, ist ein Fristablauf `offen`.

## Nicht modelliert

* § 43 Abs 1 Satz 2 (Bemessung nach Kalendermonaten), § 44a und § 45 Abs 3 früherer Fassungen (Geschenknehmer, Heirat), der Inhalt der
  §§ 1494 bis 1497 ABGB, Ketten mehrerer Unterbrechungen, Ersatz nach § 1042 ABGB, Entscheidung im Verwaltungsweg (§ 46),
  Strafverfahren zu § 48 Abs 3.
-/

-- Modultabelle: §§ 43 bis 45, 48 Sbg. SHG (Übergang, frühere Ersatzregeln, Auskunftspflicht) | `uebergang_kinder`, `frist_frueher_kuerzer`

namespace AustrianLawLean.SbgSHG.Ansprueche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgSHG.Ersatz (Fristlage Verhaeltnis kostenersatzEntfaellt geltendmachungsfrist)

/-! ## § 44: Übergang -/

/-- Was über den Übergang feststeht: ein Betrag (auch 0) oder offen. -/
inductive Uebergang where
  | betrag (cent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und 2: Der übergegangene Betrag: nach schriftlicher Anzeige höchstens Anspruch und Kosten, nur für Ansprüche, die den Lebensbedarf decken können; entfällt der Ersatz nach
    Abs 2, geht nichts über (**Lesart**). `hilfe` ist der Tag der Hilfe, `anzeige` der Tag der Anzeige. `kindGrossjaehrig` ist die
    Eingabe zu Abs 2 lit b. `anspruchCent` ist der Teil des Anspruchs, der auf die Dauer der Hilfeleistung entfällt.
    `pflegekostenStationaer` und `vermoegenszugriff`: Geht es um Pflegekosten bei stationärer Aufnahme und wäre der Anspruch ein
    Zugriff auf Vermögen, geht nichts über (§ 330a ASVG; bei Anzeige vor 2018 `offen`). Für eine Anzeige bis 17. Juli 2020 geht auch
    gegen Großeltern, Enkel und weiter Entfernte (`weiterEntfernt`) nichts über, außer § 44a greift (`vorbehalt44a`; § 45 Abs 2
    früherer Fassung als Schranke auch des Übergangs, **Lesart**; § 45 Abs 3 früherer Fassung nicht geprüft). Hilfe davor und Anzeige
    ab 18. Juli 2020 gegen weiter Entfernte: `offen` (keine Übergangsregel). `none`: Anzeige vor dem 1. Juli 2008 und, gegen weiter
    Entfernte, vor dem 1. Juni 2011 (Fassung nicht gelesen).
    @nicht-modelliert 10000242/p45/abs2: Schutz der wirtschaftlichen Existenz der Unterhaltspflichtigen, Wertung im Einzelfall
    @nicht-modelliert 10000242/p48/abs1: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs2: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs4: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs5: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs6: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs7: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @nicht-modelliert 10000242/p48/abs8: Auskunftspflicht oder Abfragerecht ohne eigene Strafe (bestraft wird nur Abs 3), nicht Gegenstand dieses Moduls
    @key 10000242/p44/abs1
    @key 10000242/p44/abs2
    @key 10008147/p330a
    @key 10008147/p707a/abs2
    @nicht-modelliert 10008147/p707a/abs1: Inkrafttreten der §§ 330b und 669 Abs 3, nicht Gegenstand dieses Moduls -/
def uebergangCent (hilfe anzeige : Datum) (angezeigt dientLebensbedarf : Bool) (v : Verhaeltnis) (kindGrossjaehrig weiterEntfernt : Bool)
    (vorbehalt44a : Wertung) (pflegekostenStationaer vermoegenszugriff : Bool) (anspruchCent kostenCent : Nat) : Option Uebergang :=
  let betrag := if angezeigt && dientLebensbedarf && !kostenersatzEntfaellt v kindGrossjaehrig then min anspruchCent kostenCent else 0
  let fraglich : Uebergang := if betrag = 0 then .betrag 0 else .offen
  if Datum.lt anzeige ⟨2008, 7, 1⟩ then none
  else if pflegekostenStationaer && vermoegenszugriff then
    some (if Datum.lt anzeige ⟨2018, 1, 1⟩ then fraglich else .betrag 0)
  else if weiterEntfernt && Datum.lt anzeige ⟨2020, 7, 18⟩ then
    if Datum.lt anzeige ⟨2011, 6, 1⟩ then none
    else some (match vorbehalt44a with
      | .ja => .betrag betrag
      | .nein => .betrag 0
      | .offen => fraglich)
  else if weiterEntfernt && Datum.lt hilfe ⟨2020, 7, 18⟩ then some fraglich
  else some (.betrag betrag)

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

/-- Die Fristlage ohne Unterbrechung und Hemmung. Beide Tage ab 18. Juli 2020: geltende Fassung; beide davor: frühere. Hilfe davor,
    Geltendmachung danach (keine Übergangsbestimmung): bei § 17 nennen beide Fassungen fünf Jahre; sonst läuft die Frist innerhalb der
    drei Jahre nach beiden (bei § 17 innerhalb der fünf), war sie vor 2020 abgelaufen, bleibt sie es (**Lesart**: kein Wiederaufleben),
    dazwischen offen; Sicherstellung macht erst nach Ablauf dieser Jahre einen Unterschied (dann offen). `none` für Hilfe vor dem 1. Juni 2011. -/
def fristOhneUnterbrechung (heim sichergestellt : Bool) (hilfe geltend : Datum) : Option Fristlage :=
  if Datum.lt hilfe geltungsbeginnAlt then none
  else if Datum.le geltungsbeginnNeu hilfe then some (geltendmachungsfrist heim hilfe.jahr geltend.jahr)
  else if Datum.lt geltend geltungsbeginnNeu then some (fristAlt heim sichergestellt hilfe.jahr geltend.jahr)
  else if geltend.jahr ≤ hilfe.jahr + (if heim then 5 else 3) then some .laeuft
  else if sichergestellt then some .offen
  else if heim then some .abgelaufen
  else if hilfe.jahr + 3 < geltungsbeginnNeu.jahr then some .abgelaufen
  else some .offen

/-- Was das Parteiengehör vom Tag `pg` an einer abgelaufenen Frist ändert: `some` nur, wenn es vor der Geltendmachung lag und die Frist
    damals noch lief. Danach beginnen die Jahre neu. -/
def nachParteiengehoer (heim sichergestellt : Bool) (hilfe geltend pg : Datum) : Option Fristlage :=
  let jahre := if heim then 5 else 3
  if Datum.lt geltend pg then none
  else match fristOhneUnterbrechung heim sichergestellt hilfe pg with
    | some .laeuft =>
      if Datum.le geltend (pg.plusJahre jahre) then some .laeuft
      else if geltend.jahr ≤ pg.jahr + jahre then some .offen else none
    | _ => none

/-- Kann der Ersatz noch geltend gemacht werden? `hilfe` ist der Tag der Hilfe, `geltend` der Tag der Geltendmachung, `sichergestellt`
    die Sicherstellung nach § 8 Abs 4 früherer Fassung, `parteiengehoer` der Tag, an dem das Parteiengehör gewährt wurde (§ 45 Abs 1
    Satz 2; `none`: keines), `sonstigeHemmung`, ob ein anderer Grund nach §§ 1494 bis 1497 ABGB die Frist hemmt oder unterbricht. Die
    Jahre nach `fristOhneUnterbrechung`; ein Parteiengehör in der laufenden Frist lässt sie neu beginnen (**Lesart** zur Zählung), ein
    sonstiger Grund macht einen Ablauf `offen`. `none` für Hilfe vor dem 1. Juni 2011.
    @key 10000242/p45/abs1 -/
def fristEnde (heim sichergestellt : Bool) (hilfe geltend : Datum) (parteiengehoer : Option Datum) (sonstigeHemmung : Wertung) :
    Option Fristlage :=
  match fristOhneUnterbrechung heim sichergestellt hilfe geltend with
  | some .abgelaufen =>
    let neu := match parteiengehoer with
      | some pg => (nachParteiengehoer heim sichergestellt hilfe geltend pg).getD .abgelaufen
      | none => .abgelaufen
    some (if neu = .abgelaufen ∧ sonstigeHemmung ≠ .nein then .offen else neu)
  | r => r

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

example : uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .sonstige false false .nein false false 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .sonstige false false .nein false false 900 500 = some (.betrag 500) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ false true .sonstige false false .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true false .sonstige false false .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .elternGegenueberKind false false .nein false false 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .elternGegenueberKind true false .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2008, 1, 1⟩ ⟨2008, 6, 30⟩ true true .sonstige false false .nein false false 500 900 = none := by decide

example : uebergangCent ⟨2015, 1, 1⟩ ⟨2015, 3, 1⟩ true true .sonstige false true .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2015, 1, 1⟩ ⟨2015, 3, 1⟩ true true .sonstige false true .ja false false 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2015, 1, 1⟩ ⟨2015, 3, 1⟩ true true .sonstige false true .offen false false 500 900 = some .offen ∧
    uebergangCent ⟨2020, 1, 1⟩ ⟨2020, 7, 17⟩ true true .sonstige false true .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2020, 7, 18⟩ ⟨2020, 7, 18⟩ true true .sonstige false true .nein false false 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2020, 7, 17⟩ ⟨2020, 7, 18⟩ true true .sonstige false true .nein false false 500 900 = some .offen ∧
    uebergangCent ⟨2015, 1, 1⟩ ⟨2021, 1, 1⟩ false true .sonstige false true .nein false false 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2011, 1, 1⟩ ⟨2011, 5, 31⟩ true true .sonstige false true .nein false false 500 900 = none := by decide

-- Pflegekosten im Heim: Vermögen nicht, Einkommen schon.
example : uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .sonstige false false .nein true true 500 900 = some (.betrag 0) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .sonstige false false .nein true false 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .sonstige false false .nein false true 500 900 = some (.betrag 500) ∧
    uebergangCent ⟨2016, 1, 1⟩ ⟨2017, 12, 31⟩ true true .sonstige false false .nein true true 500 900 = some .offen ∧
    uebergangCent ⟨2016, 1, 1⟩ ⟨2018, 1, 1⟩ true true .sonstige false false .nein true true 500 900 = some (.betrag 0) := by decide

example : fristEnde false false ⟨2015, 3, 1⟩ ⟨2018, 12, 31⟩ none .nein = some .laeuft ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ none .nein = some .abgelaufen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ none .nein = some .laeuft ∧
    fristEnde false true ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ none .nein = some .laeuft ∧
    fristEnde false false ⟨2016, 3, 1⟩ ⟨2020, 7, 18⟩ none .nein = some .abgelaufen ∧
    fristEnde false false ⟨2017, 3, 1⟩ ⟨2020, 7, 18⟩ none .nein = some .laeuft ∧
    fristEnde false false ⟨2017, 3, 1⟩ ⟨2021, 1, 1⟩ none .nein = some .offen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ none .nein = some .abgelaufen ∧
    fristEnde true false ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ none .nein = some .laeuft ∧
    fristEnde false true ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ none .nein = some .offen ∧
    fristEnde true true ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ none .nein = some .laeuft ∧
    fristEnde false true ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ none .nein = some .laeuft ∧
    fristEnde true true ⟨2015, 3, 1⟩ ⟨2026, 6, 1⟩ none .nein = some .offen ∧
    fristEnde true false ⟨2021, 3, 1⟩ ⟨2026, 12, 31⟩ none .nein = some .laeuft ∧
    fristEnde false false ⟨2021, 3, 1⟩ ⟨2027, 1, 1⟩ none .nein = some .offen ∧
    fristEnde false false ⟨2011, 5, 31⟩ ⟨2012, 1, 1⟩ none .nein = none := by decide

-- Parteiengehör am 1. Dezember 2018 (Frist läuft bis Ende 2018): Die drei Jahre beginnen neu.
example : fristEnde false false ⟨2015, 3, 1⟩ ⟨2020, 1, 1⟩ (some ⟨2018, 12, 1⟩) .nein = some .laeuft ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2021, 12, 1⟩ (some ⟨2018, 12, 1⟩) .nein = some .laeuft ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2021, 12, 2⟩ (some ⟨2018, 12, 1⟩) .nein = some .offen ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2022, 1, 1⟩ (some ⟨2018, 12, 1⟩) .nein = some .abgelaufen ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2020, 1, 1⟩ (some ⟨2019, 1, 1⟩) .nein = some .abgelaufen ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ (some ⟨2019, 1, 2⟩) .nein = some .abgelaufen ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ none .ja = some .offen ∧
    fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 1, 1⟩ none .offen = some .offen ∧
    fristEnde true false ⟨2021, 3, 1⟩ ⟨2029, 1, 1⟩ (some ⟨2026, 6, 1⟩) .nein = some .laeuft := by decide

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

-- Grenztage der Fassungen und der Jahre.
example : uebergangCent ⟨2011, 1, 1⟩ ⟨2011, 6, 1⟩ true true .sonstige false true .nein false false 500 900 = some (.betrag 0) ∧
    fristEnde false false ⟨2011, 6, 1⟩ ⟨2012, 1, 1⟩ none .nein = some .laeuft ∧
    fristEnde false false ⟨2020, 7, 18⟩ ⟨2021, 1, 1⟩ none .nein = some .offen ∧
    fristEnde false true ⟨2015, 3, 1⟩ ⟨2020, 7, 18⟩ none .nein = some .offen ∧
    fristEnde true false ⟨2019, 3, 1⟩ ⟨2024, 12, 31⟩ none .nein = some .laeuft ∧
    fristEnde true false ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩ none .nein = some .abgelaufen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2024, 12, 1⟩ (some ⟨2019, 12, 1⟩) .nein = some .laeuft ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2024, 12, 2⟩ (some ⟨2019, 12, 1⟩) .nein = some .offen ∧
    fristEnde true false ⟨2015, 3, 1⟩ ⟨2025, 1, 1⟩ (some ⟨2019, 12, 1⟩) .nein = some .abgelaufen := by decide

/-! ## Sätze -/

/-- **Kinder gegenüber Eltern:** Seit 2008 geht nichts über, während die Gegenlesart den Anspruch übergehen ließe. -/
theorem uebergang_kinder (hilfe anzeige : Datum) (h : Datum.lt anzeige ⟨2008, 7, 1⟩ = false) (angezeigt dient kindGrossjaehrig : Bool)
    (vorbehalt : Wertung) (p z : Bool) (a k : Nat) :
    uebergangCent hilfe anzeige angezeigt dient .kindGegenueberEltern kindGrossjaehrig false vorbehalt p z a k = some (.betrag 0) ∧
      uebergangOhneAbs2 true 500 900 = 500 := by
  refine ⟨?_, by decide⟩
  unfold uebergangCent
  cases p <;> cases z <;> simp [h, kostenersatzEntfaellt]

example : uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .kindGegenueberEltern true false .nein false false 500 900 = some (.betrag 0) :=
  (uebergang_kinder _ ⟨2026, 1, 1⟩ (by decide) true true true .nein false false 500 900).1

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
