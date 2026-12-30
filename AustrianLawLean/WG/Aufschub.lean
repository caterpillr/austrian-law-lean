import AustrianLawLean.WG.Stellung
import AustrianLawLean.Grundlagen.Aufschubgrenze

/-!
# Befreiung und Aufschub des Grundwehrdienstes (§ 26 WG 2001)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. WG 2001 § 26 (`NOR40218189`), Gesetzesnummer `20001612`; § 25 (`NOR40032920`), § 26a (`NOR40155284`) ab 30. Dezember 2026 für den Baum gelesen.

Zitate:
* **§ 26 Abs 1 WG 2001:** „Taugliche Wehrpflichtige sind, soweit zwingende militärische Erfordernisse
  nicht entgegenstehen, von der Verpflichtung zur Leistung eines Präsenzdienstes zu befreien 1. von
  Amts wegen, wenn und solange es militärische Rücksichten oder sonstige öffentliche Interessen
  erfordern, und 2. auf ihren Antrag, wenn und solange es besonders rücksichtswürdige wirtschaftliche
  oder familiäre Interessen erfordern. […]“
* **§ 26 Abs 3 WG 2001:** „Tauglichen Wehrpflichtigen ist, sofern militärische Interessen nicht
  entgegenstehen, der Antritt des Grundwehrdienstes aufzuschieben, wenn 1. sie nicht zu einem innerhalb
  eines Jahres nach ihrer jeweiligen Heranziehbarkeit zum Grundwehrdienst gelegenen Termin zu diesem
  Präsenzdienst einberufen wurden und sie durch eine Unterbrechung einer bereits begonnenen Schul- oder
  Hochschulausbildung oder sonstigen Berufsvorbereitung einen bedeutenden Nachteil erleiden würden oder
  2. sie vor der rechtswirksam verfügten Einberufung zum Grundwehrdienst eine weiterführende Ausbildung
  begonnen haben und eine Unterbrechung dieser Ausbildung eine außerordentliche Härte bedeuten würde.
  Ein Aufschub ist auf Antrag der Wehrpflichtigen zu verfügen. Der Aufschub darf bis zum Abschluss der
  jeweiligen Berufsvorbereitung gewährt werden, längstens jedoch bis zum Ablauf des 15. September jenes
  Kalenderjahres, in dem diese Wehrpflichtigen das 28. Lebensjahr vollenden.“
* **§ 26 Abs 4 WG 2001:** „Mit Erlassung eines Bescheides, durch den einem Wehrpflichtigen eine
  Befreiung oder ein Aufschub gewährt wurde, wird eine bereits rechtswirksam verfügte Einberufung für
  den Zeitraum dieser Befreiung oder dieses Aufschubes für ihn unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WehrG 2001 §26"`, `"… §26 Abs1 Z2"` und `"… §26 Abs3"` beim VwGH (67, 43
und 3 Treffer).
* **VwGH Ra 2022/11/0196** (Rechtssatz, `ECLI:AT:VWGH:2024:RA2022110196.L02`, Stammrechtssatz GRS wie 2008/11/0089): »Sind wirtschaftliche Schwierigkeiten die Folge der Verletzung der
  Harmonisierungspflicht, können sie als Grundlage für die Befreiung nicht herangezogen werden«
  (Befreiung nach § 26 Abs 1 Z 2). Umgesetzt in `wirtschaftlichRuecksichtswuerdig`.
* **VwGH Ra 2024/11/0203** (Rechtssatz, `ECLI:AT:VWGH:2025:RA2024110203.L01`): Aus der Verletzung der Harmonisierungspflicht folge nicht umgekehrt, dass ohne Verletzung wirtschaftliche Interessen »jedenfalls besonders rücksichtswürdig« seien. Das Modell behandelt das als Parameter.
* **VwGH 2008/11/0087** (Rechtssatz, `ECLI:AT:VWGH:2009:2008110087.X01`): »[…] es [ist] ein kumulatives Erfordernis für die Bewilligung eines Aufschubs ist, dass der betreffende Wehrpflichtige nicht binnen Jahresfrist nach Heranziehbarkeit einberufen wurde.« (zu Abs 3 Z 1; umgesetzt in
  `aufschubGrund`).
