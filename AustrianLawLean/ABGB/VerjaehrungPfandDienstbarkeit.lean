import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verjährung beim Pfand und Freiheitsersitzung der Dienstbarkeit (§§ 1483, 1488 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1483 (`NOR12019229`), § 1488 (`NOR12019235`). Die allgemeinen Fristen stehen im Modul `ABGB.Verjaehrung`, die Fristen für begünstigte Personen in `ABGB.VerjaehrungAusnahmen`, die Hemmung in `ABGB.VerjaehrungHemmung`, das Pfandrecht in `ABGB.Pfandrecht` und die Dienstbarkeiten in `ABGB.Dienstbarkeiten`.

Zitate:
* **§ 1483 ABGB:** „So lange der Gläubiger das Pfand in Händen hat, kann ihm die unterlassene Ausübung des Pfandrechtes nicht eingewendet und das Pfandrecht nicht verjährt werden. Auch das Recht des Schuldners, sein Pfand einzulösen, bleibt unverjährt. In so fern aber die Forderung den Werth des Pfandes übersteigt, kann sie inzwischen durch Verjährung erlöschen.“
* **§ 1488 ABGB:** „Das Recht der Dienstbarkeit wird durch den Nichtgebrauch verjährt, wenn sich der verpflichtete Theil der Ausübung der Servitut widersetzt, und der Berechtigte durch drey auf einander folgende Jahre sein Recht nicht geltend gemacht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1483 zehn (alle gelesen), § 1488 achtunddreißig (die ersten zehn gelesen, weitere nicht abgefragt). Gelesen, hier verwendet:
* **OGH RS0034155** (`ECLI:AT:OGH0002:1989:RS0034155`, zu § 1483): »Diese Bestimmung ist dahin auszulegen, dass nur das Recht auf Ausübung des Pfandrechtes nicht verjährt, wohl aber die persönliche Forderung (Schubert in Rummel Rdz 3 zu § 1483).« **OGH RS0034160** (`ECLI:AT:OGH0002:1986:RS0034160`): »§ 1483 ABGB hindert selbst in seinen Anwendungsfällen die Verjährung der gesicherten Forderung nicht.«
* **OGH RS0034148** (`ECLI:AT:OGH0002:1988:RS0034148`, zu § 1483): »Der Grundgedanke, daß der Gläubiger, der ein Pfand in Händen hat, ohne Gefahr eines Rechtsverlustes untätig bleiben darf, gilt auch für Fallfristen; ein Grund, nach dem Regelungszweck des § 1483 ABGB zwischen Verjährungsfristen und Fallfristen zu differenzieren, besteht nicht.«
* **OGH RS0102176** (`ECLI:AT:OGH0002:1996:RS0102176`, zu §§ 471, 1483, § 369 HGB): »Auf das Zurückbehaltungsrecht ist die Vorschrift des § 1483 ABGB analog anzuwenden.« **OGH RS0080819** (`ECLI:AT:OGH0002:1995:RS0080819`): Die Bestimmung sei zwar auf Pfandrechte an Rechten analog anzuwenden, die Verjährung der verpfändeten Forderung des Verpflichteten gegen den Drittschuldner werde aber nicht berührt. **OGH RS0017032** (`ECLI:AT:OGH0002:1989:RS0017032`): »Eine analoge Anwendung der - für das Faustpfand betreffenden - Bestimmungen des § 1483 ABGB auf Bankgarantie ist schon wegen der verschiedenen Wirkungen der beiden Institutionen ausgeschlossen.« **OGH RS0034164** (`ECLI:AT:OGH0002:1934:RS0034164`): »Der § 1483 ABGB ist auf ein dem Gläubiger zur Deckung gegebenes Blankoakzept nicht anwendbar.« (alle nur zitiert, nicht modelliert)
* **OGH RS0034241** (`ECLI:AT:OGH0002:1979:RS0034241`, zu § 1488): »Voraussetzung für den Eintritt der Freiheitsersitzung ist es, dass der Verpflichtete sich fortwährend der Ausübung der Dienstbarkeit widersetzt und der Berechtigte deshalb deren Ausübung drei Jahre lang, ohne richterliche Hilfe in Anspruch zu nehmen, unterlassen hat. Ein vom Verpflichteten errichtetes Hindernis muss daher drei Jahre lang fortbestanden haben.« **OGH RS0037141** (`ECLI:AT:OGH0002:1994:RS0037141`): »Es ist nicht erforderlich, dass der Verpflichtete die Absicht hat, die Rechtsausübung durch den Berechtigten unmöglich zu machen oder zu beeinträchtigen. Es genügt vielmehr, dass der Belastete ein Hindernis errichtet, das die Ausübung des Rechts für den Berechtigten wahrnehmbar unmöglich macht oder beeinträchtigt.« **OGH RS0134632** (`ECLI:AT:OGH0002:2023:RS0134632`): »Für die Freiheitsersitzung genügt, dass der Dienstbarkeitsberechtigte das Hindernis, das die Ausübung einer Dienstbarkeit unmöglich macht oder beeinträchtigt, bei gewöhnlicher Sorgfalt (im Sinne von gewöhnlicher Aufmerksamkeit) hätte wahrnehmen können.«
* **OGH RS0034288** (`ECLI:AT:OGH0002:1986:RS0034288`, zu § 1488): »die von einem Dritten ausgehende Beeinträchtigung kann also die Verjährung nach § 1488 ABGB nicht in Gang setzen; als Dritter ist auch ein anderer Servitutsberechtigter anzusehen.« **OGH RS0034394** (`ECLI:AT:OGH0002:1964:RS0034394`): Ein Widersetzen liege »erst dann vor, wenn der Servitutsberechtigte die Dienstbarkeit ausüben will und daran vom Verpflichteten gehindert wird«. **OGH RS0034162** (`ECLI:AT:OGH0002:1973:RS0034162`, zu §§ 1479, 1488): Beweispflichtig für das Erlöschen der Dienstbarkeit sei der Eigentümer des dienenden Grundstücks. **OGH RS0034271** (`ECLI:AT:OGH0002:1964:RS0034271`): Die Frist der dreijährigen Freiheitsersitzung beginne »mit dem Zeitpunkt der Widersetzlichkeit gegen die tatsächliche Ausübung der Dienstbarkeit zu laufen«, die dreißig- bzw. vierzigjährige Frist nach §§ 1479, 1485 mit dem Zeitpunkt, an dem eine an sich mögliche Ausübung unterlassen werde.

## Spannungen

### Der Wortlaut des § 1483 lässt nur den Mehrbetrag über den Pfandwert verjähren, nach der Rechtsprechung verjährt die persönliche Forderung
**Art:** Einschränkung

**Wortlaut:** § 1483 Satz 3 „In so fern aber die Forderung den Werth des Pfandes übersteigt, kann sie inzwischen durch Verjährung erlöschen.“ (`NOR12019229`): Der Wortlaut lässt die Forderung nur insoweit erlöschen, als sie den Pfandwert übersteigt.

**Rechtsprechung:** OGH RS0034155 (`ECLI:AT:OGH0002:1989:RS0034155`): »nur das Recht auf Ausübung des Pfandrechtes nicht verjährt, wohl aber die persönliche Forderung«. OGH RS0034160 (`ECLI:AT:OGH0002:1986:RS0034160`): § 1483 hindere »selbst in seinen Anwendungsfällen die Verjährung der gesicherten Forderung nicht«.

**Modell:** `LesartPfand` führt beide: Nach `wortlaut` bleibt von der persönlichen Forderung bis zur Höhe des Pfandwerts bestehen, nach `rechtsprechung` verjährt die persönliche Forderung ganz, das Pfandrecht bleibt. Die Lesarten weichen genau ab, wenn der Gläubiger das Pfand in Händen hat und sowohl Forderung als auch Pfandwert positiv sind (`lesarten_pfand_weichen_ab_gdw`). Das Modell entscheidet nicht; ob die Rechtssätze damit die Befriedigung aus dem Pfand in der Höhe des Pfandwerts meinen, sagen sie nicht.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1483 Satz 1 spricht vom Pfand „in Händen“; ob dazu die analog behandelten Zurückbehaltungsrechte und Pfandrechte an Rechten zählen, beantworten die Rechtssätze je für sich (RS0102176, RS0080819); das Modell erfasst nur den Wortlaut.
* § 1488 verlangt „drey auf einander folgende Jahre“; ob ein zwischenzeitlicher Gebrauch die Frist unterbricht, sagt der Wortlaut nicht; RS0034241 verlangt, dass das Hindernis drei Jahre lang fortbestand und der Berechtigte keine richterliche Hilfe in Anspruch nahm. Das Modell nimmt den Tag der Klage als Eingabe; der zwischenzeitliche Gebrauch ist nicht modelliert.
* § 1488 spricht vom „verpflichtete[n] Theil“, der sich widersetzt; nach RS0034288 genügt die Beeinträchtigung durch einen Dritten nicht. Das Modell setzt die Widersetzlichkeit des Verpflichteten voraus.
* Ob der Berechtigte das Hindernis hätte wahrnehmen können, ist nach RS0134632 hinreichend; ob es auch notwendig ist, sagt der Rechtssatz nicht. Das Modell gibt bei fehlender Wahrnehmbarkeit `offen`.

## Befunde

* **Pfand (`in_haenden_bleibt_pfandrecht`, `uebersteigender_teil_erlischt`, `rechtsprechung_forderung_verjaehrt`, `lesarten_pfand_weichen_ab_gdw`):** Hat der Gläubiger das Pfand in Händen, verjährt das Pfandrecht nicht und das Einlösungsrecht des Schuldners bleibt; nach dem Wortlaut erlischt der Mehrbetrag der Forderung über den Pfandwert, nach der Rechtsprechung die ganze persönliche Forderung.
* **Dienstbarkeit (`ohne_widersetzlichkeit_nie`, `drei_jahre_grenze`, `richterliche_hilfe_verhindert`, `nicht_wahrnehmbar_offen`):** Ohne Widersetzlichkeit des Verpflichteten verjährt die Dienstbarkeit nie nach § 1488; mit einer Klage bis zum letzten Tag der drei Jahre auch nicht, am Tag danach schon.
* **Nicht-Leerheit:** `pfand_beispiele` und `freiheit_beispiele` erreichen ja, nein und offen.

**Annahmen:** (1) Beträge in ganzen Cent; die Forderung gilt als nach der allgemeinen Frist (dreißig Jahre, drei Jahre u. a.) abgelaufen (`Pfandlage` setzt den Ablauf voraus). (2) Die Widersetzlichkeit ist eine Tatsache als Eingabe (manifeste Beeinträchtigung durch den Verpflichteten, RS0037141). (3) Die Frist des § 1488 läuft ab der Widersetzlichkeit (RS0034271) und rechnet in Kalendertagen; das Hindernis muss bis zum geprüften Tag fortbestanden haben (RS0034241). Eine Klage am letzten Tag ist rechtzeitig, erst am Tag danach ist verjährt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist die Klage am nächsten Werktag rechtzeitig (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `Grundlagen.MaterielleFrist`); der Karfreitag bleibt `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen`. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. Liegt der Tag der Klage vor der Widersetzlichkeit, passen die Eingaben nicht zusammen: `offen`. Zur Ablaufhemmung durch Vergleichsverhandlungen RS0122093 (4 Ob 74/07x). Ob es genügt, die Dienstbarkeit erst am nächsten Werktag wieder auszuüben statt zu klagen, ist nicht untersucht.

## Nicht modelliert

* § 1483: der Beginn der Verjährung der Forderung; die analoge Anwendung (RS0102176, RS0080819, RS0017032, RS0034164); die Fallfristen (RS0034148); das Pfandrecht selbst (Modul `ABGB.Pfandrecht`).
* § 1488: der Beginn der Widersetzlichkeit und das Verhältnis zur dreißigjährigen Verjährung (RS0034271, nur zitiert); die Hemmung durch Vergleichsverhandlungen im Einzelnen (RS0122093; hier nur als Behauptung, Modul `ABGB.VerjaehrungHemmung`); die Beweislast (RS0034162); die weiteren 28 Treffer zu § 1488 (nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1483, 1488 ABGB, OGH RS0034155, RS0034160 | `in_haenden_bleibt_pfandrecht`, `uebersteigender_teil_erlischt`, `lesarten_pfand_weichen_ab_gdw`, `ohne_widersetzlichkeit_nie`, `drei_jahre_grenze`, `richterliche_hilfe_verhindert`, `nicht_wahrnehmbar_offen`

namespace AustrianLawLean.ABGB.VerjaehrungPfandDienstbarkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Verjährung beim Pfand (§ 1483) -/

/-- Lage nach Ablauf der Verjährungsfrist der Forderung. Keine Voreinstellungen. -/
structure Pfandlage where
  /-- Der Gläubiger hat das Pfand in Händen. -/
  pfandInHaenden : Bool
  /-- Betrag der Forderung in Cent. -/
  forderungCent : Nat
  /-- Wert des Pfandes in Cent. -/
  pfandwertCent : Nat
  deriving DecidableEq, Repr

/-- Lesarten zu „In so fern aber die Forderung den Werth des Pfandes übersteigt, kann sie … erlöschen“ (Spannung im Dateikopf). -/
inductive LesartPfand where
  /-- Nur der Mehrbetrag über den Pfandwert erlischt. -/
  | wortlaut
  /-- Die persönliche Forderung verjährt ganz (RS0034155, RS0034160). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Was nach Ablauf der Frist bleibt. -/
structure Rest where
  /-- Der Teil der persönlichen Forderung, der nicht verjährt ist, in Cent. -/
  forderungBleibtCent : Nat
  /-- Das Pfandrecht verjährt nicht (§ 1483 Satz 1): `ja`; ohne Pfand in Händen sagt § 1483 dazu nichts: `offen`. -/
  pfandrechtBleibt : Wertung
  /-- Das Einlösungsrecht des Schuldners bleibt unverjährt (§ 1483 Satz 2): `ja`; ohne Pfand in Händen `offen`. -/
  einloesungBleibt : Wertung
  deriving DecidableEq, Repr

/-- § 1483 Satz 1 bis 3: Was nach Ablauf der Verjährungsfrist bleibt. -/
def rest (l : LesartPfand) (p : Pfandlage) : Rest :=
  if p.pfandInHaenden then
    { forderungBleibtCent := (match l with
        | .wortlaut => min p.forderungCent p.pfandwertCent
        | .rechtsprechung => 0)
      pfandrechtBleibt := ja
      einloesungBleibt := ja }
  else { forderungBleibtCent := 0, pfandrechtBleibt := offen, einloesungBleibt := offen }

/-- **Befund (§ 1483 Satz 1 und 2):** Hat der Gläubiger das Pfand in Händen, verjährt das Pfandrecht nicht, und das Einlösungsrecht des Schuldners bleibt. -/
theorem in_haenden_bleibt_pfandrecht (l : LesartPfand) (p : Pfandlage) (h : p.pfandInHaenden = true) :
    (rest l p).pfandrechtBleibt = ja ∧ (rest l p).einloesungBleibt = ja := by
  cases l <;> simp [rest, h]

/-- **Befund (§ 1483 Satz 3):** Nach dem Wortlaut erlischt die Forderung nur insoweit, als sie den Pfandwert übersteigt: Es bleibt höchstens der Pfandwert und
    höchstens die Forderung. -/
theorem uebersteigender_teil_erlischt (p : Pfandlage) (h : p.pfandInHaenden = true) :
    (rest .wortlaut p).forderungBleibtCent ≤ p.pfandwertCent ∧ (rest .wortlaut p).forderungBleibtCent ≤ p.forderungCent := by
  simp [rest, h]
  omega

/-- **Befund (Spannung zu § 1483, RS0034155, RS0034160):** Nach der Rechtsprechung verjährt die persönliche Forderung ganz. -/
theorem rechtsprechung_forderung_verjaehrt (p : Pfandlage) : (rest .rechtsprechung p).forderungBleibtCent = 0 := by
  by_cases h : p.pfandInHaenden = true <;> simp [rest, h]

/-- **Befund (Spannung zu § 1483):** Die Lesarten weichen genau ab, wenn der Gläubiger das Pfand in Händen hat und Forderung und Pfandwert positiv sind. -/
theorem lesarten_pfand_weichen_ab_gdw (p : Pfandlage) :
    rest .wortlaut p ≠ rest .rechtsprechung p ↔
      (p.pfandInHaenden = true ∧ 0 < p.forderungCent ∧ 0 < p.pfandwertCent) := by
  obtain ⟨h, f, w⟩ := p
  cases h <;> simp [rest]
  omega

/-- Beispiele: Forderung 1000 Cent, Pfand 600 Cent: nach dem Wortlaut bleiben 600 Cent, nach der Rechtsprechung keine; Forderung 500 Cent, Pfand 600 Cent:
    nach dem Wortlaut bleiben 500; ohne Pfand in Händen bleibt nichts und § 1483 sagt zum Pfandrecht nichts. -/
theorem pfand_beispiele :
    (rest .wortlaut ⟨true, 1000, 600⟩).forderungBleibtCent = 600 ∧ (rest .rechtsprechung ⟨true, 1000, 600⟩).forderungBleibtCent = 0 ∧
    (rest .wortlaut ⟨true, 500, 600⟩).forderungBleibtCent = 500 ∧
    rest .wortlaut ⟨false, 1000, 600⟩ = { forderungBleibtCent := 0, pfandrechtBleibt := offen, einloesungBleibt := offen } := by decide

/-! ## Freiheitsersitzung der Dienstbarkeit (§ 1488) -/

/-- Tatsachen der Freiheitsersitzung. Keine Voreinstellungen. -/
structure Freiheit where
  /-- Tag, an dem sich der Verpflichtete der Ausübung widersetzt hat (manifeste Beeinträchtigung durch ihn, nicht durch einen Dritten; RS0037141,
      RS0034288); das Hindernis besteht seither ununterbrochen fort (RS0034241). `none`: keine Widersetzlichkeit. -/
  widersetzlichAb : Option Grundlagen.Datum
  /-- Der Berechtigte hätte das Hindernis bei gewöhnlicher Sorgfalt wahrnehmen können (RS0134632). -/
  wahrnehmbar : Bool
  /-- Tag, an dem der Berechtigte richterliche Hilfe in Anspruch nimmt (RS0034241); ohne Klage der Tag, für den gefragt wird. -/
  klage : Grundlagen.Datum
  /-- Eine Hemmung oder Unterbrechung ist behauptet, etwa ernsthafte Vergleichsverhandlungen (RS0122093). -/
  hemmungBehauptet : Bool
  deriving DecidableEq, Repr

/-- § 1488: Die Dienstbarkeit ist verjährt, wenn sich der Verpflichtete der Ausübung widersetzt und der Berechtigte durch drei aufeinander folgende
    Jahre sein Recht nicht geltend gemacht hat. Am letzten Tag der drei Jahre `nein`. Ist die Frist abgelaufen, das Hindernis aber nicht wahrnehmbar
    gewesen, bleibt das Ergebnis `offen`; ebenso, wenn der Tag der Klage vor der Widersetzlichkeit liegt (die Eingaben passen nicht zusammen). -/
def dienstbarkeitVerjaehrt (k : Fristkalender) (f : Freiheit) : Wertung :=
  match f.widersetzlichAb with
  | none => nein
  | some w =>
    if Grundlagen.Datum.lt f.klage w then offen
    else und (nicht (inFristMitHemmung k (w.plusJahre 3) f.klage f.hemmungBehauptet)) (if f.wahrnehmbar then ja else offen)

/-- **Befund (§ 1488):** Ohne Widersetzlichkeit des Verpflichteten verjährt die Dienstbarkeit nicht nach § 1488, nach noch so vielen Jahren. -/
theorem ohne_widersetzlichkeit_nie (k : Fristkalender) (f : Freiheit) (h : f.widersetzlichAb = none) : dienstbarkeitVerjaehrt k f = nein := by
  simp [dienstbarkeitVerjaehrt, h]

/-- **Befund (RS0034241):** Nimmt der Berechtigte bis zum letzten Tag der drei Jahre, diesen eingeschlossen, richterliche Hilfe in Anspruch, tritt
    die Verjährung nach § 1488 nicht ein. -/
theorem richterliche_hilfe_verhindert (k : Fristkalender) (f : Freiheit) (w : Grundlagen.Datum) (hw : f.widersetzlichAb = some w)
    (hn : Grundlagen.Datum.lt f.klage w = false) (h : Grundlagen.Datum.le f.klage (w.plusJahre 3) = true) :
    dienstbarkeitVerjaehrt k f = nein := by
  simp only [dienstbarkeitVerjaehrt, hw, hn, Bool.false_eq_true, ite_false]
  rw [bis_zum_ende_mit_hemmung k _ f.klage _ h]; rfl

/-- **Befund (§ 1488, „drey auf einander folgende Jahre“):** Bei wahrnehmbarem Hindernis ist die Dienstbarkeit genau dann sicher verjährt, wenn die drei
    Jahre abgelaufen sind. -/
theorem drei_jahre_grenze (k : Fristkalender) (f : Freiheit) (w : Grundlagen.Datum) (hw : f.widersetzlichAb = some w)
    (hn : Grundlagen.Datum.lt f.klage w = false) (hv : f.wahrnehmbar = true) :
    dienstbarkeitVerjaehrt k f = ja ↔ inFristMitHemmung k (w.plusJahre 3) f.klage f.hemmungBehauptet = nein := by
  cases hc : inFristMitHemmung k (w.plusJahre 3) f.klage f.hemmungBehauptet <;> simp [dienstbarkeitVerjaehrt, hw, hn, hv, hc, und, nicht]

/-- **Befund (RS0134632):** Ist das Hindernis nicht wahrnehmbar, bleibt das Ergebnis offen, auch wenn die Zeit verstrichen ist. -/
theorem nicht_wahrnehmbar_offen (k : Fristkalender) (f : Freiheit) (w : Grundlagen.Datum) (hw : f.widersetzlichAb = some w)
    (hn : Grundlagen.Datum.lt f.klage w = false) (hj : inFristMitHemmung k (w.plusJahre 3) f.klage f.hemmungBehauptet = nein) (hv : f.wahrnehmbar = false) :
    dienstbarkeitVerjaehrt k f = offen := by
  simp [dienstbarkeitVerjaehrt, hw, hn, hv, hj, und, nicht]

/-- Beispiele zu allen Ausgängen. Widersetzlichkeit ab 10. 6. 2024: Klage am Donnerstag, 10. 6. 2027, nicht verjährt, am 11. 6. verjährt; nicht
    wahrnehmbar oder Hemmung behauptet: `offen`. Ab 14. 7. 2026, Ende am Samstag, 14. 7. 2029: am Montag, 16. 7., nicht verjährt, am 17. 7. verjährt.
    Ab 26. 3. 2024, Ende am Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`. Ab 29. 2. 2024, Ende am Sonntag,
    28. 2. 2027: am Montag, 1. 3., nicht verjährt, am 2. 3. verjährt. Klage am Tag vor der Widersetzlichkeit `offen`, am selben Tag nicht
    verjährt. Ohne Widersetzlichkeit nie. -/
theorem freiheit_beispiele :
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, true, ⟨2027, 6, 10⟩, false⟩ = nein ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, true, ⟨2027, 6, 11⟩, false⟩ = ja ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, false, ⟨2027, 6, 11⟩, false⟩ = offen ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, true, ⟨2027, 6, 11⟩, true⟩ = offen ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2026, 7, 14⟩, true, ⟨2029, 7, 16⟩, false⟩ = nein ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2026, 7, 14⟩, true, ⟨2029, 7, 17⟩, false⟩ = ja ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 3, 26⟩, true, ⟨2027, 3, 30⟩, false⟩ = offen ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 2, 29⟩, true, ⟨2027, 3, 1⟩, false⟩ = nein ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 2, 29⟩, true, ⟨2027, 3, 2⟩, false⟩ = ja ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, true, ⟨2024, 6, 9⟩, false⟩ = offen ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨some ⟨2024, 6, 10⟩, true, ⟨2024, 6, 10⟩, false⟩ = nein ∧
    dienstbarkeitVerjaehrt (argKalender .offen) ⟨none, true, ⟨2060, 1, 2⟩, false⟩ = nein := by
  decide +kernel

end AustrianLawLean.ABGB.VerjaehrungPfandDienstbarkeit
