import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.VStG.Festnahme34b

/-!
# Störung der öffentlichen Ordnung: Wann droht eine Strafe, wann eine Festnahme? (§§ 81, 85 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 81 (`NOR40279866`) in Kraft ab 1. August 2026, § 85 (`NOR40154255`) in Kraft ab 1. Jänner 2014.

* **Strafbar ist,** wer durch ein Verhalten, das berechtigtes Ärgernis erregen kann, die öffentliche Ordnung stört. Bloßer Lärm und bloß unanständiges Benehmen gehören nicht dazu; dafür gibt es Landesgesetze.
* **Nicht strafbar ist,** wer dafür eine Rechtfertigung hat, etwa weil er sein Recht auf Versammlung oder freie Meinung ausübt.
* **Gaffen am Unfallort** ist strafbar, wenn man trotz Abmahnung Helfer behindert oder die Privatsphäre der Betroffenen unzumutbar beeinträchtigt.
* **Strafe:** Geldstrafe bis 750 Euro. Haft bis zu einer Woche, im Wiederholungsfall bis zu zwei, gibt es nur bei erschwerenden Umständen.
* **Festnehmen** darf die Polizei wegen der Fortsetzung nur, wenn Wegweisen und Abnehmen von Sachen nicht reichen.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 81 und 85 SPG. Zu § 85 fand sich nichts, was die Subsidiarität näher erklärt.

* **VwGH 2005/09/0168** (Dokumentnummer `JWR_2005090168_20070906X02`), eine Frau schrie einen Polizisten an: Die Ordnungsstörung verlangt, »dass am konkreten Zustand der öffentlichen Ordnung durch das Verhalten des Beschuldigten eine Änderung eingetreten ist«. Erschöpft sie sich im Lärm, »fehlt dem Bund die Kompetenz, ein solches Verhalten unter Strafe zu stellen«.
* **VwGH 2009/09/0154** (Dokumentnummer `JWR_2009090154_20110915X02`), Figur mit Schweinekopf: Dasselbe gilt für ein Verhalten, »das zweifelsfrei ausschließlich als Verletzung des öffentlichen Anstandes zu qualifizieren ist«. § 81 greift erst bei einer Störung, die über das zwangsläufige Aufsehen hinausgeht.
* **VwGH Ra 2014/01/0113** (Dokumentnummer `JWR_2014010113_20141029L01`): § 81 Abs 1 Satz 2 sieht »eine Primärfreiheitsstrafe nur bei einem tatbestandsmäßigen Verhalten vor, das unter erschwerenden Umständen gesetzt wurde«.
* **VfGH B877/10** (Dokumentnummer `JFR_09888994_10B00877_01`): Auch ein spontaner Zug mit Parolen vor ein Kommissariat ist eine Versammlung. Die Behörde muss das beurteilen, bevor sie wegen der Störung straft.
* **VfGH E1054/2014** (`ECLI:AT:VFGH:2015:E1054.2014`): Hat die Sitzungspolizei des Nationalrats eine Störung auf der Galerie beendet, »bleibt in Fällen wie diesen kein Raum« für eine Strafe nach § 81.
* **VfGH B1208/2012** (`ECLI:AT:VFGH:2013:B1208.2012`): Wer wegen desselben Bettelns nach einem Landesgesetz und nach § 81 bestraft wird, hat ein Recht darauf, dass die Behörde prüft, »ob eine Bestrafung nach beiden Tatbeständen überhaupt zulässig ist«.

## Befunde

* **Schreien und Fluchen allein ist keine Ordnungsstörung nach diesem Gesetz** (`spg_ordnungsstoerung`). Strafen kann es dafür nach Landesrecht geben.
* **Haft statt Geldstrafe gibt es nur bei erschwerenden Umständen** (`spg_ordnungsstoerung_strafe`). Davon zu trennen ist die Ersatzfreiheitsstrafe für den, der nicht zahlen kann (§ 16 VStG).
* **Seit 1. August 2026 sind es 750 statt 500 Euro** (`spg_ordnungsstoerung_strafe`). Es zählt der Tag der Tat.
* **Gaffen ohne Abmahnung ist nach dieser Bestimmung nicht strafbar** (`spg_gaffen`).
* **Das gelindere Mittel schützt nur vor der Festnahme wegen der Fortsetzung** (`spg_ordnungsstoerung_festnahme`): Wer unbekannt ist und sich nicht ausweist oder fliehen will, darf auch dann festgenommen werden, wenn eine Wegweisung die Störung beenden würde.
* **Wer eine abgenommene Sache nicht binnen sechs Monaten zurückverlangt, verliert sie** (`spg_stoerung_verfall`).