* **VwGH 2003/11/0013** (Rechtssatz, `ECLI:AT:VWGH:2003:2003110013.X01`): »Nur ein rechtskräftiger
  Bescheid, mit dem der Aufschub […] oder die Befreiung […] gewährt wurde, stellt ein rechtliches
  Hindernis für die Erlassung des Einberufungsbefehles dar. Die Stellung eines Antrages […] hindert
  demnach nicht die Einberufung zum Grundwehrdienst« (umgesetzt in `einberufungMoeglich`).

## Befunde

* **Aufschub nur bis zum 15. September des Jahres, in dem man 28 wird (`aufschubEnde_hoechstens`).**
  Wer mit 21 ein Studium beginnt, das mit 30 endet, bekommt den Aufschub trotzdem nur bis zum
  15. September des Jahres, in dem er das 28. Lebensjahr vollendet (`studium_bis_dreissig`).
* **Wer binnen eines Jahres nach der Heranziehbarkeit einberufen wurde, hat keinen Aufschub nach Z 1
  (`einberufen_binnen_jahr_kein_z1`).** Der Weg über Z 2 (Ausbildung schon vor der Einberufung begonnen,
  außerordentliche Härte) bleibt davon unberührt.
* **Ein bloßer Antrag hält die Einberufung nicht auf (`antrag_allein_hindert_nicht`).** Erst der
  rechtskräftige Bescheid macht sie unwirksam (§ 26 Abs 4).
* **Untaugliche trifft § 26 nie (`untauglich_nie_aufschub`).** Befreiung und Aufschub gelten nur für
  Taugliche; das Modell sagt dann „nicht anwendbar“, nicht „keine Befreiung“.

## Nicht modelliert

* Befreiung von Amts wegen aus militärischen Rücksichten oder öffentlichen Interessen (Abs 1 Z 1): das
  Gesetz überlässt es dem Ressort, die Fälle sind Parameter. Die Zuständigkeit (Abs 1 letzter Satz,
  Abs 2) und das Verfahren.
* Was „bedeutender Nachteil“, „außerordentliche Härte“ und „besonders rücksichtswürdige wirtschaftliche
  oder familiäre Interessen“ im Einzelfall sind (unbestimmte Rechtsbegriffe, Parameter).
* Abschluss der Berufsvorbereitung ist ein vom Aufrufer genanntes Datum. Befreiung von anderen
  Präsenzdiensten als dem Grundwehrdienst im Einzelnen.

**Geburt am 1. Jänner.** Ob das 28. Lebensjahr dann schon am 31. Dezember des Vorjahres oder erst im Jahr des Geburtstags vollendet ist, ist
offen (`Grundlagen.Aufschubgrenze`); Grenze und Ende sind dort `none`, wenn die Lesarten auseinanderfallen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 WG 2001, VwGH Ra 2022/11/0196, 2008/11/0087, 2003/11/0013 | `aufschubEnde_hoechstens`, `einberufen_binnen_jahr_kein_z1`, `harmonisierung_verletzt_keine_befreiung`

namespace AustrianLawLean.WG.Aufschub

open Grundlagen
open Grundlagen.Datum
open Stellung

/-- Ergebnis der Prüfung eines Antrags auf Befreiung oder Aufschub. -/
inductive Ergebnis where
  /-- Das Gesetz verlangt die Befreiung bzw. den Aufschub („ist … zu verfügen“). -/
  | zuGewaehren
  /-- Die Voraussetzungen sind nicht erfüllt. -/
  | nichtGewaehrt
  /-- § 26 gilt nur für taugliche Wehrpflichtige. -/
  | nichtAnwendbarNichtTauglich
  deriving DecidableEq, Repr

/-- VwGH Ra 2022/11/0196 (RS L02): Wirtschaftliche Interessen zählen für Abs 1 Z 2 nur, wenn die
    Schwierigkeiten nicht auf der Verletzung der Harmonisierungspflicht beruhen. Dass sie sonst
    „besonders rücksichtswürdig“ sind, bleibt Parameter (VwGH Ra 2024/11/0203). -/
def wirtschaftlichRuecksichtswuerdig (besondersRuecksichtswuerdig harmonisierungspflichtVerletzt : Bool) :
    Bool :=
  besondersRuecksichtswuerdig && !harmonisierungspflichtVerletzt

