import AustrianLawLean.IO.Insolvenzforderungen
import AustrianLawLean.IO.SanierungsplanInhalt

/-!
# Was der Sanierungsplan für Gesellschafter und Erben bedeutet (§§ 164, 164a, 165 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 164 (`NOR40117997`), § 164a (`NOR40117998`), § 165 (`NOR40117999`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Bürgen und Mitschuldner (§ 151) in `IO.SanierungsplanInhalt`, Insolvenz des haftenden Gesellschafters (§ 57) in `IO.Insolvenzforderungen`, Haftung des Gesellschafters einer OG (§ 128 UGB).

* **§ 164 Abs 1:** Für OG, KG und Verlassenschaft braucht der Plan die „Zustimmung sämtlicher unbeschränkt haftenden Gesellschafter oder sämtlicher Erben“.
* **§ 164 Abs 2:** Der Plan wirkt auch für sie, „soweit im Sanierungsplan nichts anderes bestimmt ist“.
* **§ 164a:** Er begrenzt auch die gesetzliche Haftung eines schon ausgeschiedenen Gesellschafters. „Zu dessen Nachteil kann hievon im Sanierungsplan nicht abgewichen werden.“
* **§ 165:** Hat nur der Gesellschafter privat einen Plan, wird er auch für Gesellschaftsschulden „von einer weitergehenden Haftung“ frei. Sind beide insolvent, trifft sein Plan die Gesellschaftsgläubiger nur mit dem Ausfall nach § 57.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 164 0/8, § 164a 0/0, § 165 0/4; VwGH zur IO: § 164 6 (davon 4 Rechtssätze), sonst 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze dazu sind so gekennzeichnet. Im Volltext gelesen: 3 Ob 32/09s, 2 Ob 75/23b, 17 Ob 2/26g, 9 ObA 161/16s; vom VwGH nur die Rechtssätze.

* **OGH 3 Ob 32/09s, RS0125151, RS0125152** (zur KO, 2009): Bis zur Rechtskraft der Bestätigung haftet der Gesellschafter voll, danach nur für die Quote. Ein älterer Titel gegen ihn ändert daran nichts; er kann sich gegen die Exekution wehren.
* **OGH RS0051545** (zur KO): Ist die Quote der Gesellschaft rechtzeitig bezahlt, kann der Gläubiger vom Gesellschafter nichts mehr verlangen.
* **OGH RS0112372** (zuletzt 17 Ob 2/26g, 2026): Hat er sich eigens verbürgt oder einen Wechsel im eigenen Namen unterschrieben, hilft ihm der Plan der Gesellschaft nicht.
* **OGH 2 Ob 75/23b** (2023): Solange kein Plan angenommen ist, haftet er trotz Insolvenz der OG voll und auch für die laufenden Zinsen; der Gläubiger muss die Forderung dort nicht angemeldet haben.
* **OGH 17 Ob 2/26g** (2026): Macht der Gläubiger in der Insolvenz des Gesellschafters dessen eigenes Zahlungsversprechen geltend, gilt nicht § 57, sondern § 18.
* **OGH 3 Ob 70/81, RS0065321, RS0065335** (zur KO, 1981): Sind Gesellschaft und Gesellschafter insolvent, bekommt der Gläubiger vom Gesellschafter nie mehr, als ihm nach dem Plan der Gesellschaft noch zusteht. Ist dieser erfüllt, gibt es keinen Ausfall.
* **OGH RS0113711** (zur KO, 2000): Bei einer juristischen Person müssen die Gesellschafter oder Mitglieder nicht zustimmen.
* **VwGH 2011/08/0022** (2012), **Ro 2017/08/0001** (2017): Haftet der Gesellschafter nach § 67 ASVG für Beiträge, hilft ihm der Plan nicht.
* **OGH 9 ObA 161/16s** (2017): Ob der Plan auch hilft, wenn er als Geschäftsführer wegen eines Fehlers haftet, blieb offen.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 28: Das Wort ‚persönlich haftender Gesellschafter‘ wurde durch ‚unbeschränkt haftender Gesellschafter‘ ersetzt; in der Sache blieb es gleich.

## Befunde

* **Ein einziger Gesellschafter kann den Plan verhindern** (`io_plan_gesellschafter_zustimmung`).
* **Der Tag der Rechtskraft entscheidet** (`io_plan_gesellschafter_haftung`): Davor haftet der Gesellschafter für alles, danach für die Quote.
* **Wer sich verbürgt hat, haftet weiter voll** (`io_plan_gesellschafter_grund`).

## Auslegung

* **Kommanditist** (§ 164): Er haftet beschränkt und muss nicht zustimmen; gezählt werden nur die unbeschränkt haftenden Gesellschafter.
* **Niemand bekannt, der zustimmen müsste** (§ 164 Abs 1), etwa weil die Erben einer Verlassenschaft noch nicht feststehen: Das Gesetz sagt dazu nichts; Antwort `offen`.
* **Ausgeschiedener Gesellschafter** (§ 164a): Begrenzt wird nur die Haftung, die „auf dem Gesetz“ beruht; für ein eigenes Versprechen gilt dasselbe wie bei § 164.
* **Plan des Gesellschafters allein** (§ 165 Abs 1): Der Gesellschaftsgläubiger bekommt von ihm die Quote seines Plans von der ganzen Forderung; die Gesellschaft haftet weiter.