## Auslegung

* **Ärgernis erregen:** Nach dem Wortlaut genügt, dass das Verhalten dazu geeignet ist. Der Ausschussbericht (1229 der Beilagen, XXV. GP) verlangt, es müsse ‚konkret auch ein solches Ärgernis erregt haben‘. Den Bericht zitiert der VwGH zur neuen Fassung (Ra 2021/01/0411, `ECLI:AT:VWGH:2022:RA2021010411.L00`), ohne diese Frage zu entscheiden. Hat niemand Anstoß genommen, antwortet das Modell `offen`.
* **Geeignet** ist ein Verhalten nach dem Ausschussbericht nach dem Gefühl eines Durchschnittsmenschen.
* **Gestört** ist die Ordnung nach demselben Bericht, wenn sich der Ablauf des Zusammenlebens wahrnehmbar ändert, etwa weil Leute ausweichen. Als Beispiele nennt er ‚das aufdringliche Nachgehen bzw. Verfolgen einer Person oder das Verstellen von Geschäftspassagen‘.
* **Gaffen:** § 81 Abs 1a spricht von jemandem, der ‚die öffentliche Ordnung stört, indem er‘ Hilfe behindert oder die Privatsphäre beeinträchtigt. Das Modell liest das so, dass die Störung in diesem Verhalten liegt und nicht zusätzlich zu prüfen ist.
* **Wiederholungsfall:** Die Erläuterungen von 1991 (148 der Beilagen, XVIII. GP) meinen damit, dass der Täter neuerlich unter erschwerenden Umständen handelt. Das Modell folgt dem.
* **Gerichtlich strafbar:** Erfüllt die Tat auch einen Tatbestand des gerichtlichen Strafrechts, etwa eine Körperverletzung, gibt es nach § 85 keine Verwaltungsstrafe nach den §§ 81 bis 84.
* **Abholen:** Wie lange man nach der Aufforderung Zeit hat, eine Sache abzuholen, sagt § 81 Abs 6 nicht. Ob jemand das Abholen unterlassen hat, ist daher eine Eingabe.
* **Beginn der sechs Monate:** § 81 Abs 6 nennt ihn nicht. Das Modell rechnet ab dem Tag, an dem die Sache abgenommen wurde.
* **Fristende am Wochenende:** Ob sich die sechs Monate dann verlängern, sagt das Gesetz nicht; das Modell antwortet `offen`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Die Fassung mit dem berechtigten Ärgernis gilt seit 1. August 2016 (BGBl. I Nr. 61/2016), Abs 1a seit 15. August 2018, die Obergrenze von 750 Euro seit 1. August 2026 (BGBl. I Nr. 62/2026). Für frühere Taten nennt das Modell keine Strafe; auch die übrigen Antworten sind für frühere Tage nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p81/abs6/satz2: Verweis auf § 43 Abs 2 SPG (Verwertung und Erlös); siehe `SPG.Sicherstellung`.
* Die Höhe der Strafe im Einzelfall (§ 19 VStG) und die Ersatzfreiheitsstrafe (§ 16 VStG).
* Anstandsverletzung und Lärm nach den Landesgesetzen; für Wien siehe `WLSG.Tatbestaende`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 85 SPG, VwGH 2005/09/0168, 2009/09/0154, Ra 2014/01/0113, VfGH B877/10, E1054/2014, B1208/2012 | `spg_ordnungsstoerung`, `spg_gaffen`, `spg_ordnungsstoerung_strafe`, `spg_ordnungsstoerung_festnahme`, `spg_stoerung_sachen`, `spg_stoerung_verfall`

namespace AustrianLawLean.SPG.Ordnungsstoerung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open VStG.Festnahme34b (Betretung festnahmeErlaubt)

/-- § 85: Gibt es für eine Tat, die einen Tatbestand der §§ 81 bis 84 erfüllt, eine Verwaltungsstrafe? Nicht, wenn sie zugleich gerichtlich strafbar ist.
    * @key p85/t1 -/
def verwaltungsstrafe (tatbestand gerichtlichStrafbar : Wertung) : Wertung := und tatbestand (nicht gerichtlichStrafbar)