/-- § 26 Abs 1 Z 2: Befreiung auf Antrag, wenn und solange besonders rücksichtswürdige wirtschaftliche
    (nach VwGH ohne Verletzung der Harmonisierungspflicht) oder familiäre Interessen es erfordern und
    nicht zwingende militärische Erfordernisse entgegenstehen. -/
def befreiungAufAntrag (eignung : Eignung) (zwingendeMilitaerischeErfordernisse antrag : Bool)
    (wirtschaftlich familiaer : Bool) : Ergebnis :=
  if eignung ≠ .tauglich then .nichtAnwendbarNichtTauglich
  else if antrag && !zwingendeMilitaerischeErfordernisse && (wirtschaftlich || familiaer) then .zuGewaehren
  else .nichtGewaehrt

/-- Die Gründe für den Aufschub nach Abs 3, wie sie der Antragsteller vorbringt. -/
structure Aufschubgrund where
  /-- Z 1: Einberufung zu einem Termin innerhalb eines Jahres nach der Heranziehbarkeit erfolgte. -/
  einberufenBinnenJahr : Bool
  /-- Z 1: Unterbrechung einer begonnenen Schul-, Hochschulausbildung oder sonstigen
      Berufsvorbereitung brächte einen bedeutenden Nachteil. -/
  bedeutenderNachteil : Bool
  /-- Z 2: weiterführende Ausbildung vor der rechtswirksam verfügten Einberufung begonnen. -/
  ausbildungVorEinberufungBegonnen : Bool
  /-- Z 2: Unterbrechung wäre eine außerordentliche Härte. -/
  aussergewoehnlicheHaerte : Bool
  deriving DecidableEq, Repr

/-- § 26 Abs 3 Satz 1 Z 1 oder Z 2. Z 1 verlangt kumulativ, dass nicht binnen eines Jahres einberufen
    wurde (VwGH 2008/11/0087). -/
def aufschubGrund (g : Aufschubgrund) : Bool :=
  (!g.einberufenBinnenJahr && g.bedeutenderNachteil) ||
  (g.ausbildungVorEinberufungBegonnen && g.aussergewoehnlicheHaerte)

/-- § 26 Abs 3 Satz 1 und 2: Aufschub des Antritts: nur für Taugliche, nur auf Antrag, nur wenn
    militärische Interessen nicht entgegenstehen und ein Grund nach Z 1 oder Z 2 vorliegt. -/
def aufschub (eignung : Eignung) (militaerischeInteressenEntgegen antrag : Bool) (g : Aufschubgrund) :
    Ergebnis :=
  if eignung ≠ .tauglich then .nichtAnwendbarNichtTauglich
  else if antrag && !militaerischeInteressenEntgegen && aufschubGrund g then .zuGewaehren
  else .nichtGewaehrt

/-- § 26 Abs 3 Satz 3: Der Aufschub reicht längstens bis zum Ablauf des 15. September des
    Kalenderjahres, in dem der Wehrpflichtige das 28. Lebensjahr vollendet. `none` bei Geburt am 1. Jänner
    (`Grundlagen.Aufschubgrenze`). -/
def aufschubGrenze (geburt : Datum) : Option Datum := Aufschubgrenze.grenze geburt

/-- § 26 Abs 3 Satz 3: Ende des Aufschubs: der Abschluss der Berufsvorbereitung, höchstens aber die
    Grenze; `none`, wenn die Lesarten zum 1. Jänner auseinanderfallen. -/
def aufschubEnde (geburt abschluss : Datum) : Option Datum := Aufschubgrenze.bis geburt abschluss

/-- § 26 Abs 4 und VwGH 2003/11/0013: Eine Einberufung bleibt möglich und wirksam, solange nicht ein
    rechtskräftiger Bescheid über Befreiung oder Aufschub vorliegt. Ob ein Antrag gestellt wurde, ist
    ohne Bedeutung und kommt daher als Eingabe nicht vor. -/
def einberufungMoeglich (rechtskraeftigerBescheid : Bool) : Bool :=
  !rechtskraeftigerBescheid

/-! ## Ausschluss von der Einberufung (§ 25 WG 2001)

-/

