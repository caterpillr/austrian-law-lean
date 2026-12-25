import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Wer die Geldbuße zahlen muss (§ 29 Abs 2 und 3, §§ 31, 32 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 31 (`NOR40236038`), § 32 (`NOR40219945`). § 29 steht im Modul `KartG.Geldbusse`, hier wird sein Abs 3 gerechnet.

* **Das Unternehmen haftet, nicht nur die Firma.** Die Geldbuße trifft, wer das Unternehmen beim Verstoß betrieben hat, wer dessen rechtlicher Nachfolger ist und wer es wirtschaftlich fortführt. Auch die Muttergesellschaft kann eine Geldbuße bekommen.
* **Verbände:** Hängt der Verstoß mit der Tätigkeit der Mitglieder zusammen, zählt der Umsatz aller Mitglieder, die auf dem Markt tätig waren.
* **Kann der Verband nicht zahlen,** muss er bei einem Verstoß gegen das Kartellrecht der EU Beiträge verlangen. Danach können einzelne Mitglieder zur Zahlung verpflichtet werden, jedes mit höchstens 10 % seines Umsatzes.

Wie hoch die Geldbuße sein darf, rechnet `KartG.Geldbusse`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 29, 31 und 32 (Justiz, VwGH, VfGH). Zu § 31 gibt es keinen Treffer.

* **OGH RS0134667** (zu § 29 Abs 3): Bei Verstößen vor dem 10. September 2021 ist eine Geldbuße gegen die Muttergesellschaft »jedenfalls dann zulässig, wenn die Muttergesellschaft an der Zuwiderhandlung konkret mitwirkte«.
* **OGH 16 Ok 4/23h** (dazu im Volltext gelesen, Rz 126 bis 143): § 29 Abs 3 Satz 2 bewirkte »nur eine Klarstellung, nicht eine Änderung der Rechtslage« (Rz 143). Schon aus dem Unternehmensbegriff des EuGH folge, dass die Mutter für ihre Tochter einsteht, »auch ohne ihre persönliche Beteiligung« (Rz 135 und 136). Das ist nebenbei gesagt: Über eine Mutter, die nicht mitgewirkt hat, war nicht zu entscheiden (Rz 138), und der Leitsatz bleibt beim »jedenfalls dann«.
* **OGH 16 Ok 2/15b** (Punkt 5.11, Preisabsprachen von 2002 bis 2012, im Volltext gelesen): Mutter-, Großmutter- und Urgroßmuttergesellschaft bekamen eine Geldbuße, weil sie für das Verhalten der Tochter einzustehen haben, »ohne dass ihre persönliche Beteiligung an der Zuwiderhandlung nachzuweisen ist«. Es ging um Art 101 AEUV und § 1. 16 Ok 4/23h nennt die Entscheidung in Rz 138 als Beispiel für einen solchen Fall.
* **OLG Wien RW0000441** (zu § 143a KartG 1988, nun § 32): Für Ratenzahlungen gilt § 409a StPO. Gerechnet in `StPO.ZahlungsaufschubGeldstrafe`.

**Materialien** (Auslegungshilfe): ErläutRV 951 BlgNR XXVII. GP zu §§ 29 und 31: Mehrere können haften, zu zahlen »ist die Geldbuße nur einmal«.

## Befunde

* **Umgründen hilft nicht** (`kartg_wer_haftet`): Auch der Nachfolger haftet.
* **Für Verstöße vor dem 10. September 2021 ist vieles offen** (`kartg_wer_haftet_frueher`). Das Gesetz nannte Nachfolger und Mütter damals nicht. Bei verbotenen Absprachen haftet die Mutter trotzdem auch ohne eigene Mitwirkung (16 Ok 2/15b).
* **Ein Verband mit wenig eigenem Umsatz kann trotzdem eine hohe Geldbuße bekommen** (`kartg_verband_umsatz`).
* **Kammern und andere gesetzliche Vertretungen** waren früher von der Zurechnung der Mitgliederumsätze ausgenommen, seit 10. September 2021 sind sie es nicht mehr (`kartg_verband_umsatz`).
* **Wer den Beschluss des Verbands nicht umgesetzt hat,** muss nur dann nicht einspringen, wenn er zusätzlich vom Verstoß nichts wusste oder sich rechtzeitig davon distanziert hat (`kartg_verband_ausnahme`).
* **Mitglieder haften nur bei EU-Kartellrecht** (`kartg_verband_mitglieder`). Verstößt der Verband nur gegen das österreichische Verbot, greifen die Abs 2 bis 4 nicht.

## Auslegung

* **§ 29 Abs 3:** Beim damaligen Betreiber und bei den Nachfolgern „ist“ die Geldbuße zu verhängen, bei der Mutter „kann“ sie verhängt werden. `besteht` heißt in beiden Fällen, dass eine Geldbuße gegen sie möglich ist. Die übrigen Voraussetzungen prüft `Geldbusse.pruefe`.
* **§ 31 Abs 3 und 4** knüpfen an die Geldbuße des Abs 2 an und gelten daher wie dieser nur bei Art. 101 und 102 AEUV.
* **§ 31 Abs 4:** Zuerst sind die Mitglieder der Gremien heranzuziehen, erst danach die übrigen.
* **Mutter ohne eigene Mitwirkung, Verstoß vor dem 10. September 2021:** Beim Kartellverbot (§ 1, Art. 101 AEUV) haftet sie nach 16 Ok 2/15b. Die Erläuterungen von 2021 nennen das noch keine ständige Rechtsprechung. Für andere Verstöße, etwa einen verbotenen Zusammenschluss, spricht 16 Ok 4/23h stark dafür. Entschieden ist es dort nicht, und die Entscheidung gibt auch die Gegenansicht in der Literatur wieder (Rz 127). Das Modell antwortet deshalb bei diesen `offen`, auch beim Missbrauch von Marktmacht. Bei `unionsrecht` ist ein Verstoß gegen Art. 101 AEUV gemeint; für Art. 102 ist keine Entscheidung gefunden.
* **Nachfolger, Verstoß vor dem 10. September 2021:** Die Erläuterungen sehen auch darin eine Klarstellung. Eine Entscheidung dazu ist nicht gefunden, daher `offen`.
* **Verstoß über den 10. September 2021 hinweg:** Das Gesetz stellt auf den Tag ab, an dem er begangen wird. Ein Verstoß, der davor begann und danach andauerte, ist nicht gerechnet. Für ihn darf man in die Funktionen dieses Moduls keinen Tag einsetzen, auch nicht den ersten oder den letzten.
* **Verstoß über den 1. Jänner 2006 hinweg:** 16 Ok 2/15b beurteilte die Haftung der Mütter für die ganze Zeit von 2002 bis 2012 einheitlich. Endete der Verstoß vor dem 10. September 2021, setzt man in `haftet` seinen letzten Tag ein. Für Verbände (§ 31) ist keine solche Entscheidung gefunden, dort ist ein solcher Verstoß nicht gerechnet. Was für Verjährung und Höhe gilt, sagt `KartG.Uebergangsrecht.bussrecht`.
* **§ 31 Abs 1 und Abs 4 nennen den Markt verschieden:** Für die Höhe zählt der Markt, auf dem sich der Verstoß auswirkte, für die Haftung der übrigen Mitglieder der Markt, auf dem er stattgefunden hat. Das Modell führt beide getrennt.

## Zeitlicher Bereich

* §§ 29 und 31 gelten in dieser Fassung für Verstöße ab 10. September 2021 (§ 86 Abs 11 und 12).

## Nicht modelliert

* @nicht-modelliert p32/abs1: Die Geldbuße fällt dem Bund zu und wird wie eine gerichtliche Geldstrafe eingetrieben; das richtet sich nach anderen Gesetzen. Gerechnet ist nur, ob Raten möglich sind (`kartg_geldbusse_raten`).
* @nicht-modelliert p32/abs2: 1,5 Millionen Euro jährlich für die Bundeswettbewerbsbehörde; das betrifft nur den Bundeshaushalt.
* Wie sich eine Geldbuße auf mehrere Haftende aufteilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 31, 32 KartG, OGH RS0134667, 16 Ok 2/15b, OLG RW0000441 (Nachfolger, Muttergesellschaft, Geldbuße gegen Verbände, Haftung der Mitglieder, Eintreibung) | `kartg_wer_haftet`, `kartg_wer_haftet_frueher`, `kartg_verband_umsatz`, `kartg_verband_mitglieder`, `kartg_verband_ausnahme`, `kartg_verband_hoechstens_zehn_prozent`, `kartg_geldbusse_raten`

namespace AustrianLawLean.KartG.GeldbusseSchuldner

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.KartG.Geldbusse (Zuwiderhandlung hoechstbetragCent rahmen)
open AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe (aufschubAnwendbar)

/-! ## Betreiber, Nachfolger, Mutter (§ 29 Abs 3) -/

/-- In welcher Beziehung jemand zum Unternehmen steht, das am Verstoß beteiligt war. -/
inductive Beziehung where
  /-- Betrieb das Unternehmen beim Verstoß. -/
  | betreiberDamals
  /-- Betreibt es danach als rechtlicher Nachfolger. -/
  | rechtlicherNachfolger
  /-- Führt es in wirtschaftlicher Kontinuität fort. -/
  | wirtschaftlicheKontinuitaet
  /-- Muttergesellschaft. `gleicheEinheit`: Sie gehört zur selben wirtschaftlichen Einheit. `mitgewirkt`: Sie hat am Verstoß konkret mitgewirkt. -/
  | mutter (gleicheEinheit mitgewirkt : Wertung)
  /-- Keine dieser Beziehungen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 29 Abs 3: Kann die Geldbuße gegen diese Person verhängt werden? `z`: worin der Verstoß besteht. `verstoss`: Tag des Verstoßes. `none`: vor dem Inkrafttreten des Gesetzes.
    * @key p29/abs3/satz1, p29/abs3/satz2 -/
def Beziehung.haftet (b : Beziehung) (z : Zuwiderhandlung) (verstoss : KalenderTag) : Option Ausgang :=
  if verstoss.val.lt (kt 2006 1 1).val then none else
  let neu := (kt 2021 9 10).val.le verstoss.val
  some (match b with
  | .betreiberDamals => .besteht
  | .rechtlicherNachfolger | .wirtschaftlicheKontinuitaet => if neu then .besteht else .offen
  | .mutter gleicheEinheit mitgewirkt =>
    if neu then folgeWenn gleicheEinheit
    else match und gleicheEinheit (oder mitgewirkt (ofBool (z = .kartellverbot || z = .unionsrecht))) with
      | .ja => .besteht
      | _ => if gleicheEinheit = .nein then .nichtGeregelt else .offen
  | .keine => .nichtGeregelt)

/-- Bei Verstößen ab 10. September 2021 haften der damalige Betreiber, sein Rechtsnachfolger und wer das Unternehmen wirtschaftlich fortführt. Die Mutter kann eine Geldbuße bekommen, auch wenn sie nicht mitgewirkt hat, solange sie zur selben wirtschaftlichen Einheit gehört. -/
theorem kartg_wer_haftet :
    Beziehung.betreiberDamals.haftet .kartellverbot (kt 2021 9 10) = some .besteht ∧ Beziehung.rechtlicherNachfolger.haftet .kartellverbot (kt 2021 9 10) = some .besteht ∧ Beziehung.wirtschaftlicheKontinuitaet.haftet .kartellverbot (kt 2021 9 10) = some .besteht ∧
    (Beziehung.mutter .ja .nein).haftet .kartellverbot (kt 2021 9 10) = some .besteht ∧ (Beziehung.mutter .nein .ja).haftet .kartellverbot (kt 2021 9 10) = some .nichtGeregelt ∧ (Beziehung.mutter .offen .ja).haftet .kartellverbot (kt 2021 9 10) = some .offen ∧ Beziehung.keine.haftet .kartellverbot (kt 2026 12 25) = some .nichtGeregelt := by
  decide

/-- Bei Verstößen bis 9. September 2021 kann die Mutter jedenfalls dann eine Geldbuße bekommen, wenn sie konkret mitgewirkt hat. Bei verbotenen Absprachen ist das nicht nötig. Bei anderen Verstößen ist es ohne Mitwirkung offen, ebenso bei Nachfolgern. -/
theorem kartg_wer_haftet_frueher :
    Beziehung.betreiberDamals.haftet .kartellverbot (kt 2021 9 9) = some .besteht ∧ (Beziehung.mutter .ja .ja).haftet .durchfuehrungsverbot (kt 2021 9 9) = some .besteht ∧ (Beziehung.mutter .ja .nein).haftet .durchfuehrungsverbot (kt 2021 9 9) = some .offen ∧ (Beziehung.mutter .ja .nein).haftet .missbrauch (kt 2021 9 9) = some .offen ∧ (Beziehung.mutter .ja .nein).haftet .kartellverbot (kt 2012 3 31) = some .besteht ∧ (Beziehung.mutter .ja .nein).haftet .unionsrecht (kt 2021 9 9) = some .besteht ∧ (Beziehung.mutter .offen .nein).haftet .kartellverbot (kt 2021 9 9) = some .offen ∧ (Beziehung.mutter .nein .ja).haftet .kartellverbot (kt 2021 9 9) = some .nichtGeregelt ∧ (Beziehung.mutter .offen .ja).haftet .kartellverbot (kt 2021 9 9) = some .offen ∧
    Beziehung.rechtlicherNachfolger.haftet .kartellverbot (kt 2021 9 9) = some .offen ∧ Beziehung.wirtschaftlicheKontinuitaet.haftet .kartellverbot (kt 2021 9 9) = some .offen ∧ Beziehung.betreiberDamals.haftet .kartellverbot (kt 2006 1 1) = some .besteht ∧ Beziehung.betreiberDamals.haftet .kartellverbot (kt 2005 12 31) = none := by
  decide

/-! ## Verbände (§ 31) -/

/-- Ein Mitglied des Verbands. -/
structure Mitglied where
  /-- Gesamtumsatz im vorausgegangenen Geschäftsjahr in Cent. -/
  umsatzCent : Nat
  /-- War auf dem Markt tätig, auf dem sich der Verstoß auswirkte (Abs 1). -/
  aufWirkungsmarkt : Bool
  /-- War auf dem Markt tätig, auf dem der Verstoß stattgefunden hat (Abs 4). -/
  aufVerstossmarkt : Bool
  /-- Ein Vertreter gehörte beim Verstoß den Entscheidungsgremien des Verbands an. -/
  imGremium : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 1: Der Umsatz, nach dem sich der Höchstbetrag für einen Verband richtet. `zusammenhang`: Der Verstoß hängt mit der Tätigkeit der Mitglieder zusammen. `gesetzlicheMitgliedschaft`: zum Beispiel eine Kammer; bei Verstößen bis 9. September 2021 zählte dann nur der eigene Umsatz. `none`: Der Verstoß liegt vor dem Inkrafttreten des Gesetzes.
    * @key p31/abs1/satz1 -/
def verbandUmsatz (z : Zuwiderhandlung) (verstoss : KalenderTag) (zusammenhang gesetzlicheMitgliedschaft : Bool) (eigenCent : Nat) (ms : List Mitglied) : Option Nat :=
  if verstoss.val.lt (kt 2006 1 1).val then none else
  let ausgenommen := gesetzlicheMitgliedschaft && verstoss.val.lt (kt 2021 9 10).val
  some (if rahmen z = .zehnProzent && zusammenhang && !ausgenommen then ((ms.filter (·.aufWirkungsmarkt)).map (·.umsatzCent)).sum else eigenCent)

/-- Drei Mitglieder setzen 10, 20 und 70 Millionen Euro um; das dritte ist auf dem betroffenen Markt nicht tätig, das erste war im Vorstand des Verbands. -/
def mitglieder : List Mitglied := [⟨1000000000, true, true, true⟩, ⟨2000000000, true, true, false⟩, ⟨7000000000, false, false, false⟩]

/-- Der Verband selbst setzt nur 1 Million Euro um. Wegen einer Preisabsprache droht ihm trotzdem eine Geldbuße bis 3 Millionen, weil die Umsätze der zwei Mitglieder auf dem Markt zählen. Bei falschen Angaben in einer Anmeldung zählt nur der eigene Umsatz. Bei gesetzlicher Mitgliedschaft war das bis 9. September 2021 auch bei Kartellen so. -/
theorem kartg_verband_umsatz :
    (verbandUmsatz .kartellverbot (kt 2026 3 2) true false 100000000 mitglieder).map (hoechstbetragCent .kartellverbot) = some 300000000 ∧ (verbandUmsatz .kartellverbot (kt 2026 3 2) false false 100000000 mitglieder).map (hoechstbetragCent .kartellverbot) = some 10000000 ∧
    (verbandUmsatz .unrichtigeAnmeldung (kt 2026 3 2) true false 100000000 mitglieder).map (hoechstbetragCent .unrichtigeAnmeldung) = some 1000000 ∧
    verbandUmsatz .kartellverbot (kt 2021 9 9) true true 100000000 mitglieder = some 100000000 ∧ verbandUmsatz .kartellverbot (kt 2021 9 10) true true 100000000 mitglieder = some 3000000000 ∧ verbandUmsatz .kartellverbot (kt 2021 9 9) true false 100000000 mitglieder = some 3000000000 ∧
    verbandUmsatz .kartellverbot (kt 2006 1 1) true false 100000000 mitglieder = some 3000000000 ∧ verbandUmsatz .kartellverbot (kt 2005 12 31) true false 100000000 mitglieder = none ∧ verbandUmsatz .kartellverbot (kt 2026 3 2) true false 100000000 [⟨500000000, false, true, false⟩] = some 0 := by
  decide

/-- Wie weit die Eintreibung der Geldbuße beim Verband ist (§ 31 Abs 2 bis 4). -/
inductive Stufe where
  /-- Abs 2: Der Verband braucht Beiträge, um die Geldbuße voll zu zahlen. -/
  | beitraegeNoetig
  /-- Abs 3: Mit den Beiträgen ist die Geldbuße nicht in der Frist des Gerichts voll eingebracht worden. -/
  | beitraegeReichenNicht
  /-- Abs 4: Auch bei den Unternehmern aus den Gremien ist sie nicht voll eingebracht worden. -/
  | gremienReichenNicht
  deriving DecidableEq, Repr

/-- Wer nun zahlen muss. -/
inductive Folge where
  /-- Der Verband muss von allen Mitgliedern Beiträge verlangen. -/
  | beitragVerlangen
  /-- Das Gericht muss diesen Unternehmer zur Zahlung des Rests verpflichten. -/
  | zahlungspflicht
  /-- Aus § 31 Abs 2 bis 4 folgt für ihn nichts. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 31 Abs 2 bis 4: Was gilt für dieses Mitglied? `unionsrecht`: Die Geldbuße wurde wegen Art. 101 oder 102 AEUV unter Berücksichtigung der Umsätze der Mitglieder verhängt. `antragAmtspartei`: Eine Amtspartei hat die Verpflichtung beantragt. Ob das Mitglied nach Abs 5 ausgenommen ist, prüft `ausgenommen`.
    * @key p31/abs2, p31/abs3, p31/abs4 -/
def Stufe.folge (s : Stufe) (m : Mitglied) (verstoss : KalenderTag) (unionsrecht antragAmtspartei : Bool) : Folge :=
  if !unionsrecht || verstoss.val.lt (kt 2021 9 10).val then .nichts else match s with
  | .beitraegeNoetig => .beitragVerlangen
  | .beitraegeReichenNicht => if antragAmtspartei && m.imGremium then .zahlungspflicht else .nichts
  | .gremienReichenNicht => if antragAmtspartei && (m.imGremium || m.aufVerstossmarkt) then .zahlungspflicht else .nichts

/-- Zuerst verlangt der Verband von allen Beiträge. Reicht das nicht, zahlt das Mitglied, das im Vorstand vertreten war, dann auch die anderen Mitglieder auf dem Markt. Wer dort nicht tätig ist und in keinem Gremium saß, wird nicht verpflichtet. Es zählt der Markt, auf dem der Verstoß stattgefunden hat, nicht der, auf dem er sich ausgewirkt hat. Ohne Antrag oder ohne Verstoß gegen EU-Recht gilt das alles nicht. -/
theorem kartg_verband_mitglieder :
    mitglieder.map (fun m => Stufe.beitraegeNoetig.folge m (kt 2026 3 2) true false) = [.beitragVerlangen, .beitragVerlangen, .beitragVerlangen] ∧
    mitglieder.map (fun m => Stufe.beitraegeReichenNicht.folge m (kt 2026 3 2) true true) = [.zahlungspflicht, .nichts, .nichts] ∧
    mitglieder.map (fun m => Stufe.gremienReichenNicht.folge m (kt 2026 3 2) true true) = [.zahlungspflicht, .zahlungspflicht, .nichts] ∧
    mitglieder.map (fun m => Stufe.gremienReichenNicht.folge m (kt 2026 3 2) true false) = [.nichts, .nichts, .nichts] ∧ mitglieder.map (fun m => Stufe.beitraegeReichenNicht.folge m (kt 2026 3 2) true false) = [.nichts, .nichts, .nichts] ∧
    mitglieder.map (fun m => Stufe.gremienReichenNicht.folge m (kt 2026 3 2) false true) = [.nichts, .nichts, .nichts] ∧ Stufe.beitraegeNoetig.folge ⟨0, true, true, true⟩ (kt 2021 9 9) true true = .nichts ∧ Stufe.beitraegeNoetig.folge ⟨0, true, true, true⟩ (kt 2021 9 10) true true = .beitragVerlangen ∧
    Stufe.gremienReichenNicht.folge ⟨1000000000, true, false, false⟩ (kt 2026 3 2) true true = .nichts ∧ Stufe.gremienReichenNicht.folge ⟨1000000000, false, true, false⟩ (kt 2026 3 2) true true = .zahlungspflicht := by
  decide

/-- § 31 Abs 5: Ist der Unternehmer von der Pflicht nach Abs 3 und 4 ausgenommen? Er muss darlegen, dass er den Beschluss nicht umgesetzt hat, und dazu, dass er vom Verstoß nichts wusste oder sich aktiv davon distanziert hat, bevor das Verfahren eingeleitet wurde.
    * @key p31/abs5 -/
def ausgenommen (nichtUmgesetzt unbekannt rechtzeitigDistanziert : Wertung) : Wertung :=
  und nichtUmgesetzt (oder unbekannt rechtzeitigDistanziert)

/-- Wer den Beschluss umgesetzt hat, ist nie ausgenommen. Wer ihn nicht umgesetzt hat, aber davon wusste, muss sich rechtzeitig distanziert haben. -/
theorem kartg_verband_ausnahme :
    ausgenommen .ja .ja .nein = .ja ∧ ausgenommen .ja .nein .ja = .ja ∧ ausgenommen .ja .nein .nein = .nein ∧ ausgenommen .nein .ja .ja = .nein ∧ ausgenommen .ja .nein .offen = .offen ∧ ausgenommen .offen .ja .nein = .offen := by
  decide

/-- § 31 Abs 1 Satz 2, Abs 3 und 4: Wie viel ein Mitglied vom ausstehenden Rest höchstens zahlen muss: nie mehr als 10 % seines eigenen Gesamtumsatzes.
    * @key p31/abs1/satz2 -/
def Mitglied.hoechstensCent (m : Mitglied) (ausstehendCent : Nat) : Nat := min ausstehendCent (m.umsatzCent / 10)

/-- Fehlen noch 2 Millionen Euro, zahlt das Mitglied mit 10 Millionen Umsatz höchstens 1 Million. Fehlt weniger, zahlt es höchstens den Rest. Das Zehnfache der Zahlung liegt nie über dem Umsatz. -/
theorem kartg_verband_hoechstens_zehn_prozent :
    (⟨1000000000, true, true, true⟩ : Mitglied).hoechstensCent 200000000 = 100000000 ∧ (⟨1000000000, true, true, true⟩ : Mitglied).hoechstensCent 50000000 = 50000000 ∧
    ∀ (m : Mitglied) (a : Nat), 10 * m.hoechstensCent a ≤ m.umsatzCent := by
  refine ⟨by decide, by decide, fun m a => ?_⟩
  simp only [Mitglied.hoechstensCent]; omega

/-! ## Eintreibung (§ 32) -/

/-- § 32 Abs 1: Die Geldbuße wird wie eine gerichtliche Geldstrafe eingetrieben. Nach dem OLG Wien kann das Gericht daher auch Ratenzahlung oder Aufschub bewilligen. Folgt man dieser Ansicht nicht, ist es nicht geregelt. -/
theorem kartg_geldbusse_raten :
    aufschubAnwendbar .analogieDerOberlandesgerichte .geldbusseNachKartellgesetz = .besteht ∧ aufschubAnwendbar .keine .geldbusseNachKartellgesetz = .nichtGeregelt ∧ aufschubAnwendbar .offen .geldbusseNachKartellgesetz = .offen := by
  decide

end AustrianLawLean.KartG.GeldbusseSchuldner