/-- Ein Verhalten in der Öffentlichkeit. -/
structure Verhalten where
  /-- Es ist geeignet, berechtigtes Ärgernis zu erregen, nach dem Maßstab eines Durchschnittsmenschen. -/
  aergernisGeeignet : Wertung
  /-- Jemand hat tatsächlich Anstoß genommen. -/
  aergernisErregt : Wertung
  /-- Es hat den Zustand der öffentlichen Ordnung verändert, und zwar über das Aufsehen hinaus, das Lärm oder schlechtes Benehmen immer macht. -/
  ordnungGestoert : Wertung
  /-- Es ist gerechtfertigt, insbesondere durch ein Grundrecht wie die Versammlungsfreiheit. -/
  gerechtfertigt : Wertung
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- § 81 Abs 1 Satz 1, § 85: Ist das Verhalten als Ordnungsstörung strafbar? Hat niemand Anstoß genommen, ist es höchstens `offen`.
    * @key p81/abs1/satz1 -/
def Verhalten.strafbar (v : Verhalten) : Wertung :=
  verwaltungsstrafe (und (und v.aergernisGeeignet (oder v.aergernisErregt offen)) (und v.ordnungGestoert (nicht v.gerechtfertigt))) v.gerichtlichStrafbar

/-- Jemand hält sich an einem Ort auf, an dem gerade Hilfe geleistet wird. -/
structure AmUnfallort where
  /-- Am Ort der Hilfeleistung oder in der unmittelbaren Umgebung. -/
  dortOderNahe : Wertung
  abgemahnt : Bool
  /-- Behindert die erste allgemeine Hilfeleistung oder eine andere Hilfe bei einem Unglücksfall. -/
  behindertHilfe : Wertung
  /-- Beeinträchtigt die Privatsphäre der Betroffenen unzumutbar, etwa durch Fotos. -/
  stoertPrivatsphaere : Wertung
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- § 81 Abs 1a Satz 1, § 85: Ist das strafbar? Bloß dazustehen kann genügen, wenn es die Hilfe behindert. Lesart: Die Störung der öffentlichen Ordnung liegt in der Behinderung oder Beeinträchtigung selbst.
    * @key p81/abs1a/satz1 -/
def AmUnfallort.strafbar (a : AmUnfallort) : Wertung :=
  verwaltungsstrafe (und a.dortOderNahe (und (ofBool a.abgemahnt) (oder a.behindertHilfe a.stoertPrivatsphaere))) a.gerichtlichStrafbar

/-- §§ 81 bis 83b: Höchste Geldstrafe in Euro nach dem Tag der Tat. `none`: vor dem Bereich des Modells. -/
def geldstrafeBis (tat : Datum) : Option Nat := if le ⟨2026, 8, 1⟩ tat then some 750 else if le ⟨2016, 8, 1⟩ tat then some 500 else none

/-- § 81 Abs 1 Satz 2, Abs 1a Satz 2, § 82 Abs 1 Satz 2: Wie viele Tage Freiheitsstrafe sind statt der Geldstrafe höchstens möglich? `wiederholt`: Er hat schon einmal unter erschwerenden Umständen so gehandelt. `none`: Ob Umstände erschweren, ist offen.
    * @key p81/abs1/satz2
    * @key p81/abs1a/satz2 -/
def haftBisTage (erschwerend : Wertung) (wiederholt : Bool) : Option Nat := match erschwerend with
  | .nein => some 0
  | .ja => some (if wiederholt then 14 else 7)
  | .offen => none

/-- Womit die Polizei die Störung ohne Festnahme beenden kann. -/
inductive GelinderesMittel where
  /-- Den Störer vom öffentlichen Ort wegweisen. -/
  | wegweisen
  /-- Sachen sicherstellen, die er zur Wiederholung braucht. -/
  | sachenAbnehmen
  deriving DecidableEq, Repr

/-- § 81 Abs 3: Welche gelinderen Mittel kommen in Betracht?
    * @key p81/abs3/satz1
    * @key p81/abs3/z1
    * @key p81/abs3/z2 -/
def gelindereMittel (oeffentlicherOrt brauchtSachen : Bool) : List GelinderesMittel :=
  (if oeffentlicherOrt then [.wegweisen] else []) ++ if brauchtSachen then [.sachenAbnehmen] else []

/-- § 81 Abs 2, § 35 VStG: Darf die Polizei festnehmen? `mittelReicht`: Eines oder beide gelinderen Mittel würden die Fortsetzung oder Wiederholung verhindern. Dann fällt nur dieser Haftgrund weg (§ 35 Z 3 VStG), nicht der bei unbekannter Identität oder Fluchtgefahr.
    * @key p81/abs2 -/