/-- § 25 Abs 1 Schlussteil Satz 1 mit Z 4: Maßgeblich ist der Beginn des Jahres der Stellung, bei der erstmals (oder nach zwischenzeitlicher Untauglichkeit
    neuerlich) die Tauglichkeit festgestellt wurde; wird diese Stellung später als zum ersten Aufforderungstermin begonnen, der Beginn des Jahres des ersten
    Termins. `aufgefordert`: Jahr des ersten Termins dieser Stellung; `begonnen`: Jahr, in dem sie begann. -/
def stichtagJahr25 (aufgefordert begonnen : Nat) : Nat := if aufgefordert < begonnen then aufgefordert else begonnen

/-- Die Ausschlussgründe des § 25 Abs 1 und 2; ob die Zustimmung erklärt wurde, zählt bei Z 3 und 4 und bei Abs 2. -/
structure Ausschlussgrund where
  /-- Z 1: Freiheitsstrafe verhängt, Strafaufschub oder Strafunterbrechung bewilligt. -/
  strafaufschub : Bool
  /-- Z 2: in Haft oder sonst auf behördliche Anordnung angehalten. -/
  haft : Bool
  /-- Z 3 lit a: erfüllt § 18 Abs 3 (Geistliche und Theologiestudierende einer anerkannten Kirche oder Religionsgesellschaft). -/
  geistlich : Bool
  /-- Z 3 lit b: nach Völkerrecht vom Wehrdienst befreit. -/
  abkommen : Bool
  /-- Z 4: nachweislich in laufender Schul-, Hochschulausbildung oder Berufsvorbereitung am Stichtag. -/
  ausbildungNachgewiesen : Bool
  /-- Abs 2: mindestens zwei Jahre Entwicklungshilfedienst im Ausland, vom Bundesminister bestätigt. -/
  entwicklungshilfe : Bool
  /-- Der Einberufung wurde ausdrücklich zugestimmt. -/
  zugestimmt : Bool
  deriving DecidableEq, Repr

/-- Muster für die Beispiele: kein Grund liegt vor, keine Zustimmung. -/
def musterOhneGrund : Ausschlussgrund := ⟨false, false, false, false, false, false, false⟩

/-- § 25 Abs 1 und 2: Ist die Einberufung zum Grundwehrdienst ausgeschlossen? Ohne die Altersgrenze (15. September des Jahres des 28. Geburtstags, § 25 Abs 1
    Schlussteil Satz 2) und ohne das Erlöschen nach § 26a Abs 4 Z 4. -/
def einberufungAusgeschlossen (a : Ausschlussgrund) : Bool :=
  a.strafaufschub || a.haft || ((a.geistlich || a.abkommen || a.ausbildungNachgewiesen || a.entwicklungshilfe) && !a.zugestimmt)

example : stichtagJahr25 2026 2027 = 2026 ∧ stichtagJahr25 2027 2027 = 2027 ∧ stichtagJahr25 2028 2027 = 2027 := by decide

example : einberufungAusgeschlossen musterOhneGrund = false ∧ einberufungAusgeschlossen { musterOhneGrund with strafaufschub := true, zugestimmt := true } = true ∧
    einberufungAusgeschlossen { musterOhneGrund with haft := true, zugestimmt := true } = true ∧ einberufungAusgeschlossen { musterOhneGrund with geistlich := true } = true ∧
    einberufungAusgeschlossen { musterOhneGrund with geistlich := true, zugestimmt := true } = false ∧ einberufungAusgeschlossen { musterOhneGrund with abkommen := true } = true ∧
    einberufungAusgeschlossen { musterOhneGrund with ausbildungNachgewiesen := true } = true ∧ einberufungAusgeschlossen { musterOhneGrund with entwicklungshilfe := true } = true ∧
    einberufungAusgeschlossen { musterOhneGrund with entwicklungshilfe := true, zugestimmt := true } = false := by decide

