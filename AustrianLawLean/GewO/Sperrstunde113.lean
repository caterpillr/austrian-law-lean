import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Sperrstunde und Aufsperrstunde (§ 113 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 113 (`NOR40194285`).

Zitate:
* **§ 113 GewO 1994:**
  * § 113 Abs 1 Satz 1: „Der Landeshauptmann hat den Zeitpunkt, zu dem gastgewerbliche Betriebe geschlossen werden müssen (Sperrstunde), und den Zeitpunkt, zu dem sie geöffnet werden dürfen (Aufsperrstunde), für die einzelnen Betriebsarten der Gastgewerbe durch Verordnung festzulegen; er hat hiebei auf die Bedürfnisse der ortsansässigen Bevölkerung und der Touristen Bedacht zu nehmen und erforderlichenfalls von der Festlegung einer Sperrzeit abzusehen.“
  * § 113 Abs 1 Satz 2: „Bei den in Bahnhöfen, auf Flugplätzen und an Schiffslandeplätzen gelegenen Gastgewerbebetrieben hat der Landeshauptmann insbesondere den Verpflegungsbedarf der Reisenden zu berücksichtigen; zu dieser Frage sind auch die in Betracht kommenden Verkehrsunternehmen zu hören.“
  * § 113 Abs 2 Satz 1: „Der Landeshauptmann kann zum Schutz der Wohnbevölkerung vor in ihrem Wohnbereich auftretendem störendem Lärm für in Vereinslokalen ausgeübte gastgewerbliche Tätigkeiten eine von Abs. 1 abweichende frühere Sperrstunde mit Verordnung festlegen, ohne dass auf die Betriebsart Bedacht zu nehmen ist.“
  * § 113 Abs 2 Satz 2: „Dies gilt nicht für Lokale, die das typische Erscheinungsbild eines Gastgewerbes aufweisen.“
  * § 113 Abs 2 Satz 3: „Jedenfalls muss die Ausübung dieser Tätigkeiten bis 20 Uhr gestattet sein.“
  * § 113 Abs 3 Satz 1: „Die Gemeinde kann unter Bedachtnahme auf die sonstigen öffentlichen Interessen für einzelne Gastgewerbebetriebe eine frühere Aufsperrstunde oder eine spätere Sperrstunde, gegebenenfalls mit den durch den Anlass bestimmten Beschränkungen, bewilligen.“
  * § 113 Abs 3 Satz 2: „Eine solche Bewilligung ist nicht zu erteilen, wenn die Nachbarschaft wiederholt durch ein nicht strafbares Verhalten von Gästen vor der Betriebsanlage des Gastgewerbebetriebes unzumutbar belästigt oder der Gastgewerbetreibende wegen Überschreitung der Sperrstunde oder der Aufsperrstunde wiederholt rechtskräftig bestraft worden ist.“
  * § 113 Abs 3 Satz 3: „In Gebieten von Gemeinden, für die Landespolizeidirektionen zugleich Sicherheitsbehörde erster Instanz sind, haben die Gemeinden diese Behörden vor Erteilung der Bewilligung zu hören.“
  * § 113 Abs 4 Satz 1: „Die Gemeinde hat diese Bewilligung zu widerrufen, wenn sicherheitspolizeiliche Bedenken bestehen, die Nachbarschaft wiederholt durch ein nicht strafbares Verhalten von Gästen vor der Betriebsanlage des Gastgewerbebetriebes unzumutbar belästigt oder der Gastgewerbetreibende wegen Überschreitung der Sperrstunde oder der Aufsperrstunde wiederholt rechtskräftig bestraft worden ist.“
  * § 113 Abs 4 Satz 2: „In Gebieten von Gemeinden, für die Landespolizeidirektionen zugleich Sicherheitsbehörde erster Instanz sind, haben die Gemeinden diese Behörden vor einer Entscheidung zu hören.“
  * § 113 Abs 5 Satz 1: „Wenn die Nachbarschaft wiederholt durch ein nicht strafbares Verhalten von Gästen vor der Betriebsanlage des Gastgewerbebetriebes unzumutbar belästigt wurde oder wenn sicherheitspolizeiliche Bedenken bestehen, kann die Gemeinde eine spätere Aufsperrstunde oder eine frühere Sperrstunde vorschreiben.“
  * § 113 Abs 5 Satz 2: „Vor der Beurteilung, ob eine unzumutbare Belästigung im Sinne des ersten Satzes vorliegt, ist Beweis durch Sachverständige aufzunehmen.“
  * § 113 Abs 5 Satz 3: „Diese Vorschreibung ist zu widerrufen, wenn angenommen werden kann, dass der für die Vorschreibung maßgebende Grund nicht mehr gegeben sein wird.“
  * § 113 Abs 5 Satz 4: „In Gebieten von Gemeinden, für die Landespolizeidirektionen zugleich Sicherheitsbehörde erster Instanz sind, haben die Gemeinden vor einer Entscheidung diese Behörden zu hören.“
  * § 113 Abs 5 Satz 5: „Nachbarn, die eine Verkürzung der Betriebszeit des Gastgewerbebetriebes bei der Gemeinde angeregt haben, sind Beteiligte im Sinne des Allgemeinen Verwaltungsverfahrensgesetzes 1991.“
  * § 113 Abs 6 Satz 1: „Die Sperrstunde und die Aufsperrstunde dürfen in Verordnungen und Bescheiden gemäß den vorstehenden Absätzen nur einheitlich für den gesamten Gastgewerbebetrieb mit allen seinen Betriebsräumen und allfälligen sonstigen Betriebsflächen festgelegt werden.“
  * § 113 Abs 6 Satz 2: „Dies gilt nicht für Gastgärten.“
  * § 113 Abs 7 Satz 1: „Die Gastgewerbetreibenden haben die Betriebsräume und die allfälligen sonstigen Betriebsflächen, ausgenommen die der Beherbergung dienenden, während der festgelegten Sperrzeiten geschlossen zu halten.“
  * § 113 Abs 7 Satz 2: „Während dieser Zeit dürfen sie Gästen weder den Zutritt zu diesen Räumen und zu diesen Flächen noch dort ein weiteres Verweilen gestatten und die Gäste auch nicht in anderen Räumen oder auf anderen sonstigen Flächen gegen Entgelt bewirten.“
  * § 113 Abs 7 Satz 3: „Die Gastgewerbetreibenden haben die Gäste rechtzeitig auf den Eintritt der Sperrstunde aufmerksam zu machen; sie haben den Betrieb spätestens zur Sperrstunde zu verlassen.“
  * § 113 Abs 7 Satz 4: „In Beherbergungsbetrieben ist die Verabreichung von Speisen und Getränken an Beherbergungsgäste auch während der vorgeschriebenen Sperrzeiten gestattet.“
  * § 113 Abs 8: „Abs. 1 bis 7 sind auf die unter § 111 Abs. 2 Z 1 und 6 fallenden Tätigkeiten nicht anzuwenden. Abs. 6 ist auf die unter § 111 Abs. 2 Z 2 bis 5 fallenden Tätigkeiten nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 113‘ 65 Treffer (mit ‚Belästigung‘ 8), VfGH 1 Treffer (V62/95, zu einer Tarifverordnung der Rauchfangkehrer, nicht zur Sperrstunde). Nicht alle Volltexte gelesen.

* **VwGH 2004/04/0137** (Rechtssätze, 20. Dezember 2005): ‚Unzumutbare Belästigung‘ bedeutet im Wesentlichen dasselbe wie bei Betriebsanlagen; maßgeblich sind die örtlichen Verhältnisse und das wiederholte Verhalten: ECLI:AT:VWGH:2005:2004040137.X03.
* **VwGH Ra 2018/04/0089** (Rechtssatz, 22. März 2019): Der Sachverständige ist nur zur Beurteilung der Belästigung beizuziehen, nicht für sicherheitspolizeiliche Bedenken: ECLI:AT:VWGH:2019:RA2018040089.L07.
* **VwGH Ro 2014/04/0005** (Rechtssatz, 29. April 2014): Sperrzeiten sind Ausübungsvorschriften des Gastgewerbes, unabhängig vom Betriebsanlagenrecht: ECLI:AT:VWGH:2014:RO2014040005.J01.
* **VwGH Ra 2022/04/0164** (Rechtssatz, 3. Juli 2024, zum früheren § 152 Abs 3, heute § 113 Abs 7): ECLI:AT:VWGH:2024:RA2022040164.L01 Die Sperrzeit ist schon nicht eingehalten: »liegt bereits dann vor, wenn den Gästen lediglich ein weiteres Verweilen gestattet wird«. Als Gast genügt, wer den Betrieb in Anspruch nimmt, auch nur durch Aufenthalt.
* **VwGH 2006/04/0174** (Rechtssatz, 26. November 2010): Die Rechtsprechung zu § 113 Abs 7 wird auf die Betriebszeiten der Gastgärten nach dem damaligen § 112 Abs 3 übertragen: ECLI:AT:VWGH:2010:2006040174.X01 »ein Nicht-Einhalten dieser Bestimmung bereits dann vor, wenn den Gästen lediglich ein weiteres Verweilen gestattet wird«.

## Befunde

* **Bei Lärm kann die Gemeinde ein einzelnes Lokal früher zusperren lassen (`bewilligung_widerruf_vorschreibung`).** Dafür braucht es wiederholte unzumutbare Belästigung (dann mit Sachverständigen) oder sicherheitspolizeiliche Bedenken. ‚Sperrstunde‘ ist der Zeitpunkt, zu dem der Betrieb schließen muss.
* **Eine spätere Sperrstunde gibt es nicht bei wiederholter Belästigung oder Bestrafung (`bewilligung_widerruf_vorschreibung`).**
* **Die Verordnung darf für ein Vereinslokal keine Sperrstunde vor 20 Uhr vorschreiben (`vereinslokal_bis_20_uhr`).**
* **Während der Sperrzeit dürfen in Beherbergungsbetrieben nur die Beherbergungsgäste bewirtet werden (`sperrzeit_hausgaeste`).**

## Annahmen

* Die Sperrzeiten selbst setzen die Verordnungen der Länder fest; sie sind nicht modelliert. Die Uhrzeit ist Eingabe (Minuten seit Mitternacht des Öffnungstages).
* ‚Unzumutbar‘, sicherheitspolizeiliche Bedenken und die Lärmstörung sind Wertungen; die Gemeinde hat bei Bewilligung und Vorschreibung Ermessen (‚kann‘).
* Der Wortlaut des § 113 Abs 7 Satz 3 lautet ‚sie haben den Betrieb spätestens zur Sperrstunde zu verlassen‘; das Modell bezieht ‚sie‘ auf die Gäste.
* Für Tätigkeiten nach § 111 Abs 2 Z 1 und 6 gelten Abs 1 bis 7 nicht, für Z 2 bis 5 Abs 6 nicht (Abs 8). `waehrendSperrzeit` und die Pflichten des
  Satzes 3 haben die Art der Tätigkeit als Eingabe; die Funktionen zu Abs 1 bis 6 setzen voraus, dass der Absatz anwendbar ist (`absatzAnwendbar`).

## Nicht modelliert

* @nicht-modelliert 10007517/p113/abs1/satz2: Berücksichtigungsgebot für den Landeshauptmann bei Bahnhofs-, Flughafen- und Anlegestellenbetrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 113 GewO | `vereinslokal_bis_20_uhr`, `bewilligung_widerruf_vorschreibung`, `sperrzeit_hausgaeste`

namespace AustrianLawLean.GewO.Sperrstunde113

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung113 : Datum := ⟨2017, 7, 18⟩

/-- Wer über die Sperrzeit entscheidet. -/
inductive Organ where
  | landeshauptmann
  | gemeinde
  deriving DecidableEq, Repr

inductive Massnahme113 where
  /-- Festlegung nach Betriebsarten durch Verordnung. -/
  | verordnungBetriebsarten
  /-- Frühere Sperrstunde für Vereinslokale durch Verordnung. -/
  | verordnungVereinslokale
  /-- Spätere Sperrstunde oder frühere Aufsperrstunde für einen einzelnen Betrieb. -/
  | bewilligungEinzelbetrieb
  /-- Widerruf dieser Bewilligung. -/
  | widerrufBewilligung
  /-- Frühere Sperrstunde oder spätere Aufsperrstunde für einen einzelnen Betrieb. -/
  | vorschreibungEinschraenkung
  deriving DecidableEq, Repr

/-- **§ 113 Abs 1 bis 5:** Wer handelt. Landeshauptmann für die Verordnungen, die Gemeinde für Einzelbetriebe.

    @key 10007517/p113/abs1/satz1
    @key 10007517/p113/abs2/satz1 -/
def zustaendig (tag : Datum) (m : Massnahme113) : Option Organ :=
  seit fassung113 tag (match m with
    | .verordnungBetriebsarten => .landeshauptmann
    | .verordnungVereinslokale => .landeshauptmann
    | _ => .gemeinde)

/-- **§ 113 Abs 2:** Darf die Verordnung für ein Vereinslokal eine frühere Sperrstunde vorsehen, und bis wann muss die Tätigkeit mindestens gestattet
    sein? Zeiten in Minuten seit Mitternacht des Öffnungstages (20 Uhr = 1200; nach Mitternacht über 1440). Die Verordnung darf nicht gelten für Lokale
    mit dem typischen Erscheinungsbild eines Gastgewerbes; sie dient dem Schutz vor störendem Lärm im Wohnbereich. Sie muss früher sein als die nach
    Abs 1 festgelegte Sperrstunde (`sperrstundeNachAbs1Minute`) und darf nicht vor 20 Uhr liegen.

    @key 10007517/p113/abs2/satz2
    @key 10007517/p113/abs2/satz3 -/
def vereinslokalVerordnungZulaessig (tag : Datum) (vereinslokal typischesGastgewerbeBild stoerenderLaermImWohnbereich : Wertung)
    (sperrstundeMinute sperrstundeNachAbs1Minute : Nat) : Option Wertung :=
  seit fassung113 tag (
    Wertung.und vereinslokal (Wertung.und (Wertung.nicht typischesGastgewerbeBild)
      (Wertung.und stoerenderLaermImWohnbereich
        (Wertung.ofBool (decide (1200 ≤ sperrstundeMinute ∧ sperrstundeMinute < sperrstundeNachAbs1Minute))))))

/-- Was gegen den Betrieb vorliegt. -/
structure Stoerungen where
  /-- Wiederholte unzumutbare Belästigung der Nachbarschaft durch nicht strafbares Verhalten der Gäste vor der Betriebsanlage. -/
  wiederholteBelaestigung : Wertung
  /-- Wiederholte rechtskräftige Bestrafung wegen Überschreitung der Sperr- oder Aufsperrstunde. -/
  wiederholtBestraft : Bool
  sicherheitspolizeilicheBedenken : Wertung
  deriving Repr

/-- **§ 113 Abs 3 Satz 2:** Bei wiederholter Belästigung oder wiederholter Bestrafung ist die Bewilligung nicht zu erteilen. Sonst ‚kann‘ die Gemeinde
    (Ermessen): Der Satz verlangt die Bewilligung nicht.

    @key 10007517/p113/abs3/satz1
    @key 10007517/p113/abs3/satz2 -/
def bewilligungAusgeschlossen (tag : Datum) (s : Stoerungen) : Option Wertung :=
  seit fassung113 tag (Wertung.oder s.wiederholteBelaestigung (Wertung.ofBool s.wiederholtBestraft))

/-- **§ 113 Abs 4 Satz 1:** Die Gemeinde hat die Bewilligung zu widerrufen bei Bedenken, wiederholter Belästigung oder wiederholter Bestrafung.

    @key 10007517/p113/abs4/satz1 -/
def widerrufPflicht (tag : Datum) (s : Stoerungen) : Option Wertung :=
  seit fassung113 tag (Wertung.oder s.sicherheitspolizeilicheBedenken
    (Wertung.oder s.wiederholteBelaestigung (Wertung.ofBool s.wiederholtBestraft)))

/-- **§ 113 Abs 5 Satz 1 und 2:** Darf die Gemeinde eine frühere Sperrstunde oder spätere Aufsperrstunde vorschreiben? Wiederholte unzumutbare
    Belästigung oder sicherheitspolizeiliche Bedenken; vor der Beurteilung der Belästigung ist Sachverständigenbeweis aufzunehmen. Ohne diesen Beweis
    trägt die Belästigung die Vorschreibung nicht (die Bedenken schon). Die Gemeinde ‚kann‘, ein Muss folgt nicht.

    @key 10007517/p113/abs5/satz1
    @key 10007517/p113/abs5/satz2 -/
def vorschreibungZulaessig (tag : Datum) (s : Stoerungen) (sachverstaendigenbeweis : Bool) : Option Wertung :=
  seit fassung113 tag (Wertung.oder s.sicherheitspolizeilicheBedenken
    (Wertung.und s.wiederholteBelaestigung (Wertung.ofBool sachverstaendigenbeweis)))

/-- **§ 113 Abs 5 Satz 3:** Die Vorschreibung ist zu widerrufen, wenn angenommen werden kann, dass ihr Grund nicht mehr gegeben sein wird.

    @key 10007517/p113/abs5/satz3 -/
def vorschreibungZuWiderrufen (tag : Datum) (vorschreibungBesteht : Bool) (grundWirdWegfallen : Wertung) : Option Wertung :=
  seit fassung113 tag (Wertung.und (Wertung.ofBool vorschreibungBesteht) grundWirdWegfallen)

/-- **§ 113 Abs 5 Satz 5:** Nachbarn, die die Verkürzung angeregt haben, sind Beteiligte (nicht Parteien).

    @key 10007517/p113/abs5/satz5 -/
def nachbarBeteiligte (tag : Datum) (nachbar hatVerkuerzungAngeregt : Bool) : Option Bool :=
  seit fassung113 tag (nachbar && hatVerkuerzungAngeregt)

/-- **§ 113 Abs 3 Satz 3, Abs 4 Satz 2 und Abs 5 Satz 4:** Muss die Gemeinde die Landespolizeidirektion hören? Vor Bewilligung, Widerruf und
    Vorschreibung, in Gemeinden, in denen die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist.

    @key 10007517/p113/abs3/satz3
    @key 10007517/p113/abs4/satz2
    @key 10007517/p113/abs5/satz4 -/
def polizeiZuHoeren (tag : Datum) (m : Massnahme113) (lpdIstSicherheitsbehoerde : Bool) : Option Bool :=
  seit fassung113 tag (match m with
    | .verordnungBetriebsarten => false
    | .verordnungVereinslokale => false
    | _ => lpdIstSicherheitsbehoerde)

/-- Wofür eine eigene Zeit festgelegt werden soll. -/
inductive Betriebsteil where
  | gesamterBetrieb
  | einzelnerRaumOderFlaeche
  | gastgarten
  deriving DecidableEq, Repr

/-- **§ 113 Abs 6:** Darf die Zeit nur für diesen Teil festgelegt werden? Verordnungen und Bescheide gelten einheitlich für den ganzen Betrieb; nur
    Gastgärten dürfen abweichen.

    @key 10007517/p113/abs6/satz1
    @key 10007517/p113/abs6/satz2 -/
def eigeneZeitZulaessig (tag : Datum) (t : Betriebsteil) : Option Bool :=
  seit fassung113 tag (match t with
    | .gesamterBetrieb => true
    | .gastgarten => true
    | .einzelnerRaumOderFlaeche => false)

/-- Die Tätigkeit im Sinne des § 113 Abs 8. -/
inductive Abs8Art where
  | z1
  | z2bis5
  | z6
  | andere
  deriving DecidableEq, Repr

/-- Gelten Abs 1 bis 7 für diese Tätigkeit nicht (Z 1 und 6)? -/
def Abs8Art.ausgenommen : Abs8Art → Bool
  | .z1 => true
  | .z6 => true
  | _ => false

/-- Die Pflichten während der Sperrzeit (Abs 7). -/
inductive Sperrzeitverhalten where
  | raeumeOffenhalten (dientDerBeherbergung : Bool)
  | gaestenZutrittOderVerweilenGestatten (dientDerBeherbergung : Bool)
  | gegenEntgeltAndernortsBewirten (beherbergungsbetrieb beherbergungsgast : Bool)
  | beherbergungsgaesteBewirten (beherbergungsbetrieb : Bool)
  deriving DecidableEq, Repr

inductive Erlaubnis113 where
  | verboten
  | gestattet
  /-- Die Sätze regeln diesen Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 113 Abs 7 und 8:** Was während der Sperrzeit verboten ist. Die Räume, die der Beherbergung dienen, sind ausgenommen; Beherbergungsgäste in
    Beherbergungsbetrieben dürfen auch während der Sperrzeit bewirtet werden (Satz 4). Für Z 1 und 6 des § 111 Abs 2 gilt Abs 7 nicht.

    @key 10007517/p113/abs7/satz1
    @key 10007517/p113/abs7/satz2
    @key 10007517/p113/abs7/satz4 -/
def waehrendSperrzeit (tag : Datum) (art : Abs8Art) (v : Sperrzeitverhalten) : Option Erlaubnis113 :=
  seit fassung113 tag (
    if art.ausgenommen then .nichtGeregelt
    else match v with
      | .raeumeOffenhalten b => if b then .nichtGeregelt else .verboten
      | .gaestenZutrittOderVerweilenGestatten b => if b then .nichtGeregelt else .verboten
      | .gegenEntgeltAndernortsBewirten b g => if b && g then .gestattet else .verboten
      | .beherbergungsgaesteBewirten b => if b then .gestattet else .nichtGeregelt)

/-- Stand einer Pflicht aus § 113 Abs 7 Satz 3. -/
inductive Pflichtstand113 where
  | erfuellt
  | verletzt
  | offen
  /-- Abs 7 ist nach Abs 8 nicht anzuwenden. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- **§ 113 Abs 7 Satz 3 zweiter Halbsatz:** Pflicht der Gäste, den Betrieb spätestens zur Sperrstunde zu verlassen (Zeiten in Minuten seit
    Mitternacht des Öffnungstages).

    @key 10007517/p113/abs7/satz3 -/
def gastVerlaesstRechtzeitig (tag : Datum) (art : Abs8Art) (verlassenMinute sperrstundeMinute : Nat) : Option Pflichtstand113 :=
  seit fassung113 tag (
    if art.ausgenommen then .nichtAnwendbar
    else if verlassenMinute ≤ sperrstundeMinute then .erfuellt else .verletzt)

/-- **§ 113 Abs 7 Satz 3 erster Halbsatz:** Pflicht der Gastgewerbetreibenden, rechtzeitig auf die Sperrstunde aufmerksam zu machen. Wann es
    rechtzeitig ist, ist eine Wertung.

    @key 10007517/p113/abs7/satz3 -/
def wirtMachtAufmerksam (tag : Datum) (art : Abs8Art) (aufmerksamGemacht : Bool) (rechtzeitig : Wertung) : Option Pflichtstand113 :=
  seit fassung113 tag (
    if art.ausgenommen then .nichtAnwendbar
    else if !aufmerksamGemacht then .verletzt
    else match rechtzeitig with | .ja => .erfuellt | .nein => .verletzt | .offen => .offen)

/-- **§ 113 Abs 8:** Welche Absätze gelten? Für Z 1 und 6 keiner; für Z 2 bis 5 alle außer Abs 6.

    @key 10007517/p113/abs8 -/
def absatzAnwendbar (tag : Datum) (art : Abs8Art) (absatz : Nat) : Option Bool :=
  if 1 ≤ absatz ∧ absatz ≤ 7 then
    seit fassung113 tag (match art with
      | .z1 => false
      | .z6 => false
      | .z2bis5 => decide (absatz ≠ 6)
      | .andere => true)
  else none

/-! ## Sätze -/

theorem verordnung_landeshauptmann_einzelbetrieb_gemeinde :
    zustaendig ⟨2026, 12, 25⟩ .verordnungBetriebsarten = some .landeshauptmann ∧
    zustaendig ⟨2026, 12, 25⟩ .verordnungVereinslokale = some .landeshauptmann ∧
    zustaendig ⟨2026, 12, 25⟩ .bewilligungEinzelbetrieb = some .gemeinde ∧
    zustaendig ⟨2026, 12, 25⟩ .vorschreibungEinschraenkung = some .gemeinde ∧
    zustaendig ⟨2017, 7, 17⟩ .bewilligungEinzelbetrieb = none := by decide

theorem vereinslokal_bis_20_uhr :
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .nein .ja 1200 1320 = some .ja ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .nein .ja 1199 1320 = some .nein ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .nein .ja 1319 1320 = some .ja ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .nein .ja 1320 1320 = some .nein ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .ja .ja 1260 1320 = some .nein ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .nein .nein .ja 1260 1320 = some .nein ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .ja .nein .nein 1260 1320 = some .nein ∧
    vereinslokalVerordnungZulaessig ⟨2026, 12, 25⟩ .offen .nein .ja 1260 1320 = some .offen := by decide

theorem bewilligung_widerruf_vorschreibung :
    bewilligungAusgeschlossen ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ = some .ja ∧
    bewilligungAusgeschlossen ⟨2026, 12, 25⟩ ⟨.nein, true, .nein⟩ = some .ja ∧
    bewilligungAusgeschlossen ⟨2026, 12, 25⟩ ⟨.nein, false, .ja⟩ = some .nein ∧
    widerrufPflicht ⟨2026, 12, 25⟩ ⟨.nein, false, .ja⟩ = some .ja ∧
    widerrufPflicht ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ = some .ja ∧
    widerrufPflicht ⟨2026, 12, 25⟩ ⟨.nein, true, .nein⟩ = some .ja ∧
    widerrufPflicht ⟨2026, 12, 25⟩ ⟨.nein, false, .nein⟩ = some .nein ∧
    vorschreibungZulaessig ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ false = some .nein ∧
    vorschreibungZulaessig ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ true = some .ja ∧
    vorschreibungZulaessig ⟨2026, 12, 25⟩ ⟨.nein, false, .ja⟩ false = some .ja ∧
    vorschreibungZuWiderrufen ⟨2026, 12, 25⟩ true .ja = some .ja ∧ vorschreibungZuWiderrufen ⟨2026, 12, 25⟩ false .ja = some .nein ∧
    nachbarBeteiligte ⟨2026, 12, 25⟩ true true = some true ∧ nachbarBeteiligte ⟨2026, 12, 25⟩ true false = some false ∧
    nachbarBeteiligte ⟨2026, 12, 25⟩ false true = some false := by decide

theorem polizei_und_betriebsteile :
    polizeiZuHoeren ⟨2026, 12, 25⟩ .bewilligungEinzelbetrieb true = some true ∧
    polizeiZuHoeren ⟨2026, 12, 25⟩ .widerrufBewilligung false = some false ∧
    polizeiZuHoeren ⟨2026, 12, 25⟩ .verordnungBetriebsarten true = some false ∧
    polizeiZuHoeren ⟨2026, 12, 25⟩ .verordnungVereinslokale true = some false ∧
    eigeneZeitZulaessig ⟨2026, 12, 25⟩ .gastgarten = some true ∧
    eigeneZeitZulaessig ⟨2026, 12, 25⟩ .gesamterBetrieb = some true ∧
    eigeneZeitZulaessig ⟨2026, 12, 25⟩ .einzelnerRaumOderFlaeche = some false := by decide

/-- Nach der Sperrstunde bleibt nur die Beherbergung. -/
theorem sperrzeit_hausgaeste :
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.raeumeOffenhalten false) = some .verboten ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.raeumeOffenhalten true) = some .nichtGeregelt ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .z2bis5 (.gaestenZutrittOderVerweilenGestatten false) = some .verboten ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.gaestenZutrittOderVerweilenGestatten true) = some .nichtGeregelt ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.gegenEntgeltAndernortsBewirten true true) = some .gestattet ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.gegenEntgeltAndernortsBewirten true false) = some .verboten ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.gegenEntgeltAndernortsBewirten false true) = some .verboten ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.beherbergungsgaesteBewirten true) = some .gestattet ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .andere (.beherbergungsgaesteBewirten false) = some .nichtGeregelt ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .z1 (.raeumeOffenhalten false) = some .nichtGeregelt ∧
    waehrendSperrzeit ⟨2026, 12, 25⟩ .z6 (.gegenEntgeltAndernortsBewirten false false) = some .nichtGeregelt := by decide

