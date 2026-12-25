import AustrianLawLean.StmkWFG.Kuendigung

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Veräußerungsverbot und Anbietpflicht (§ 53)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 25. Dezember 2026. § 53 in der
Fassung ab 1. September 2016 (`LST40020313`), § 55 ab 1. September 2016 (`LST40020314`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 53 Abs 1** (`LST40020313`): „Wurde eine zur Gänze oder teilweise rückzahlbare Förderung nach diesem Gesetz zugesichert, so ist unbeschadet
  der Bestimmungen der §§ 27 Abs. 2 und 42 Abs. 2 auf der Liegenschaft ein Veräußerungsverbot zugunsten des Landes einzuverleiben. Dieses wirkt
  gegen Dritte und bindet auch die Rechtsnachfolger.“
* **§ 53 Abs 2:** „Ist das Veräußerungsverbot einverleibt, so kann das Eigentum (Baurecht) an der Liegenschaft durch Rechtsgeschäft unter Lebenden
  nur mit schriftlicher Zustimmung des Landes übertragen werden. Diese ist unbeschadet des Abs. 3 zu erteilen, wenn es sich beim Erwerber um eine
  begünstigte Person handelt, die die österreichische Staatsbürgerschaft besitzt oder gemäß § 7 Abs. 5 gleichgestellt ist.“
* **§ 53 Abs 2a** (gekürzt): „Einer Zustimmung des Landes nach Abs. 2 bedarf es nicht, wenn 1. der Anteil am Mindestanteil (§ 13 Abs. 2
  Wohnungseigentumsgesetz 2002) an die Ehegattin bzw. an den Ehegatten oder an die eingetragene Partnerin bzw. an den eingetragenen Partner“
* **§ 53 Abs 3:** „Die Zustimmung gemäß Abs. 2 kann davon abhängig gemacht werden, daß das aushaftende Förderungsdarlehen ganz oder teilweise
  zurückgezahlt wurde. In begründeten Härtefällen kann davon Abstand genommen werden.“
* **§ 53 Abs 4:** „Nach Ablauf von acht Jahren nach seiner Einverleibung ist die Einwilligung zur Löschung des Veräußerungsverbotes zu erteilen,
  wenn das Förderungsdarlehen zurückgezahlt wurde, keine Zuschüsse mehr geleistet werden oder die Bürgschaft erloschen ist.“
* **§ 53 Abs 5:** „Wohnungseigentumsbewerber haben bei Aufgabe des Anwartschaftsvertrages bis sechs Monate nach Rechtskraft der baubehördlichen
  Benützungsbewilligung ihre Rechte an der Wohnung dem Wohnungseigentumsorganisator gegen Rückersatz der an diesen geleisteten Zahlungen und der
  nützlichen Aufwendungen zur Rücknahme anzubieten.“
* **§ 55 Abs 4** (`LST40020314`, gekürzt): „des § 53 Abs. 2 und Abs. 2a über die Wirkung der Einverleibung des Veräußerungsverbotes und die
  Ausnahme vom Erfordernis der schriftlichen Zustimmung des Landes zu Rechtsgeschäften“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 53 gilt in der zitierten Fassung ab 1. September 2016 (LGBl. Nr. 106/2016). Die Fassung davor (`LST40014155`, abgerufen mit Stand 31. August
2016) verlangte in Abs 3 zusätzlich, die Zustimmung von der Rückzahlung der erhaltenen Wohnbeihilfe abhängig zu machen. Die Funktionen geben
vor dem 1. September 2016 keine Antwort. § 55 Abs 4 nennt für frühere Förderungen auch § 53 Abs 2, 2a und 3 und spricht zu Abs 3 noch von der
erhaltenen Wohnbeihilfe, die § 53 Abs 3 seit 2016 nicht mehr erwähnt.

## Rechtsprechung

* RS0002683 (OGH 3Ob75/63 ua, ECLI:AT:OGH0002:1963:RS0002683, zu § 26 WBFG 1954, der Rechtssatz nennt auch § 53 Stmk WFG 1993): »Das
  Veräußerungsverbot nach § 26 WBFG 1954 verhindert seinem ausdrücklichen Wortlaut nach nur Rechtsgeschäfte unter Lebenden, die ohne
  schriftliche Zustimmung des Landes abgeschlossen werden, nicht aber Exekutionsmaßnahmen.« Für § 53 ist das eine **Analogie**: § 53 Abs 2
  nennt ebenfalls nur das „Rechtsgeschäft unter Lebenden“.

Abgefragt (25. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §53"` bei `Justiz` (ein Treffer, der genannte Rechtssatz), `Vwgh` und `Lvwg`
(keine Treffer).

## Befunde

* **Das Verbot hängt an der Rückzahlbarkeit, nicht an einem Darlehen** (`verbot_bei_rueckzahlbar`): Nach dem Wortlaut genügt jede „zur Gänze
  oder teilweise rückzahlbare Förderung“. Oberösterreich knüpft es an das zugesicherte Förderungsdarlehen nach § 9.
* **Der Erwerb durch Tod braucht keine Zustimmung** (`kein_zustimmungsbedarf_von_todes_wegen`): Der Text nennt nur Rechtsgeschäfte unter
  Lebenden.
* **Die Löschung braucht acht volle Jahre** (`loeschung_nicht_am_jahrestag`): „Nach Ablauf von acht Jahren“; am achten Jahrestag selbst noch
  nicht (Lesart: Fristende am Jahrestag, ein bloßer Zeitablauf ohne Verschiebung).

## Nicht modelliert

* @nicht-modelliert 20000948/p53/abs3: Befugnis, die Zustimmung an die (teilweise) Rückzahlung zu knüpfen, mit Absehen im Härtefall; das Gesetz
  nennt keine Voraussetzung, die sich rechnen ließe.
* Abs 2a Schlussteil Satz 2: Bei einer sonstigen Übertragung an im selben Haushalt lebende nahestehende Personen entfällt die Prüfung des
  Familieneinkommens; die Voraussetzungen einer begünstigten Person sind eine Eingabe.
* Die Folgen eines Verstoßes gegen die Anbietpflicht (Abs 5) regelt § 53 nicht.
* Die Verordnung nach § 53 Abs 3 letzter Satz (nähere Bestimmungen zur Rückzahlung) und die Höhe des zurückzuzahlenden Teils.
* Der Vorbehalt „unbeschadet der Bestimmungen der §§ 27 Abs. 2 und 42 Abs. 2“; wer „begünstigte Person“ (§ 2 Z 12) und wer gleichgestellt
  ist (§ 7 Abs 5), sind Eingaben.
* Abs 4: welche der drei Bedingungen bei einer Mischung von Förderarten gilt. Das Modell verlangt jede, die nach den gewährten Förderarten
  in Betracht kommt (**Lesart**; die Aufzählung endet mit „oder“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 53 Stmk WFG 1993 | `verbot_bei_rueckzahlbar`, `kein_zustimmungsbedarf_von_todes_wegen`, `loeschung_nicht_am_jahrestag`

namespace AustrianLawLean.StmkWFG.Eigentum

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.TirWFG.Kuendigung (innerhalb)
open AustrianLawLean.StmkWFG.Kuendigung (Recht)

/-- Beginn der zitierten Fassung des § 53 (`LST40020313`). -/
def fassung53 : Datum := ⟨2016, 9, 1⟩

/-- § 53 Abs 1: Das Veräußerungsverbot ist einzuverleiben, wenn eine ganz oder teilweise rückzahlbare Förderung zugesichert wurde.
    `none` vor dem 1. September 2016.
    @key p53/abs1 -/
def verbotEinzuverleiben (stichtag : Datum) (rueckzahlbareFoerderungZugesichert : Bool) : Option Bool :=
  if Datum.lt stichtag fassung53 then none else some rueckzahlbareFoerderungZugesichert

/-- Wie das Eigentum (Baurecht) übergeht. -/
inductive Uebertragung where
  /-- Rechtsgeschäft unter Lebenden an eine begünstigte Person; `staatsbuergerschaftOderGleichgestellt` nach § 53 Abs 2 Satz 2. -/
  | anBeguenstigte (staatsbuergerschaftOderGleichgestellt : Bool)
  /-- Rechtsgeschäft unter Lebenden an eine sonstige Person. -/
  | anSonstige
  /-- Abs 2a Z 1: Anteil am Mindestanteil an Ehegatten oder eingetragenen Partner. -/
  | mindestanteilAnPartner
  /-- Abs 2a Z 2 und 3: Aufteilung bei Scheidung, Aufhebung, Nichtigerklärung oder Auflösung an den früheren Partner. -/
  | aufteilungNachTrennung
  /-- Erwerb von Todes wegen. -/
  | vonTodesWegen
  deriving DecidableEq, Repr

/-- Antwort zur Zustimmung. -/
inductive Zustimmung where
  /-- Ein Zustimmungserfordernis besteht nicht. -/
  | nichtErforderlich
  /-- Zustimmung erforderlich, und das Land hat sie zu erteilen (Bedingungen nach Abs 3 möglich). -/
  | zuErteilen
  /-- Zustimmung erforderlich; über die Erteilung sagt § 53 nichts. -/
  | erforderlich
  deriving DecidableEq, Repr

/-- § 53 Abs 2 und 2a: Braucht die Übertragung die schriftliche Zustimmung des Landes, und muss das Land sie geben? `verbot`: Das Verbot ist
    einverleibt. `none` vor dem 1. September 2016 und ohne einverleibtes Verbot: § 53 Abs 2 regelt nur den Fall des einverleibten Verbots.
    @key p53/abs2
    @key p53/abs2a -/
def zustimmung (stichtag : Datum) (verbot : Bool) (u : Uebertragung) : Option Zustimmung :=
  if Datum.lt stichtag fassung53 || !verbot then none
  else some (match u with
    | .anBeguenstigte true => .zuErteilen
    | .anBeguenstigte false => .erforderlich
    | .anSonstige => .erforderlich
    | .mindestanteilAnPartner => .nichtErforderlich
    | .aufteilungNachTrennung => .nichtErforderlich
    | .vonTodesWegen => .nichtErforderlich)

/-- Die Förderarten, an denen Abs 4 die Löschung misst. `none` bedeutet: diese Art wurde nicht gewährt. -/
structure Stand where
  /-- Das Förderungsdarlehen wurde zurückgezahlt. -/
  darlehenZurueckgezahlt : Option Bool
  /-- Es werden keine Zuschüsse mehr geleistet. -/
  keineZuschuesseMehr : Option Bool
  /-- Die Bürgschaft ist erloschen. -/
  buergschaftErloschen : Option Bool

/-- Alle in Betracht kommenden Bedingungen sind erfüllt, und mindestens eine Förderart wurde gewährt. -/
def Stand.erfuellt (s : Stand) : Bool :=
  (s.darlehenZurueckgezahlt.getD true) && (s.keineZuschuesseMehr.getD true) && (s.buergschaftErloschen.getD true)
    && (s.darlehenZurueckgezahlt.isSome || s.keineZuschuesseMehr.isSome || s.buergschaftErloschen.isSome)

/-- Ergebnis zur Löschung. -/
inductive Loeschung where
  | zuErteilen
  /-- Bei Eigenheimen und Wohnungen mit kleinem Darlehen „kann“ die Einwilligung schon vor Ablauf der acht Jahre erteilt werden. -/
  | moeglich
  | keinAnspruch
  deriving DecidableEq, Repr

/-- § 53 Abs 4: Einwilligung zur Löschung. `eigenheimOderKleinesDarlehen`: Eigenheim, oder Wohnung, deren Darlehen das nach § 10a für Eigenheime
    gewährte Ausmaß nicht übersteigt. `none` vor dem 1. September 2016.
    § 55 Abs 4 ordnet Abs 4 für frühere Förderungen nicht an: dort `none`.
    @key p53/abs4 -/
def loeschung (recht : Recht) (stichtag einverleibt : Datum) (eigenheimOderKleinesDarlehen : Bool) (s : Stand) : Option Loeschung :=
  if Datum.lt stichtag fassung53 || recht != .dieses then none
  else if !s.erfuellt then some .keinAnspruch
  else if Datum.lt (Datum.plusJahre einverleibt 8) stichtag then some .zuErteilen
  else if eigenheimOderKleinesDarlehen then some .moeglich
  else some .keinAnspruch

/-- § 53 Abs 5: Muss der Wohnungseigentumsbewerber die Rechte dem Organisator zur Rücknahme anbieten? `aufgabe`: Tag, an dem der
    Anwartschaftsvertrag aufgegeben wird; `rechtskraft`: Rechtskraft der Benützungsbewilligung. `ja` bei Aufgabe bis sechs Monate danach.
    `none` vor dem 1. September 2016.
    @key p53/abs5 -/
def anbietpflicht (recht : Recht) (k : Fristkalender) (aufgabe rechtskraft : Datum) : Option Wertung :=
  if Datum.lt aufgabe fassung53 || recht != .dieses then none else some (innerhalb k rechtskraft (some aufgabe))

/-! ## Sätze -/

/-- Jede zugesicherte rückzahlbare Förderung, nicht nur ein Darlehen, verlangt das Verbot. -/
theorem verbot_bei_rueckzahlbar (s : Datum) (h : Datum.lt s fassung53 = false) : verbotEinzuverleiben s true = some true := by
  simp [verbotEinzuverleiben, h]

example : verbotEinzuverleiben ⟨2026, 3, 2⟩ true = some true ∧ verbotEinzuverleiben ⟨2026, 3, 2⟩ false = some false
    ∧ verbotEinzuverleiben ⟨2016, 8, 31⟩ true = none := by decide

/-- Bei einverleibtem Verbot braucht der Erwerb von Todes wegen keine Zustimmung: § 53 Abs 2 nennt nur Rechtsgeschäfte unter Lebenden. -/
theorem kein_zustimmungsbedarf_von_todes_wegen (s : Datum) (h : Datum.lt s fassung53 = false) :
    zustimmung s true .vonTodesWegen = some .nichtErforderlich := by
  simp [zustimmung, h]

example : zustimmung ⟨2026, 3, 2⟩ true .vonTodesWegen = some .nichtErforderlich := by decide
example : zustimmung ⟨2026, 3, 2⟩ true (.anBeguenstigte true) = some .zuErteilen := by decide
example : zustimmung ⟨2026, 3, 2⟩ true (.anBeguenstigte false) = some .erforderlich := by decide
example : zustimmung ⟨2026, 3, 2⟩ true .anSonstige = some .erforderlich := by decide
example : zustimmung ⟨2026, 3, 2⟩ true .mindestanteilAnPartner = some .nichtErforderlich := by decide
example : zustimmung ⟨2026, 3, 2⟩ true .aufteilungNachTrennung = some .nichtErforderlich := by decide
example : zustimmung ⟨2026, 3, 2⟩ false .anSonstige = none := by decide
example : zustimmung ⟨2016, 8, 31⟩ true .anSonstige = none := by decide

/-- Am achten Jahrestag der Einverleibung besteht noch kein Anspruch, am Tag danach schon. -/
theorem loeschung_nicht_am_jahrestag :
    loeschung .dieses ⟨2026, 3, 2⟩ ⟨2018, 3, 2⟩ false ⟨some true, none, none⟩ = some .keinAnspruch
    ∧ loeschung .dieses ⟨2026, 3, 3⟩ ⟨2018, 3, 2⟩ false ⟨some true, none, none⟩ = some .zuErteilen := by decide

/-- Eigenheim: schon vor Ablauf „kann“ eingewilligt werden. -/
example : loeschung .dieses ⟨2026, 3, 2⟩ ⟨2024, 1, 1⟩ true ⟨some true, none, none⟩ = some .moeglich := by decide
/-- Ein nicht zurückgezahltes Darlehen hindert auch nach acht Jahren. -/
example : loeschung .dieses ⟨2026, 3, 2⟩ ⟨2010, 1, 1⟩ true ⟨some false, some true, none⟩ = some .keinAnspruch := by decide
/-- Lesart: Darlehen und Zuschüsse zusammen brauchen beides. -/
example : loeschung .dieses ⟨2026, 3, 2⟩ ⟨2010, 1, 1⟩ false ⟨some true, some false, none⟩ = some .keinAnspruch := by decide
example : loeschung .dieses ⟨2026, 3, 2⟩ ⟨2010, 1, 1⟩ false ⟨none, none, none⟩ = some .keinAnspruch := by decide

/-- Anbietpflicht: Aufgabe am letzten Tag der sechs Monate (2. März 2026 ist ein Montag) ja, weit danach nein. -/
example : anbietpflicht .dieses kalender2026 ⟨2026, 3, 2⟩ ⟨2025, 9, 2⟩ = some .ja := by decide
example : anbietpflicht .dieses kalender2026 ⟨2026, 4, 2⟩ ⟨2025, 9, 2⟩ = some .nein := by decide
example : anbietpflicht .dieses kalender2026 ⟨2016, 8, 31⟩ ⟨2016, 7, 1⟩ = none := by decide

example : loeschung .frueher ⟨2026, 3, 3⟩ ⟨2010, 3, 2⟩ false ⟨some true, none, none⟩ = none
    ∧ anbietpflicht .frueher kalender2026 ⟨2026, 3, 2⟩ ⟨2025, 9, 2⟩ = none := by decide

end AustrianLawLean.StmkWFG.Eigentum