/-- Beispiele für alle drei Ergebnisse von `aufschub` und die Befreiung auf Antrag. -/
example :
    aufschub .tauglich false true
      { einberufenBinnenJahr := false, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := false, aussergewoehnlicheHaerte := false } = .zuGewaehren ∧
    aufschub .tauglich false true
      { einberufenBinnenJahr := true, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := false, aussergewoehnlicheHaerte := false } = .nichtGewaehrt ∧
    aufschub .tauglich false true
      { einberufenBinnenJahr := true, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := true, aussergewoehnlicheHaerte := true } = .zuGewaehren ∧
    aufschub .untauglich false true
      { einberufenBinnenJahr := false, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := false, aussergewoehnlicheHaerte := false }
      = .nichtAnwendbarNichtTauglich ∧
    befreiungAufAntrag .tauglich false true (wirtschaftlichRuecksichtswuerdig true false) false = .zuGewaehren ∧
    befreiungAufAntrag .tauglich false true (wirtschaftlichRuecksichtswuerdig true true) false = .nichtGewaehrt ∧
    befreiungAufAntrag .tauglich true true false true = .nichtGewaehrt := by
  decide

/-- Befund: Ein festgestelltes Ende liegt nie nach dem 15. September des Jahres des 28. Geburtstags. -/
theorem aufschubEnde_hoechstens (geburt abschluss ende : Datum) (h : aufschubEnde geburt abschluss = some ende) :
    le ende (Aufschubgrenze.spaete geburt) = true :=
  Aufschubgrenze.bis_hoechstens_spaet geburt abschluss ende h

/-- Befund: Wer 2005 geboren ist und eine Berufsvorbereitung erst 2035 abschließt, hat Aufschub nur bis
    15. 9. 2033; schließt er sie schon 2029 ab, bis zum Abschluss. Geboren am 1. Jänner 2005 ist das Ende
    nach 2032 nicht festgestellt. -/
theorem studium_bis_dreissig :
    aufschubEnde ⟨2005, 3, 10⟩ ⟨2035, 6, 30⟩ = some ⟨2033, 9, 15⟩ ∧
    aufschubEnde ⟨2005, 3, 10⟩ ⟨2029, 6, 30⟩ = some ⟨2029, 6, 30⟩ ∧
    aufschubGrenze ⟨2005, 1, 1⟩ = none ∧ aufschubEnde ⟨2005, 1, 1⟩ ⟨2035, 6, 30⟩ = none ∧
    aufschubEnde ⟨2005, 1, 1⟩ ⟨2029, 6, 30⟩ = some ⟨2029, 6, 30⟩ := by
  decide

/-- Befund (VwGH 2008/11/0087): Binnen eines Jahres einberufen und kein Weg über Z 2: kein Aufschub. -/
theorem einberufen_binnen_jahr_kein_z1 (g : Aufschubgrund) (h1 : g.einberufenBinnenJahr = true)
    (h2 : g.ausbildungVorEinberufungBegonnen = false) (e : Eignung) (m a : Bool) :
    aufschub e m a g ≠ .zuGewaehren := by
  cases e <;> simp [aufschub, aufschubGrund, h1, h2]

/-- Befund: Auf Untaugliche ist § 26 nicht anwendbar, weder für den Aufschub noch für die Befreiung. -/
theorem untauglich_nie_aufschub (e : Eignung) (he : e ≠ .tauglich) (m a : Bool) (g : Aufschubgrund)
    (z : Bool) (w f : Bool) :
    aufschub e m a g = .nichtAnwendbarNichtTauglich ∧
    befreiungAufAntrag e z a w f = .nichtAnwendbarNichtTauglich := by
  simp [aufschub, befreiungAufAntrag, he]

/-- Befund (VwGH 2003/11/0013): Ein Antrag allein hindert die Einberufung nicht; erst ein
    rechtskräftiger Bescheid. -/
theorem antrag_allein_hindert_nicht :
    einberufungMoeglich false = true ∧ einberufungMoeglich true = false := by
  decide

/-- Befund (VwGH Ra 2022/11/0196): Beruhen die wirtschaftlichen Schwierigkeiten auf der Verletzung der
    Harmonisierungspflicht, gibt es keine Befreiung nach Abs 1 Z 2 allein aus wirtschaftlichen Gründen. -/
theorem harmonisierung_verletzt_keine_befreiung (b : Bool) :
    befreiungAufAntrag .tauglich false true (wirtschaftlichRuecksichtswuerdig b true) false = .nichtGewaehrt := by
  simp [befreiungAufAntrag, wirtschaftlichRuecksichtswuerdig]

end AustrianLawLean.WG.Aufschub