## Zeitlicher Bereich

* §§ 164 bis 165 gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Die KO regelte es davor in der Sache gleich. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Wie lange ein ausgeschiedener Gesellschafter haftet (§ 160 UGB), Rückgriff unter Gesellschaftern, Zinsen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164, 164a, 165 IO (Sanierungsplan von OG, KG und Verlassenschaft, Haftung der Gesellschafter), OGH 3 Ob 32/09s, 17 Ob 2/26g, 2 Ob 75/23b | `io_plan_gesellschafter_zustimmung`, `io_plan_gesellschafter_grund`, `io_plan_gesellschafter_haftung`, `io_plan_gesellschafter_ausgeschieden`, `io_plan_gesellschafter_privat`, `io_plan_gesellschafter_beide`

namespace AustrianLawLean.IO.SanierungsplanGesellschafter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Insolvenzforderungen (gegenGesellschafter)
open AustrianLawLean.IO.SanierungsplanInhalt (quoteCent vomMithaftendenCent)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zustimmung (§ 164 Abs 1) -/

/-- Wessen Vermögen insolvent ist. -/
inductive Schuldner164 where
  /-- OG oder KG. -/
  | personengesellschaft
  /-- Der Nachlass eines Verstorbenen. -/
  | verlassenschaft
  /-- GmbH, AG, Verein und andere juristische Personen. -/
  | juristischePerson
  /-- Ein Mensch. -/
  | mensch
  deriving DecidableEq, Repr

/-- § 164 Abs 1 und RS0113711: Kann der Plan geschlossen werden? `zustimmungen`: je unbeschränkt haftendem Gesellschafter oder Erben, ob er zustimmt. Eine leere Liste heißt, dass niemand bekannt ist, der zustimmen müsste; dann `offen`. Die Mehrheit der Gläubiger braucht es immer dazu.
    * @key p164/abs1 -/
def zustimmungLiegtVor (s : Schuldner164) (zustimmungen : List Bool) : Ausgang := match s with
  | .personengesellschaft | .verlassenschaft => if zustimmungen.isEmpty then .offen else befugnis (Wertung.ofBool (zustimmungen.all id))
  | .juristischePerson | .mensch => .nichtGeregelt

/-- Bei einer OG mit drei Gesellschaftern müssen alle drei zustimmen, bei einer GmbH niemand. -/
theorem io_plan_gesellschafter_zustimmung : zustimmungLiegtVor .personengesellschaft [true, true, true] = .besteht ∧ zustimmungLiegtVor .personengesellschaft [true, false, true] = .ausgeschlossen ∧ zustimmungLiegtVor .verlassenschaft [false] = .ausgeschlossen ∧ zustimmungLiegtVor .juristischePerson [false] = .nichtGeregelt ∧ zustimmungLiegtVor .mensch [] = .nichtGeregelt ∧ zustimmungLiegtVor .verlassenschaft [] = .offen ∧ zustimmungLiegtVor .personengesellschaft [] = .offen := by
  decide

/-! ## Haftung nach dem Plan (§§ 164 Abs 2, 164a) -/

/-- Warum jemand für die Schuld der Gesellschaft haftet. -/
inductive Haftungsgrund where
  /-- Nur, weil er unbeschränkt haftender Gesellschafter oder Erbe ist. -/
  | stellung
  /-- Er hat selbst etwas versprochen, etwa als Bürge oder mit einem Wechsel (RS0112372). -/
  | eigenesVersprechen
  /-- Haftung für Sozialversicherungsbeiträge nach § 67 ASVG. -/
  | beitraege
  /-- Schadenersatz wegen eines Fehlers als Geschäftsführer. -/
  | geschaeftsfuehrung
  deriving DecidableEq, Repr

/-- §§ 164 Abs 2, 164a: Wirkt der Plan der Gesellschaft auch für ihn? `planAnders`: Der Plan nimmt ihn aus. `ausgeschieden`: Er war schon vorher aus der Gesellschaft ausgeschieden; dann zählt nicht, was der Plan zu seinem Nachteil anders bestimmt. Das gilt auch, wenn jemand das Unternehmen der Gesellschaft ohne Liquidation übernommen hat und jetzt selbst den Plan schließt.
    * @key p164/abs2
    * @key p164a/t1/satz1
    * @key p164a/t1/satz2 -/
def planWirktFuer (planAnders ausgeschieden : Bool) : Haftungsgrund → Wertung
  | .stellung => Wertung.ofBool (ausgeschieden || !planAnders)
  | .eigenesVersprechen | .beitraege => .nein
  | .geschaeftsfuehrung => .offen