def darfFestnehmen (b : Betretung) (mittelReicht : Wertung) : Wertung := festnahmeErlaubt { b with trotzAbmahnung := und b.trotzAbmahnung (nicht mittelReicht) }

/-- Wer eine abgenommene Sache zurückhaben will. -/
inductive Anspruchsteller where
  /-- Der, dem sie abgenommen wurde. `wiederholungMoeglich`: Er könnte die Störung noch wiederholen. -/
  | stoerer (wiederholungMoeglich : Wertung)
  /-- Ein anderer. `nachgewiesen`: Er weist Eigentum oder rechtmäßigen Besitz nach. `keineWiederholung`: Es ist gewährleistet, dass die Störung mit der Sache nicht wiederholt wird. -/
  | anderer (nachgewiesen keineWiederholung : Wertung)
  deriving DecidableEq, Repr

/-- § 81 Abs 4: Muss die Sache auf Verlangen herausgegeben werden?
    * @key p81/abs4/satz1
    * @key p81/abs4/z1
    * @key p81/abs4/z2 -/
def Anspruchsteller.bekommtSie (a : Anspruchsteller) (verlangt : Bool) : Wertung := und (ofBool verlangt) (match a with
  | .stoerer w => nicht w
  | .anderer n k => und n k)

/-- § 81 Abs 5: Darf man die Sache direkt bei den Polizisten verlangen, die sie verwahren? Dieses Recht nennt das Gesetz für den, dem sie abgenommen wurde; zu anderen schweigt es.
    * @key p81/abs5 -/
def verlangenBeiPolizisten (selbstAbgenommen schonBeiBehoerde : Bool) : Wertung := if schonBeiBehoerde then nein else if selbstAbgenommen then ja else offen

/-- § 81 Abs 6 Satz 1: Gilt eine nicht ausgefolgte Sache am Tag `tag` als verfallen? Lesart: Die sechs Monate laufen ab der Abnahme. `verlangt`: Tag, an dem sie verlangt wurde. `aufgefordertUndNichtGeholt`: Der Berechtigte wurde innerhalb der sechs Monate nachweislich aufgefordert und hat das Abholen bis `tag` unterlassen. Vor der Abnahme ist nichts verfallen.
    * @key p81/abs6/satz1 -/
def verfallen (abgenommen tag : Datum) (verlangt : Option Datum) (aufgefordertUndNichtGeholt : Wertung) : Wertung :=
  let frist := inFristVerschiebungOffen {} (plusMonate abgenommen 6)
  if lt tag abgenommen then nein else oder aufgefordertUndNichtGeholt (match verlangt with
    | some d => if le d tag then nicht (frist d) else nicht (frist tag)
    | none => nicht (frist tag))

/-- Befund: Wer die Ordnung stört, Anstoß erregt und keine Rechtfertigung hat, ist strafbar. Bloßer Lärm ändert an der Ordnung nichts. Eine Versammlung kann rechtfertigen. Ist die Tat gerichtlich strafbar, entfällt die Verwaltungsstrafe. -/
theorem spg_ordnungsstoerung :
    let v : Verhalten := ⟨ja, ja, ja, nein, nein⟩
    v.strafbar = ja ∧ { v with ordnungGestoert := nein }.strafbar = nein ∧ { v with aergernisGeeignet := nein }.strafbar = nein ∧ { v with gerechtfertigt := ja }.strafbar = nein ∧
    { v with aergernisErregt := nein }.strafbar = offen ∧ { v with gerichtlichStrafbar := ja }.strafbar = nein ∧ { v with gerechtfertigt := offen }.strafbar = offen := by
  decide

/-- Befund: Am Unfallort ist strafbar, wer trotz Abmahnung Helfer behindert oder die Privatsphäre unzumutbar stört. -/
theorem spg_gaffen :
    let a : AmUnfallort := ⟨ja, true, ja, nein, nein⟩
    a.strafbar = ja ∧ { a with behindertHilfe := nein, stoertPrivatsphaere := ja }.strafbar = ja ∧ { a with behindertHilfe := nein }.strafbar = nein ∧
    { a with abgemahnt := false }.strafbar = nein ∧ { a with dortOderNahe := nein }.strafbar = nein ∧ { a with gerichtlichStrafbar := ja }.strafbar = nein := by
  decide