theorem sperrstunde_pflichten_gast_und_wirt :
    gastVerlaesstRechtzeitig ⟨2026, 12, 25⟩ .andere 1320 1320 = some .erfuellt ∧
    gastVerlaesstRechtzeitig ⟨2026, 12, 25⟩ .andere 1321 1320 = some .verletzt ∧
    gastVerlaesstRechtzeitig ⟨2026, 12, 25⟩ .z1 1321 1320 = some .nichtAnwendbar ∧
    gastVerlaesstRechtzeitig ⟨2026, 12, 25⟩ .z2bis5 1321 1320 = some .verletzt ∧
    wirtMachtAufmerksam ⟨2026, 12, 25⟩ .andere true .ja = some .erfuellt ∧
    wirtMachtAufmerksam ⟨2026, 12, 25⟩ .andere true .nein = some .verletzt ∧
    wirtMachtAufmerksam ⟨2026, 12, 25⟩ .andere true .offen = some .offen ∧
    wirtMachtAufmerksam ⟨2026, 12, 25⟩ .andere false .ja = some .verletzt ∧
    wirtMachtAufmerksam ⟨2026, 12, 25⟩ .z6 false .nein = some .nichtAnwendbar := by decide

theorem absatz_8_ausnahmen :
    absatzAnwendbar ⟨2026, 12, 25⟩ .z1 1 = some false ∧ absatzAnwendbar ⟨2026, 12, 25⟩ .z6 7 = some false ∧
    absatzAnwendbar ⟨2026, 12, 25⟩ .z2bis5 6 = some false ∧ absatzAnwendbar ⟨2026, 12, 25⟩ .z2bis5 7 = some true ∧
    absatzAnwendbar ⟨2026, 12, 25⟩ .andere 6 = some true ∧ absatzAnwendbar ⟨2026, 12, 25⟩ .andere 8 = none ∧
    absatzAnwendbar ⟨2026, 12, 25⟩ .andere 0 = none := by decide

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem sperrstunde_fassungsgrenzen_gewo5 :
    (zustaendig ⟨2017, 7, 17⟩ .verordnungBetriebsarten).isSome = false ∧ (zustaendig ⟨2017, 7, 18⟩ .verordnungBetriebsarten).isSome = true ∧
    (vereinslokalVerordnungZulaessig ⟨2017, 7, 17⟩ .ja .nein .ja 1200 1320).isSome = false ∧ (vereinslokalVerordnungZulaessig ⟨2017, 7, 18⟩ .ja .nein .ja 1200 1320).isSome = true ∧
    (bewilligungAusgeschlossen ⟨2017, 7, 17⟩ ⟨.ja, false, .nein⟩).isSome = false ∧ (bewilligungAusgeschlossen ⟨2017, 7, 18⟩ ⟨.ja, false, .nein⟩).isSome = true ∧
    (widerrufPflicht ⟨2017, 7, 17⟩ ⟨.nein, false, .ja⟩).isSome = false ∧ (widerrufPflicht ⟨2017, 7, 18⟩ ⟨.nein, false, .ja⟩).isSome = true ∧
    (vorschreibungZulaessig ⟨2017, 7, 17⟩ ⟨.ja, false, .nein⟩ false).isSome = false ∧ (vorschreibungZulaessig ⟨2017, 7, 18⟩ ⟨.ja, false, .nein⟩ false).isSome = true ∧
    (vorschreibungZuWiderrufen ⟨2017, 7, 17⟩ true .ja).isSome = false ∧ (vorschreibungZuWiderrufen ⟨2017, 7, 18⟩ true .ja).isSome = true ∧
    (nachbarBeteiligte ⟨2017, 7, 17⟩ true true).isSome = false ∧ (nachbarBeteiligte ⟨2017, 7, 18⟩ true true).isSome = true ∧
    (polizeiZuHoeren ⟨2017, 7, 17⟩ .bewilligungEinzelbetrieb true).isSome = false ∧ (polizeiZuHoeren ⟨2017, 7, 18⟩ .bewilligungEinzelbetrieb true).isSome = true ∧
    (eigeneZeitZulaessig ⟨2017, 7, 17⟩ .gastgarten).isSome = false ∧ (eigeneZeitZulaessig ⟨2017, 7, 18⟩ .gastgarten).isSome = true ∧
    (waehrendSperrzeit ⟨2017, 7, 17⟩ .andere (.raeumeOffenhalten false)).isSome = false ∧ (waehrendSperrzeit ⟨2017, 7, 18⟩ .andere (.raeumeOffenhalten false)).isSome = true ∧
    (gastVerlaesstRechtzeitig ⟨2017, 7, 17⟩ .andere 1 2).isSome = false ∧ (gastVerlaesstRechtzeitig ⟨2017, 7, 18⟩ .andere 1 2).isSome = true ∧
    (wirtMachtAufmerksam ⟨2017, 7, 17⟩ .andere true .ja).isSome = false ∧ (wirtMachtAufmerksam ⟨2017, 7, 18⟩ .andere true .ja).isSome = true ∧
    (absatzAnwendbar ⟨2017, 7, 17⟩ .z1 1).isSome = false ∧ (absatzAnwendbar ⟨2017, 7, 18⟩ .z1 1).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Sperrstunde113
