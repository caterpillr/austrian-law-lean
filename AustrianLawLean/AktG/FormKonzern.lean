import AustrianLawLean.AktG.GruenderFirma
import AustrianLawLean.GmbHG.Konzern115
import AustrianLawLean.JN.Firmenbuchgericht
import AustrianLawLean.Grundlagen.Fristende

/-!
# Aktiengesellschaft: Formvorschriften, Werktag, zuständiges Gericht, Konzern (§§ 13 bis 15 AktG)

Das Modul erfasst die Unterzeichnung von Aktienurkunden, die Textform und die Schriftform über das Bankennetz, den Zugang elektronischer Erklärungen,
die Internetseite, den Samstag (§ 13), das zuständige Gericht (§ 14) und den Konzern (§ 15). Textform heißt: ein dauerhaft lesbarer Text, der die
Person nennt und das Ende der Erklärung erkennbar macht (etwa E-Mail mit Namen am Ende); Schriftform ist im Normalfall die eigenhändige Unterschrift.
Die Zuständigkeit ruft `JN.Firmenbuchgericht`, der Konzern `GmbHG.Konzern115` (§ 115 GmbHG hat denselben Wortlaut). Jede Funktion bekommt den Tag,
für den sie antworten soll, und gibt vor Beginn der gelesenen Fassung `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 13 (`NOR40130129`), § 14 (`NOR40109146`), § 15 (`NOR40109147`).

Zitate:
* **§ 13 AktG:**
  * § 13 Abs 1 Satz 1: „Zur Unterzeichnung von Aktienurkunden genügt eine vervielfältigte Unterschrift.“
  * § 13 Abs 1 Satz 2: „Die Gültigkeit der Unterzeichnung kann von der Beachtung einer besonderen Form abhängig gemacht werden.“
  * § 13 Abs 1 Satz 3: „Die Formvorschrift muss in der Urkunde enthalten sein.“
  * § 13 Abs 2: „Ist durch dieses Bundesgesetz für Erklärungen die Textform vorgeschrieben, so muss die Erklärung in einer Urkunde oder auf eine andere zur dauerhaften Wiedergabe in Schriftzeichen geeignete Weise abgegeben, die Person des Erklärenden genannt und der Abschluss der Erklärung durch Nachbildung der Namensunterschrift oder anders erkennbar gemacht werden.“
  * § 13 Abs 3: „Ist durch dieses Bundesgesetz für Erklärungen die Schriftform vorgeschrieben, so genügt eine Erklärung in Textform (Abs. 2), die über ein international verbreitetes, besonders gesichertes Kommunikationsnetz der Kreditinstitute übermittelt wird, dessen Teilnehmer eindeutig identifiziert werden können.“
  * § 13 Abs 4: „Steht nach diesem Bundesgesetz für Erklärungen an die Gesellschaft ein elektronischer Kommunikationsweg offen, so ist die Erklärung der Gesellschaft zugegangen, sobald sie im Machtbereich der Gesellschaft eingelangt ist.“
  * § 13 Abs 5 Satz 1: „Ist durch dieses Bundesgesetz vorgeschrieben, dass Informationen auf der Internetseite der Gesellschaft zugänglich gemacht werden, so müssen diese Informationen einfach auffindbar sein und gelesen sowie als Dokument gespeichert und ausgedruckt werden können.“
  * § 13 Abs 5 Satz 2: „Bei einer nicht börsenotierten Gesellschaft genügt es, wenn die Unterlagen nur für ihre Aktionäre zugänglich sind.“
  * § 13 Abs 6: „Der Samstag ist kein Werktag im Sinn dieses Bundesgesetzes.“
* **§ 14 AktG:**
  * § 14: „Über Angelegenheiten, die in diesem Bundesgesetz dem Gericht zugewiesen sind, verhandelt und entscheidet, sofern es sich nicht um bürgerliche Rechtsstreitigkeiten handelt, die dem Prozeßgericht zugewiesen sind, der für den Sitz der Gesellschaft zuständige, zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen.“
* **§ 15 AktG:**
  * § 15 Abs 1: „Sind rechtlich selbständige Unternehmen zu wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefaßt, so bilden sie einen Konzern; die einzelnen Unternehmen sind Konzernunternehmen.“
  * § 15 Abs 2: „Steht ein rechtlich selbständiges Unternehmen auf Grund von Beteiligungen oder sonst unmittelbar oder mittelbar unter dem beherrschenden Einfluß eines anderen Unternehmens, so gelten das herrschende und das abhängige Unternehmen zusammen als Konzern und einzeln als Konzernunternehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §13‘ zwei Treffer (beide zu einer früheren Fassung, nicht zur heutigen Textform), ‚AktG §14‘ drei, ‚AktG §15‘ zehn; `--gericht Vwgh` ‚AktG §15‘ 23 Rechtssätze.

* **VwGH 2008/15/0049** (`ECLI:AT:VWGH:2009:2008150049.X03`), zu § 15 Abs 1: »Mindesterfordernis für die Annahme einer (tatsächlich wahrgenommenen) "einheitlichen Leitung" ist, dass eine sich "auf Grundsätzliches beschränkende Koordinierung in den wichtigsten Fragen der Unternehmenspolitik" vorhanden ist.«
  Ob das zutrifft, ist im Modell die Wertung `einheitlicheLeitung`. Nach einem weiteren Rechtssatz derselben Entscheidung können auch mehrere Unternehmen zusammen die Konzernspitze bilden.

* **OGH RS0049295** (`ECLI:AT:OGH0002:1983:RS0049295`), zu § 15: »Der Konzern ist - gleichviel ob er auf vertraglicher Grundlage oder auf faktischen Zusammenschluss beruht - keine Gesellschaft, sondern zeigt bloß ein bestimmtes "Verbundenheitsverhältnis" zwischen Unternehmen an, die zu einer wirtschaftlichen Einheit zusammengefasst sind.«
  Der Konzern ist damit keine eigene Gesellschaft; `konzern15Abs1` und `konzern15Abs2` sagen nur, ob eine solche Verbindung besteht.
* **OGH RS0117538** (16Ok20/02, `ECLI:AT:OGH0002:2003:RS0117538`), zum Kartellrecht (§ 41 Abs 3 KartG iVm § 15 AktG): »Zwischen 100%igen Tochter- und Enkelgesellschaften und ihrer Muttergesellschaft ist jeweils von einem Konzern im Sinn der "Fiktion" des § 15 Abs 2 AktG iVm § 41 Abs 3 KartG auszugehen.«
  Die Aussage steht in einem anderen Gesetzeszusammenhang; das Modell lässt den beherrschenden Einfluss als Wertung.
* **OGH RS0127549** (`ECLI:AT:OGH0002:2012:RS0127549`), zu §§ 14 und 118 AktG: »Das Auskunftsbegehren eines Aktionärs gemäß § 118 AktG ist nicht mittels Leistungsklage, sondern im außerstreitigen Verfahren durchzusetzen.«
  § 14 weist solche Angelegenheiten dem Gericht im Verfahren außer Streitsachen zu (`gericht14`).

## Befunde

* **Textform braucht drei Dinge (`textform_drei`):** dauerhaft lesbar, Person genannt, Ende der Erklärung erkennbar. Fehlt eines, ist es keine Textform.
* **Textform kann die Schriftform ersetzen (`schriftform_ueber_bankennetz`):** aber nur über das besonders gesicherte Netz der Banken mit eindeutiger Teilnehmerkennung; eine gewöhnliche E-Mail genügt nicht durch diese Regel.
* **Zugang (`zugang_offener_weg`):** Ist ein elektronischer Weg zur Gesellschaft offen, ist die Erklärung mit dem Einlangen in ihrem Machtbereich zugegangen.
* **Samstag ist kein Werktag (`samstag_kein_werktag`):** Er zählt bei Fristen nach dem AktG nicht als Werktag; Sonn- und Feiertage auch nicht, der Karfreitag schon.
* **Gericht (`gericht14`):** Wo das AktG ‚das Gericht‘ nennt, ist es das Handelsgericht (Gerichtshof erster Instanz) am Sitz im Verfahren außer Streitsachen; Klagen, die dem Prozessgericht zugewiesen sind, bleiben ausgenommen.
* **Konzern (`konzern15_wie_gmbhg`):** Die einheitliche Leitung zu wirtschaftlichen Zwecken und der beherrschende Einfluss werden getrennt geprüft. § 189a UGB hat für die Rechnungslegung eigene Begriffe (Mutter- und Tochterunternehmen); sie sind hier nicht gemeint.

**Annahmen:** (1) Sonn- und Feiertage sind keine Werktage (allgemeiner Begriff; § 13 Abs 6 nennt nur den Samstag), der Karfreitag ist ein Werktag. (2) Die Werktagsprüfung rechnet nur mit dem übergebenen Kalender.

## Nicht modelliert

* Die früheren Fassungen der §§ 13 bis 15 (bis 31. Juli 2009 bzw. 31. Juli 2011).
* Ob bei einer börsennotierten Gesellschaft Unterlagen nur für Aktionäre zugänglich sein dürfen, sagt § 13 Abs 5 nicht.
* Die Ausdehnung des § 15 auf mittelbaren Einfluss über Ketten steht in `GmbHG.Konzern115.einflussUeberKette115`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 15 AktG, OGH RS0049295, RS0117538, RS0127549 | `textform_drei`, `samstag_kein_werktag`, `konzern15_wie_gmbhg`

namespace AustrianLawLean.AktG.FormKonzern

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009 fassung2011)

/-! ## Formvorschriften (§ 13) -/

/-- **§ 13 Abs 1:** Für Aktienurkunden genügt eine vervielfältigte Unterschrift; die Gültigkeit kann aber von einer besonderen Form abhängen, die in
    der Urkunde stehen muss. `formInUrkunde`: `none`, wenn in der Urkunde keine besondere Form steht (eine nur anderswo vorgesehene wirkt nicht), sonst
    ob sie beachtet wurde.
    * @key p13/abs1/satz1
    * @key p13/abs1/satz2
    * @key p13/abs1/satz3 -/
def aktienunterschrift13 (tag : Datum) (vervielfaeltigt : Bool) (formInUrkunde : Option Bool) : Option Ausgang :=
  seit fassung2011 tag (match formInUrkunde with
    | some false => .ausgeschlossen
    | _ => folgeWenn (Wertung.ofBool vervielfaeltigt))

/-- **§ 13 Abs 2:** Textform: dauerhaft zur Wiedergabe in Schriftzeichen geeignet, Person des Erklärenden genannt, Abschluss erkennbar. Alle drei.
    * @key p13/abs2 -/
def textform13 (tag : Datum) (dauerhaftLesbar personGenannt abschlussErkennbar : Bool) : Option Bool :=
  seit fassung2011 tag (dauerhaftLesbar && personGenannt && abschlussErkennbar)

/-- **§ 13 Abs 3:** Ist Schriftform vorgeschrieben, genügt Textform, die über ein international verbreitetes, besonders gesichertes Netz der
    Kreditinstitute mit eindeutig identifizierbaren Teilnehmern übermittelt wird. Sonst sagt Abs 3 nichts darüber, ob die Schriftform erfüllt ist.
    * @key p13/abs3 -/
def schriftformDurchTextform13 (tag : Datum) (textform gesichertesBankennetz : Bool) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn (Wertung.ofBool (textform && gesichertesBankennetz)))

/-- **§ 13 Abs 4:** Steht der Gesellschaft ein elektronischer Weg offen, ist die Erklärung zugegangen, sobald sie in ihrem Machtbereich eingelangt ist.
    * @key p13/abs4 -/
def zugang13 (tag : Datum) (elektronischerWegOffen imMachtbereichEingelangt : Bool) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn (Wertung.ofBool (elektronischerWegOffen && imMachtbereichEingelangt)))

/-- **§ 13 Abs 5 Satz 1:** Vorgeschriebene Informationen auf der Internetseite müssen einfach auffindbar, lesbar, als Dokument speicherbar und
    ausdruckbar sein. Alle vier sind nötig.
    * @key p13/abs5/satz1 -/
def internetseite13 (tag : Datum) (einfachAuffindbar lesbar speicherbar ausdruckbar : Bool) : Option Ausgang :=
  seit fassung2011 tag (notwendigeBedingung (Wertung.ofBool (einfachAuffindbar && lesbar && speicherbar && ausdruckbar)))

/-- **§ 13 Abs 5 Satz 2:** Bei einer nicht börsennotierten Gesellschaft genügt Zugang nur für ihre Aktionäre. Für eine börsennotierte sagt der Satz
    nichts.
    * @key p13/abs5/satz2 -/
def nurFuerAktionaereGenuegt13 (tag : Datum) (boersennotiert : Wertung) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn (Wertung.nicht boersennotiert))

/-- Der Werktag nach § 13 Abs 6 für den Tag `t` (Tage seit 1. 1. 2000), ohne Prüfung der Fassung; auch `EinberufungFristen.werktagVor` und `werktagNach` zählen damit. -/
def werktagKern13 (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (t : Nat) : Bool := !(AustrianLawLean.Grundlagen.Fristende.Regel.art5.frei k false t)

/-- **§ 13 Abs 6:** Werktag im Sinn des AktG: nicht Samstag, und nach dem allgemeinen Begriff nicht Sonntag oder Feiertag des Kalenders `k`.
    * @key p13/abs6 -/
def werktag13 (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (tag : Datum) : Option Bool :=
  seit fassung2011 tag (werktagKern13 k tag.toTag)

/-! ## Gericht (§ 14) -/

/-- **§ 14:** In den dem Gericht zugewiesenen Angelegenheiten (außer bürgerlichen Rechtsstreitigkeiten vor dem Prozessgericht) entscheidet der für den
    Sitz zuständige, zur Handelsgerichtsbarkeit berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen. Die sachliche Zuständigkeit ruft
    `JN.Firmenbuchgericht.sachlichZustaendig`.
    * @key p14/t1 -/
def gericht14 (tag : Datum) (buergerlicheStreitigkeitVorProzessgericht gerichtshofErsterInstanz mitHandelssachenBetraut fuerSitzZustaendig : Bool) :
    Option Ausgang :=
  if buergerlicheStreitigkeitVorProzessgericht then seit fassung2009 tag .nichtGeregelt
  else (AustrianLawLean.JN.Firmenbuchgericht.sachlichZustaendig tag gerichtshofErsterInstanz mitHandelssachenBetraut).bind (fun s =>
    seit fassung2009 tag (if s && fuerSitzZustaendig then .besteht else .ausgeschlossen))

/-! ## Konzern (§ 15) -/

/-- **§ 15 Abs 1:** Rechtlich selbständige Unternehmen unter einheitlicher Leitung zu wirtschaftlichen Zwecken bilden einen Konzern. Wortgleich mit
    § 115 Abs 1 GmbHG (`GmbHG.Konzern115.konzernAbs1_115`; dort `none` bei weniger als zwei Unternehmen).
    * @key p15/abs1 -/
def konzern15Abs1 (tag : Datum) (unternehmen : Nat) (rechtlichSelbstaendig : Bool) (wirtschaftlicheZwecke einheitlicheLeitung : Wertung) :
    Option Ausgang :=
  (seit fassung2009 tag (AustrianLawLean.GmbHG.Konzern115.konzernAbs1_115 unternehmen rechtlichSelbstaendig wirtschaftlicheZwecke
    einheitlicheLeitung)).join

/-- **§ 15 Abs 2:** Steht ein rechtlich selbständiges Unternehmen unmittelbar oder mittelbar unter dem beherrschenden Einfluss eines anderen, gelten
    beide zusammen als Konzern.
    * @key p15/abs2 -/
def konzern15Abs2 (tag : Datum) (rechtlichSelbstaendig : Bool) (beherrschenderEinfluss : Wertung) : Option Ausgang :=
  seit fassung2009 tag (AustrianLawLean.GmbHG.Konzern115.konzernAbs2_115 rechtlichSelbstaendig beherrschenderEinfluss)

/-! ## Sätze -/

/-- § 13 Abs 2: Fehlt ein Merkmal, keine Textform; alle drei genügen. -/
theorem textform_drei (d p a : Bool) : textform13 ⟨2026, 12, 24⟩ d p a = some true ↔ d = true ∧ p = true ∧ a = true := by
  cases d <;> cases p <;> cases a <;> decide

/-- § 13 Abs 3: Über das gesicherte Netz genügt Textform; ohne dieses Netz sagt die Regel nichts. -/
theorem schriftform_ueber_bankennetz :
    schriftformDurchTextform13 ⟨2026, 12, 24⟩ true true = some .besteht ∧
    schriftformDurchTextform13 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    schriftformDurchTextform13 ⟨2026, 12, 24⟩ false true = some .nichtGeregelt := by decide

/-- § 13 Abs 4: Ohne offenen Weg oder vor dem Einlangen folgt nichts. -/
theorem zugang_offener_weg :
    zugang13 ⟨2026, 12, 24⟩ true true = some .besteht ∧ zugang13 ⟨2026, 12, 24⟩ false true = some .nichtGeregelt ∧
    zugang13 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt := by decide

/-- § 13 Abs 5: Jedes der vier Merkmale ist nötig; börsennotiert oder nicht entscheidet nur beim Zugang für Aktionäre. -/
theorem internetseite_und_aktionaerszugang :
    internetseite13 ⟨2026, 12, 24⟩ true true true true = some .nichtGeregelt ∧
    internetseite13 ⟨2026, 12, 24⟩ true true true false = some .ausgeschlossen ∧
    internetseite13 ⟨2026, 12, 24⟩ false true true true = some .ausgeschlossen ∧
    nurFuerAktionaereGenuegt13 ⟨2026, 12, 24⟩ .nein = some .besteht ∧
    nurFuerAktionaereGenuegt13 ⟨2026, 12, 24⟩ .ja = some .nichtGeregelt ∧
    nurFuerAktionaereGenuegt13 ⟨2026, 12, 24⟩ .offen = some .offen := by decide

/-- § 13 Abs 6: 24. Dezember 2026 (Donnerstag, kein Feiertag) Werktag; 26. (Samstag) und 27. (Sonntag) nicht; 6. Jänner 2027 (Feiertag) nicht. -/
theorem samstag_kein_werktag :
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 12, 24⟩ = some true ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 12, 19⟩ = some false ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 12, 20⟩ = some false ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2027, 1, 6⟩ = some false ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2011, 7, 31⟩ = none := by decide +kernel

/-- § 14: Der Handelsgerichtshof am Sitz ist zuständig, ein anderes Gericht nicht; Prozessgericht-Sachen regelt § 14 nicht. -/
theorem gericht14_faelle :
    gericht14 ⟨2026, 12, 24⟩ false true true true = some .besteht ∧ gericht14 ⟨2026, 12, 24⟩ false false true true = some .ausgeschlossen ∧
    gericht14 ⟨2026, 12, 24⟩ false true true false = some .ausgeschlossen ∧ gericht14 ⟨2026, 12, 24⟩ true false false false = some .nichtGeregelt ∧
    gericht14 ⟨2009, 7, 31⟩ false true true true = none := by decide

/-- § 15 Abs 1 und 2 rechnen wie § 115 GmbHG; die beiden Absätze sind verschiedene Wege. -/
theorem konzern15_wie_gmbhg :
    konzern15Abs1 ⟨2026, 12, 24⟩ 2 true .ja .ja = some .besteht ∧ konzern15Abs1 ⟨2026, 12, 24⟩ 2 true .ja .nein = some .nichtGeregelt ∧
    konzern15Abs2 ⟨2026, 12, 24⟩ true .ja = some .besteht ∧ konzern15Abs1 ⟨2026, 12, 24⟩ 1 true .ja .ja = none := by decide

/-- § 13 Abs 1: Die vervielfältigte Unterschrift genügt, außer eine in der Urkunde stehende besondere Form ist nicht beachtet. -/
theorem aktienunterschrift_faelle :
    aktienunterschrift13 ⟨2026, 12, 24⟩ true none = some .besteht ∧ aktienunterschrift13 ⟨2026, 12, 24⟩ true (some false) = some .ausgeschlossen ∧
    aktienunterschrift13 ⟨2026, 12, 24⟩ true (some true) = some .besteht ∧ aktienunterschrift13 ⟨2026, 12, 24⟩ false none = some .nichtGeregelt := by
  decide

/-- § 13 Abs 6: Der Karfreitag ist ein Werktag; die Textform-Regel gilt ab 1. August 2011. -/
theorem karfreitag_werktag :
    textform13 ⟨2011, 8, 1⟩ true true true ≠ none ∧
    textform13 ⟨2011, 7, 31⟩ true true true = none ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 4, 3⟩ = some true ∧
    werktag13 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2027, 3, 26⟩ = some true := by decide +kernel

end AustrianLawLean.AktG.FormKonzern