/-- Befund: 500 Euro bis 31. Juli 2026, danach 750. Haft gibt es nur bei erschwerenden Umständen, höchstens sieben oder vierzehn Tage. -/
theorem spg_ordnungsstoerung_strafe :
    geldstrafeBis ⟨2026, 8, 1⟩ = some 750 ∧ geldstrafeBis ⟨2026, 7, 31⟩ = some 500 ∧ geldstrafeBis ⟨2016, 8, 1⟩ = some 500 ∧ geldstrafeBis ⟨2016, 7, 31⟩ = none ∧
    haftBisTage nein false = some 0 ∧ haftBisTage nein true = some 0 ∧ haftBisTage ja false = some 7 ∧ haftBisTage ja true = some 14 ∧ haftBisTage offen true = none := by
  decide

/-- Jemand stört trotz Abmahnung weiter; seine Identität ist bekannt, Fluchtgefahr besteht nicht. -/
def beispielStoerer : Betretung := ⟨true, ja, ja, nein, nein, nein, nein, ja, nein⟩

/-- Befund: Reicht das Wegweisen, darf die Polizei wegen der Fortsetzung nicht festnehmen. Ist der Störer unbekannt und nicht feststellbar oder will er fliehen, darf sie es trotzdem. -/
theorem spg_ordnungsstoerung_festnahme :
    darfFestnehmen beispielStoerer nein = ja ∧ darfFestnehmen beispielStoerer ja = nein ∧ darfFestnehmen beispielStoerer offen = offen ∧
    darfFestnehmen { beispielStoerer with unbekannt := ja, keinAusweis := ja, nichtFeststellbar := ja } ja = ja ∧ darfFestnehmen { beispielStoerer with fluchtverdacht := ja } ja = ja ∧
    darfFestnehmen { beispielStoerer with trotzAbmahnung := nein } nein = nein ∧
    gelindereMittel true true = [.wegweisen, .sachenAbnehmen] ∧ gelindereMittel true false = [.wegweisen] ∧ gelindereMittel false true = [.sachenAbnehmen] ∧ gelindereMittel false false = [] := by
  decide

/-- Die Sache bekommt man zurück, sobald man die Störung nicht mehr wiederholen kann, ein anderer mit Nachweis. -/
theorem spg_stoerung_sachen :
    (Anspruchsteller.stoerer nein).bekommtSie true = ja ∧ (Anspruchsteller.stoerer ja).bekommtSie true = nein ∧ (Anspruchsteller.stoerer nein).bekommtSie false = nein ∧
    (Anspruchsteller.anderer ja ja).bekommtSie true = ja ∧ (Anspruchsteller.anderer nein ja).bekommtSie true = nein ∧ (Anspruchsteller.anderer ja nein).bekommtSie true = nein ∧
    verlangenBeiPolizisten true false = ja ∧ verlangenBeiPolizisten true true = nein ∧ verlangenBeiPolizisten false false = offen := by
  decide

/-- Befund: Abgenommen am 10. Jänner 2026: Ohne Verlangen ist die Sache ab 11. Juli verfallen. Rechtzeitig verlangt bleibt sie dem Berechtigten, außer er holt sie trotz Aufforderung nicht ab. Endet die Frist am Samstag, ist der Montag danach `offen`. -/
theorem spg_stoerung_verfall :
    let a : Datum := ⟨2026, 1, 10⟩
    verfallen a ⟨2026, 7, 10⟩ none nein = nein ∧ verfallen a ⟨2026, 7, 11⟩ none nein = ja ∧ verfallen a ⟨2026, 9, 1⟩ (some ⟨2026, 7, 10⟩) nein = nein ∧
    verfallen a ⟨2026, 9, 1⟩ (some ⟨2026, 7, 11⟩) nein = ja ∧ verfallen a ⟨2026, 9, 1⟩ (some ⟨2026, 7, 10⟩) ja = ja ∧ verfallen a ⟨2026, 7, 1⟩ (some ⟨2026, 8, 1⟩) nein = nein ∧
    verfallen ⟨2026, 1, 11⟩ ⟨2026, 7, 13⟩ none nein = offen ∧ verfallen ⟨2026, 1, 11⟩ ⟨2026, 7, 14⟩ none nein = ja ∧
    verfallen a ⟨2026, 1, 9⟩ none ja = nein ∧ verfallen a ⟨2026, 1, 10⟩ none ja = ja := by
  decide +kernel

end AustrianLawLean.SPG.Ordnungsstoerung