/-- Nur die Haftung aus der Stellung als Gesellschafter fällt sicher unter den Plan. -/
theorem io_plan_gesellschafter_grund : planWirktFuer false false .stellung = .ja ∧ planWirktFuer true false .stellung = .nein ∧ planWirktFuer false false .eigenesVersprechen = .nein ∧ planWirktFuer false false .beitraege = .nein ∧ planWirktFuer false false .geschaeftsfuehrung = .offen := by
  decide

/-- § 164 Abs 2 mit 3 Ob 32/09s: Was der Gläubiger vom Gesellschafter noch verlangen kann, in Cent, solange der Plan nicht in Verzug gerät. `rechtskraeftig`: Die Bestätigung ist rechtskräftig. `gezahlt`: was er von der Gesellschaft oder vom Gesellschafter schon bekommen hat. `wirkt`: Der Plan wirkt für ihn (`planWirktFuer`). `none`: offen.
    * @key p164/abs2 -/
def haftungCent (forderung promille gezahlt : Nat) (rechtskraeftig : Bool) (wirkt : Wertung) : Option Nat :=
  if !rechtskraeftig then some (forderung - gezahlt) else match wirkt with
  | .ja => some (vomMithaftendenCent forderung promille gezahlt (.gesellschafter false false))
  | .nein => some (vomMithaftendenCent forderung promille gezahlt (.gesellschafter true false))
  | .offen => none

/-- Die OG schuldet 50.000 Euro, Quote 20 %: Vor der Rechtskraft haftet der Gesellschafter für 50.000 Euro, danach für 10.000, nach Zahlung der Quote für nichts. Als Bürge haftet er dann noch für 40.000. -/
theorem io_plan_gesellschafter_haftung :
    haftungCent 5000000 200 0 false .ja = some 5000000 ∧ haftungCent 5000000 200 0 true .ja = some 1000000 ∧ haftungCent 5000000 200 1000000 true .ja = some 0 ∧ haftungCent 5000000 200 1000000 true .nein = some 4000000 ∧ haftungCent 5000000 200 1000000 false .ja = some 4000000 ∧ haftungCent 5000000 200 0 true .offen = none ∧ haftungCent 5000000 200 0 false .offen = some 5000000 := by
  decide

/-- Der Ausgeschiedene ist besser geschützt als der verbliebene Gesellschafter. -/
theorem io_plan_gesellschafter_ausgeschieden : planWirktFuer true true .stellung = .ja ∧ planWirktFuer true false .stellung = .nein ∧ planWirktFuer false true .stellung = .ja ∧ planWirktFuer true true .eigenesVersprechen = .nein ∧ planWirktFuer true true .geschaeftsfuehrung = .offen := by
  decide

/-! ## Plan des Gesellschafters (§ 165) -/

/-- § 165 Abs 1: Nur der Gesellschafter ist insolvent und hat einen Plan. Der Gesellschaftsgläubiger bekommt von ihm die Quote dieses Plans. 50.000 Euro, sein Plan bietet 25 %: 12.500 Euro, für den Rest haftet nur noch die Gesellschaft.
    * @key p165/abs1 -/
theorem io_plan_gesellschafter_privat : quoteCent 5000000 250 = 1250000 := by
  decide

/-- § 165 Abs 2 mit § 57: Beide sind insolvent, und der Gesellschafter hat einen Plan. Was der Gesellschaftsgläubiger aus seinem Plan bekommt, in Cent. `ausGesellschaft`: was er aus der Insolvenz der Gesellschaft bekommen hat. `planGesellschaft`: Quote eines Plans der Gesellschaft in Promille; dann kann er vom Gesellschafter höchstens den unbezahlten Teil dieser Quote verlangen (RS0065321). `none`: § 57 gilt nicht. Haftet der Gesellschafter aus einem eigenen Versprechen, ist § 18 anzuwenden (17 Ob 2/26g).
    * @key p165/abs2 -/
def beideInsolventCent (forderung ausGesellschaft : Nat) (planGesellschaft : Option Nat) (promille : Nat) : Option Nat :=
  (gegenGesellschafter true forderung ausGesellschaft (planGesellschaft.map fun p => quoteCent forderung p - ausGesellschaft)).map fun ausfall => quoteCent ausfall promille

/-- 50.000 Euro, aus der Gesellschaft kamen 10.000: Vom Ausfall von 40.000 Euro gibt es 25 %, also 10.000. Hatte die Gesellschaft einen Plan mit 20 % und hat ihn erfüllt, gibt es nichts mehr. Hat sie davon nur 4.000 bezahlt, gibt es 25 % von 6.000 Euro. -/
theorem io_plan_gesellschafter_beide : beideInsolventCent 5000000 1000000 none 250 = some 1000000 ∧ beideInsolventCent 5000000 1000000 (some 200) 250 = some 0 ∧ beideInsolventCent 5000000 400000 (some 200) 250 = some 150000 := by
  decide

end AustrianLawLean.IO.SanierungsplanGesellschafter
