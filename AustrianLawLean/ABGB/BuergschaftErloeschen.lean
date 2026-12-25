import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ABGB.BuergschaftVertrag

/-!
# Erlöschen der Bürgschaft: mit der Hauptschuld, durch Zeit und nach dem Tod des Bürgen (§§ 1363, 1367 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1363 (`NOR12019108`), § 1367 (`NOR12019112`). Der Vertrag steht in `ABGB.BuergschaftVertrag` (§ 1353: Umfang), der Schutz des Bürgen in `ABGB.BuergschaftSchutz` (§ 1366: Aufhebung), die Verjährung allgemein in `ABGB.Verjaehrung`.

Zitate:
* **§ 1363 ABGB (Arten der Erlöschung der Bürgschaft):** „Die Verbindlichkeit des Bürgen hört verhältnißmäßig mit der Verbindlichkeit des Schuldners auf. Hat sich der Bürge nur auf eine gewisse Zeit verpflichtet; so haftet er nur für diesen Zeitraum. Die Entlassung eines Mitbürgen kommt diesem zwar gegen den Gläubiger; aber nicht gegen die übrigen Mitbürgen zu Statten (§. 896).“
* **§ 1367 ABGB:** „Ist der Bürgschaftsvertrag weder durch eine Hypothek, noch durch ein Faustpfand befestiget; so erlischt er binnen drey Jahren nach dem Tode des Bürgen, wenn der Gläubiger in der Zwischenzeit unterlassen hat, von dem Erben die verfallene Schuld gerichtlich oder außergerichtlich einzumahnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1363"` (17 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1367"` (4 Treffer, alle gelesen). Am 22. 12. 2026 in den Entscheidungstexten: `--entscheidungstexte --suchworte "'§ 1367 ABGB'"` (3 Treffer; 3 Ob 549/80 und 9 ObA 298/99k zur Frist gelesen, 1 Ob 565/81 betrifft § 1409). Nicht abgefragt: die übrigen sieben Treffer zu § 1363, VwGH und VfGH.
* **§ 1363, OGH RS0032155** (`ECLI:AT:OGH0002:1974:RS0032155`, 2 Ob 237/74 u. a.; zuletzt 27. 4. 2026): »Bürgschaften können ohne Rücksicht auf die Dauer des zu befestigenden Rechtsgeschäftes zeitlich begrenzt werden.« **RS0032272** (`ECLI:AT:OGH0002:1973:RS0032272`, 5 Ob 57/73 u. a.; zuletzt 27. 4. 2026): Bankgarantien seien üblicherweise befristet, »aber auch Bürgschaften können zeitlich begrenzt werden«.
* **§ 1363, OGH RS0111691** (`ECLI:AT:OGH0002:1999:RS0111691`, 1 Ob 326/98t u. a.; zuletzt 27. 2. 2025): »Eine Bürgschaft als Dauerschuldverhältnis kann entweder durch ordentliche oder durch außerordentliche Kündigung mit der Wirkung ex nunc beendet werden. Eine Bürgschaft auf unbestimmte Zeit kann nach angemessener Dauer aufgelöst werden, es sei denn, die Bürgenhaftung wäre unwiderruflich übernommen worden, was deren Beendigung nur mehr aus wichtigen Gründen zuließe.«
* **§ 1363, OGH RS0032209** (`ECLI:AT:OGH0002:1981:RS0032209`, 1 Ob 599/81 u. a.; zuletzt 29. 11. 2021): »Die Bürgschaftsschuld verjährt ohne Rücksicht auf die für die Hauptschuld geltende Verjährung in dreißig Jahren und nur bei tatsächlicher früherer Verjährung der Hauptschuld mit dieser«; eine Unterbrechung der Verjährung gegen den Hauptschuldner müsse der Bürge innerhalb der dreißigjährigen Verjährungsfrist gegen sich gelten lassen. **RS0032296** (`ECLI:AT:OGH0002:1933:RS0032296`, 3 Ob 1124/32 u. a.; zuletzt 23. 10. 2018): »Die Verpflichtung aus der Bürgschaft verjährt in dreißig Jahren; sie erlischt aber, wenn die Hauptschuld infolge Ablaufs einer kürzeren Verjährungsfrist erloschen ist.«
* **§ 1363, OGH RS0013962** (`ECLI:AT:OGH0002:1979:RS0013962`, 5 Ob 569/79 u. a.; zuletzt 30. 3. 2022): Die bloße Bekundung der auf der (irrigen) Annahme einer vollständigen Tilgung der verbürgten Hauptschuld beruhenden Rechtsmeinung, der Bürge werde im Hinblick auf seine Zahlung aus der Haftung entlassen, sei als Wissenserklärung zu beurteilen. Siehe Spannungen.
* **§ 1363, OGH RS0017488** (`ECLI:AT:OGH0002:1983:RS0017488`, 1 Ob 772/82, 7 Ob 201/06v; 27. 9. 2006): Dem Bürgen (und Zahler) stehe ein Regressrecht nicht nur gegen den Mitbürgen, sondern auch gegen den zu, der der Schuld eines anderen zu Sicherungszwecken als Mitschuldner beigetreten ist; dieser Regressanspruch werde durch die Entlassung dieses Mitschuldners aus der Haftung durch den Gläubiger nicht berührt. Das trägt den Gedanken von Satz 3 in `entlassungWirkt`.
* **§ 1363, OGH RS0016906, RS0087235, RS0109452** (je gelesen): Klausel im Vertragsformblatt, der Kreditgeber dürfe dem Kreditnehmer auch ohne Wissen des Bürgen Stundung oder Laufzeitverlängerung gewähren, bedeute im Regelfall keine gröbliche Benachteiligung (RS0016906); Verzicht auf eine dingliche Haftung (RS0087235, siehe `ABGB.BuergschaftSchutz`); Vollstreckung des Urteils auf Befreiung des Bürgen und Zahlers nach § 353 EO (RS0109452). Nicht modelliert.
* **§ 1367, OGH RS0032352** (`ECLI:AT:OGH0002:1980:RS0032352`, 3 Ob 549/80; 11. 6. 1980): »Bei der Bestimmung des § 1367 handelt es sich nicht um eine Verjährungsfrist, innerhalb welcher der Gläubiger sein an sich zeitlich unbeschränktes Recht geltend machen müßte, sondern um eine unter bestimmten Voraussetzungen eintretende gesetzliche Befristung des Gläubigerrechtes.« **RS0032358** (`ECLI:AT:OGH0002:1980:RS0032358`, 3 Ob 549/80, 9 ObA 298/99k; 15. 12. 1999): Verfristung nach § 1367 und Verjährung seien »zwei verschiedene Rechtseinrichtungen mit unterschiedlichen Voraussetzungen und Folgen«; der Einwand des Erlöschens nach § 1367 könne nicht als allgemeiner Verjährungseinwand aufgefasst werden. **RS0032354** (`ECLI:AT:OGH0002:1980:RS0032354`, 3 Ob 549/80; 11. 6. 1980): »§1367 ABGB findet auf die Wechselbürgschaft keine Anwendung.«
* **§ 1367, OGH RS0032209**: siehe zu § 1363 (auch zu § 1367 verzeichnet).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1363 Satz 1 sagt, die Verbindlichkeit des Bürgen höre „verhältnißmäßig“ mit der des Schuldners auf. Ob das heißt, die Haftung sei höchstens so hoch wie der Rest der Hauptschuld, oder ob eine anteilige Kürzung gemeint ist, sagt der Wortlaut nicht; das Modell nimmt den Höchstbetrag (Rest der Hauptschuld) und verwendet `haftungCent` aus `ABGB.BuergschaftVertrag`.
* § 1363 Satz 2 sagt, der auf eine gewisse Zeit verpflichtete Bürge hafte „nur für diesen Zeitraum“; ob die Haftung am letzten Tag des Zeitraums noch besteht, sagt der Wortlaut nicht. Das Modell lässt den Fall des Zeitpunkts auf der Grenze offen (`haftetZeitpunkt`).
* § 1367 sagt „binnen drey Jahren nach dem Tode“; das Modell rechnet drei Jahre in Kalendertagen ab dem Todestag (§§ 902, 903 ABGB); eine Einmahnung am letzten Tag ist noch „in der Zwischenzeit“. OGH 3 Ob 549/80 (11. 6. 1980, `JJT_19800611_OGH0002_0030OB00549_8000000_000`): Die ungesicherte Bürgschaftsschuld erlischt drei Jahre nach dem Tod des Bürgen, »wenn sie vom Gläubiger nicht vorher gegenüber dem Erben eingemahnt wurde«; bei fristgerechter Mahnung dauere die Haftung des Erben »ohne die angeführte zeitliche Beschränkung fort«.
* § 1367 verlangt die Einmahnung der „verfallene[n] Schuld“. Was gilt, wenn die Schuld in den drei Jahren gar nicht fällig wird, sagt der Wortlaut nicht; das Modell gibt dann nach dem Ende `offen`, auch wenn der Erbe eingemahnt wurde.
* § 1367 verlangt die Einmahnung „in der Zwischenzeit“ und „von dem Erben“; eine Einmahnung vor dem Todestag zählt im Modell nicht.
* § 1367 sagt nicht, ob bei der außergerichtlichen Einmahnung der Tag der Absendung oder des Zugangs zählt; das Modell nimmt den Tag der Einmahnung als Eingabe.
* Fällt der letzte Tag des § 1367 auf einen Samstag, Sonntag oder Feiertag, genügt im Modell die Einmahnung am nächsten Werktag. Das ist eine Folgerung: für Sonntag und Feiertag aus § 903 Satz 3 ABGB (`NOR12018627`), der auch für gesetzliche Fristen gilt (OGH 6 Ob 575/94, siehe `Grundlagen.MaterielleFrist`), für den Samstag aus Art 5 EuFrÜb (`NOR12010626`); eine Entscheidung gerade zu dieser Frist ist nicht gefunden. Auch ob eine Hemmung wirkt, ist nicht entschieden (RS0032352: keine Verjährungsfrist); ist sie behauptet, bleibt das Ergebnis nach dem Ende `offen`.
* § 1367 sagt „von dem Erben die verfallene Schuld“: ob die Einmahnung bei jedem von mehreren Erben nötig ist, sagt der Wortlaut nicht; das Modell nimmt die Einmahnung beim Erben als Eingabe.

### § 1367: Bürge und Zahler
**Art:** Höchstgericht

**Wortlaut:** § 1367 (`NOR12019112`) nimmt nur den durch Hypothek oder Faustpfand befestigten Vertrag aus. Vom „Bürgen und Zahler“ (§ 1357) sagt er nichts.

**Rechtsprechung:** OGH 3 Ob 549/80 (11. 6. 1980): § 1367 gelte »zufolge der ausdrücklichen Anordnung des Hofdekretes vom 19. September 1837, JGS 1839/229« auch nicht für die Erben jener Bürgen, die sich als »Bürge und Zahler« oder als »Bürge zur ungeteilten Hand« verpflichtet haben. Das trägt dort nur die Begründung zur Wechselbürgschaft.

**Geltung des Hofdekrets:** Das Erste Bundesrechtsbereinigungsgesetz (BGBl. I Nr. 191/1999) hebt einfache Gesetze und Verordnungen aus der Zeit vor 1946 mit Ablauf des 31. Dezember 1999 auf, wenn sie nicht in seinem Anhang stehen (§ 1). Das Hofdekret steht nicht im Anhang; andere Hofdekrete zum ABGB stehen dort eigens. Nach § 5 Abs 1 gilt es nur mehr für Sachverhalte vor dem 1. Jänner 2000. Eine Entscheidung zu § 1367 und dem Bürgen und Zahler nach 1999 ist nicht gefunden (Entscheidungstexte der Justiz, 22. 12. 2026).

**Modell:** `LesartZahler` hat zwei Lesarten: Nach `.wortlaut` gilt § 1367 auch für den Bürgen und Zahler, weil das Hofdekret aufgehoben ist. Nach `.ausgenommen` bleibt er ausgenommen, etwa weil das Hofdekret nur klarstellte, was aus § 1357 ohnehin folgt, oder weil die Bürgschaft aus der Zeit davor stammt. `erloschenNachTod` gibt `offen`, wo sie abweichen (`zahler_beispiele`). Enden die drei Jahre vor 2000, gilt die Ausnahme in beiden Lesarten.

**Offene Frage der Rechtsprechung (nicht entschieden):** RS0013962 beurteilt die Bekundung, der Bürge werde nach der Zahlung (irrig) aus der Haftung entlassen, als Wissenserklärung; RS0032348 (`ABGB.BuergschaftSchutz`) sagt zur Erklärung der Entlassung oder des Erlöschens, sie sei eine Willenserklärung. Wie beide zusammenpassen, wurde nicht untersucht; das Modell führt die Frage nicht.

### § 1363: Verjährung der Bürgschaftsschuld nach dreißig Jahren
**Art:** Ergänzung

**Wortlaut:** § 1363 nennt als Arten der Erlöschung nur das verhältnismäßige Erlöschen mit der Hauptschuld, die Befristung und die Entlassung eines Mitbürgen; eine Verjährung der Bürgschaftsschuld nennt er nicht (`NOR12019108`).

**Rechtsprechung:** OGH RS0032209: »Die Bürgschaftsschuld verjährt ohne Rücksicht auf die für die Hauptschuld geltende Verjährung in dreißig Jahren und nur bei tatsächlicher früherer Verjährung der Hauptschuld mit dieser«. RS0032296: Sie erlösche, wenn die Hauptschuld durch eine kürzere Verjährungsfrist erloschen ist.

**Modell:** Beide Lesarten sind als `LesartZeit` geführt (`lesarten_zeit_weichen_nur_nach_dreissig_jahren_ab`, `lesarten_zeit_beispiel`).

### § 1363: Kündigung der Bürgschaft als Dauerschuldverhältnis
**Art:** Ergänzung

**Wortlaut:** § 1363 Satz 2 nennt die Verpflichtung „auf eine gewisse Zeit“; von einer Kündigung ist nicht die Rede (`NOR12019108`).

**Rechtsprechung:** OGH RS0111691: Die Bürgschaft als Dauerschuldverhältnis könne durch ordentliche oder außerordentliche Kündigung mit der Wirkung ex nunc beendet werden; die Bürgschaft auf unbestimmte Zeit nach angemessener Dauer, außer bei unwiderruflicher Übernahme, dann nur aus wichtigen Gründen.

**Modell:** Beide Lesarten sind als `LesartBeendigung` geführt (`lesarten_beendigung_weichen_nur_bei_kuendigung_ab`, `lesarten_beendigung_beispiel`).

## Befunde

* **§ 1363: Die Haftung des Bürgen endet mit der Hauptschuld (`haftung_endet_mit_hauptschuld`); die Haftung nach Befristung besteht im Zeitraum, nicht danach, auf der Grenze bleibt sie offen (`befristung_zeitraum`, `befristung_grenze_offen`); die Entlassung eines Mitbürgen wirkt gegenüber dem Gläubiger, nicht gegenüber den übrigen Mitbürgen (`entlassung_nur_gegenueber_glaeubiger`); Lesarten zur Verjährung und zur Kündigung, siehe Spannungen.**
* **§ 1367: Die Bürgschaft erlischt mit Ablauf des letzten Tages der drei Jahre nach dem Tod des Bürgen, wenn sie keine Wechselbürgschaft und nicht durch Hypothek oder Faustpfand befestigt ist, der Bürge nicht Bürge und Zahler war (sonst `offen`), die Schuld verfallen ist und der Gläubiger den Erben nicht eingemahnt hat (`erloschen_nach_tod_voraussetzungen`); eine Einmahnung am letzten Tag ist rechtzeitig, eine spätere hilft nicht mehr (`einmahnung_in_der_frist`, `erloschen_nach_tod_kalender`); fehlt eine der Bedingungen, ist die Bürgschaft nicht oder nicht sicher erloschen (`erloschen_nach_tod_grenzen`, `ohne_ablauf_kein_erloeschen`); bei Wechselbürgschaft gilt § 1367 nicht (`wechselbuergschaft_nicht_erfasst`); die Verfristung ist keine Verjährung (`verfristung_kein_verjaehrungseinwand`).**
* **Nicht-Leerheit:** `erloeschen_beispiele`, `lesarten_zeit_beispiel` und `erloschen_nach_tod_grenzen` erreichen jeden Ausgang der Entscheidungsfunktionen.

**Annahmen:** (1) Die Tatsachen (Hauptschuld, Zeit, Befristung, Einmahnung, Befestigung) sind Eingaben. (2) „Angemessene Dauer“ und „wichtiger Grund“ sind Wertungen (`ja`, `nein`, `offen`). (3) Die Befristung nach § 1363 Satz 2 zählt Tage als natürliche Zahlen; die dreißig Jahre (RS0032209) und die drei Jahre des § 1367 rechnen in Kalendertagen. Den Beginn der dreißig Jahre nennt RS0032209 nicht; die Fälligkeit ist eine Folgerung aus § 1478 ABGB und Eingabe. Eine Klage am letzten Tag ist rechtzeitig, erst am Tag danach ist verjährt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist die Klage am nächsten Werktag rechtzeitig (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `Grundlagen.MaterielleFrist`); der Karfreitag bleibt `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen`. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. (4) Die Verjährung der Hauptschuld ist Eingabe: das Erlöschen der Hauptschuld, gleich aus welchem Grund, beendet die Bürgschaft. (5) Die Befestigung nach § 1367 durch Hypothek oder Faustpfand ist ein einziges Merkmal (Eingabe).

## Nicht modelliert

* § 1363: Anrechnung von Teilzahlungen (siehe `ABGB.BuergschaftVertrag`), Klauseln im Formblatt (RS0016906), Verzicht auf eine dingliche Haftung (RS0087235), Vollstreckung auf Befreiung des Bürgen (RS0109452), die übrigen sieben nicht abgefragten Treffer, die Unterbrechung der Verjährung gegen den Hauptschuldner im Einzelnen (RS0032209; als Behauptung in `buergschaftErloschenDurchZeit`), Regress gegen den Mitschuldner im Einzelnen (RS0017488, siehe `ABGB.BuergschaftRueckgriff`), Garantie und Patronatserklärung.
* § 1367: mehrere Erben, Inhalt der Einmahnung, Wirkung der Befestigung im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1363, 1367 ABGB, OGH RS0032155, RS0111691, RS0032209, RS0032358 | `haftung_endet_mit_hauptschuld`, `lesarten_zeit_beispiel`, `erloschen_nach_tod_grenzen`, `wechselbuergschaft_nicht_erfasst`, `zahler_beispiele`

namespace AustrianLawLean.ABGB.BuergschaftErloeschen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.BuergschaftVertrag
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Erlöschen mit der Hauptschuld (§ 1363 Satz 1 ABGB) -/

/-- § 1363 Satz 1: Die Verbindlichkeit des Bürgen hört „verhältnißmäßig mit der Verbindlichkeit des Schuldners“ auf: Sie ist höchstens so hoch wie der Rest der Hauptschuld (Cent) und höchstens der vereinbarte Höchstbetrag. -/
def haftungNachTilgungCent (hoechstbetragCent restHauptschuldCent : Nat) : Nat := haftungCent hoechstbetragCent restHauptschuldCent

/-- **Befund (§ 1363 Satz 1):** Ist die Hauptschuld erloschen (Rest 0), haftet der Bürge nicht mehr; je weniger Hauptschuld übrig ist, desto weniger haftet er höchstens. -/
theorem haftung_endet_mit_hauptschuld (h r r' : Nat) (hr : r ≤ r') :
    haftungNachTilgungCent h 0 = 0 ∧ haftungNachTilgungCent h r ≤ haftungNachTilgungCent h r' := by
  simp only [haftungNachTilgungCent, haftungCent]
  omega

/-! ## Befristung (§ 1363 Satz 2 ABGB) -/

/-- § 1363 Satz 2: Hat sich der Bürge nur auf eine gewisse Zeit verpflichtet, haftet er nur für diesen Zeitraum. `ende`: letzter Tag des Zeitraums; `zeitpunkt`: Tag der Frage. Auf der Grenze sagt der Wortlaut nichts (offen); ohne Befristung gibt es kein Ende. -/
def haftetZeitpunkt (ende : Option Nat) (zeitpunkt : Nat) : Wertung :=
  match ende with
  | none => .ja
  | some e => if zeitpunkt < e then .ja else if zeitpunkt = e then .offen else .nein

/-- **Befund (§ 1363 Satz 2):** Vor dem Ende der Frist haftet der Bürge, danach nicht; ohne Befristung immer. -/
theorem befristung_zeitraum :
    haftetZeitpunkt (some 100) 99 = .ja ∧ haftetZeitpunkt (some 100) 101 = .nein ∧ haftetZeitpunkt none 1000000 = .ja := by decide

/-- **Befund (§ 1363 Satz 2, Grenze):** Auf dem Tag des Endes lässt der Wortlaut die Frage offen. -/
theorem befristung_grenze_offen : haftetZeitpunkt (some 100) 100 = .offen := by decide

/-- Wie das Erlöschen durch Zeit gelesen wird. -/
inductive LesartZeit where
  /-- Nur der Wortlaut des § 1363: Befristung und Erlöschen mit der Hauptschuld, keine eigene Verjährung. -/
  | nurWortlaut
  /-- Mit der Verjährung der Bürgschaftsschuld nach dreißig Jahren (RS0032209, RS0032296). -/
  | mitDreissigJahren
  deriving DecidableEq, Repr

/-- Ist die Bürgschaftsschuld am Tag `tag` erloschen oder verjährt? `tag`: Tag der Klage gegen den Bürgen; `faelligkeit`: Beginn der dreißig Jahre;
    `hauptschuldErloschen`: die Hauptschuld ist erloschen, gleich aus welchem Grund (auch durch kürzere Verjährung, RS0032296);
    `hemmungBehauptet`: Hemmung oder Unterbrechung, auch die gegen den Hauptschuldner (RS0032209). Am letzten Tag der dreißig Jahre `nein`. -/
def buergschaftErloschenDurchZeit (k : Fristkalender) (l : LesartZeit) (faelligkeit tag : Grundlagen.Datum)
    (hauptschuldErloschen hemmungBehauptet : Bool) : Wertung :=
  if hauptschuldErloschen then .ja
  else match l with
    | .nurWortlaut => .nein
    | .mitDreissigJahren => (inFristMitHemmung k (faelligkeit.plusJahre 30) tag hemmungBehauptet).nicht

/-- **Befund (Lesarten zu § 1363):** Die Lesarten weichen nur ab, wenn die Hauptschuld nicht erloschen ist und der letzte Tag der dreißig Jahre
    vorbei ist. -/
theorem lesarten_zeit_weichen_nur_nach_dreissig_jahren_ab (k : Fristkalender) (f t : Grundlagen.Datum) (e u : Bool)
    (h : buergschaftErloschenDurchZeit k .nurWortlaut f t e u ≠ buergschaftErloschenDurchZeit k .mitDreissigJahren f t e u) :
    e = false ∧ Grundlagen.Datum.le t (f.plusJahre 30) = false := by
  cases e with
  | true => exact absurd rfl h
  | false =>
    refine ⟨rfl, ?_⟩
    cases hle : Grundlagen.Datum.le t (f.plusJahre 30) with
    | false => rfl
    | true =>
      refine absurd ?_ h
      simp [buergschaftErloschenDurchZeit, bis_zum_ende_mit_hemmung k _ t u hle, nicht]

/-- **Befund (Lesarten zu § 1363), Nicht-Leerheit und Grenze:** Fälligkeit am 10. 6. 1997. Klage am Donnerstag, 10. 6. 2027: nach beiden Lesarten nicht
    erloschen; am 11. 6. 2027 nur nach der zweiten verjährt, bei behaupteter Unterbrechung `offen`. Ist die Hauptschuld erloschen, nach beiden
    Lesarten `ja`. Fälligkeit am 14. 7. 1999, Ende am Samstag, 14. 7. 2029: am Montag, 16. 7., nicht verjährt, am 17. 7. verjährt. -/
theorem lesarten_zeit_beispiel :
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1997, 6, 10⟩ ⟨2027, 6, 10⟩ false false = .nein ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1997, 6, 10⟩ ⟨2027, 6, 11⟩ false false = .ja ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1997, 6, 10⟩ ⟨2027, 6, 11⟩ false true = .offen ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .nurWortlaut ⟨1997, 6, 10⟩ ⟨2027, 6, 11⟩ false false = .nein ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .nurWortlaut ⟨1997, 6, 10⟩ ⟨1997, 6, 10⟩ true false = .ja ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1997, 6, 10⟩ ⟨1997, 6, 10⟩ true false = .ja ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1999, 7, 14⟩ ⟨2029, 7, 16⟩ false false = .nein ∧
    buergschaftErloschenDurchZeit (argKalender .offen) .mitDreissigJahren ⟨1999, 7, 14⟩ ⟨2029, 7, 17⟩ false false = .ja := by
  decide +kernel

/-! ## Kündigung der Dauerbürgschaft (RS0111691) -/

/-- Wie die Beendigung durch Kündigung gelesen wird. -/
inductive LesartBeendigung where
  /-- Nur der Wortlaut: Befristung und Erlöschen mit der Hauptschuld, keine Kündigung. -/
  | nurWortlaut
  /-- Mit der Kündigung nach RS0111691. -/
  | mitKuendigung
  deriving DecidableEq, Repr

/-- Wie gekündigt wird. -/
inductive Kuendigung where
  /-- Ordentliche Kündigung: bei Bürgschaft auf unbestimmte Zeit nach angemessener Dauer, außer bei unwiderruflicher Übernahme. -/
  | ordentlich
  /-- Außerordentliche Kündigung aus wichtigem Grund. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- RS0111691: Kann die Bürgschaft durch Kündigung ex nunc beendet werden? `aufUnbestimmteZeit`: die Bürgschaft ist nicht befristet; `angemesseneDauer`, `wichtigerGrund`: Wertungen; `unwiderruflich`: die Bürgenhaftung wurde unwiderruflich übernommen. -/
def kuendigungMoeglich (l : LesartBeendigung) (k : Kuendigung) (aufUnbestimmteZeit unwiderruflich : Bool)
    (angemesseneDauer wichtigerGrund : Wertung) : Wertung :=
  match l with
  | .nurWortlaut => .nein
  | .mitKuendigung =>
    match k with
    | .ausserordentlich => wichtigerGrund
    | .ordentlich => und (ofBool (aufUnbestimmteZeit && !unwiderruflich)) angemesseneDauer

/-- **Befund (Lesarten zu § 1363):** Die Lesarten weichen nur bei möglicher Kündigung ab: Nach dem Wortlaut gibt es keine, nach der Rechtsprechung die außerordentliche aus wichtigem Grund und die ordentliche unter den genannten Bedingungen. -/
theorem lesarten_beendigung_weichen_nur_bei_kuendigung_ab (k : Kuendigung) (u w : Bool) (d g : Wertung)
    (h : kuendigungMoeglich .nurWortlaut k u w d g ≠ kuendigungMoeglich .mitKuendigung k u w d g) :
    kuendigungMoeglich .mitKuendigung k u w d g ≠ .nein := by
  simp only [kuendigungMoeglich] at h ⊢
  intro hc
  exact h hc.symm

/-- **Befund (RS0111691), Nicht-Leerheit und Grenzen:** Die ordentliche Kündigung der unbefristeten Bürgschaft nach angemessener Dauer ist möglich; bei unwiderruflicher Übernahme nicht, dann nur außerordentlich aus wichtigem Grund; ohne die Lesart nie. -/
theorem lesarten_beendigung_beispiel :
    kuendigungMoeglich .mitKuendigung .ordentlich true false .ja .nein = .ja ∧
    kuendigungMoeglich .mitKuendigung .ordentlich true true .ja .nein = .nein ∧
    kuendigungMoeglich .mitKuendigung .ausserordentlich true true .ja .ja = .ja ∧
    kuendigungMoeglich .mitKuendigung .ordentlich false false .ja .nein = .nein ∧
    kuendigungMoeglich .mitKuendigung .ordentlich true false .offen .nein = .offen ∧
    kuendigungMoeglich .nurWortlaut .ausserordentlich true true .ja .ja = .nein := by
  decide

/-! ## Entlassung eines Mitbürgen (§ 1363 Satz 3 ABGB) -/

/-- Gegen wen die Wirkung der Entlassung eines Mitbürgen geprüft wird. -/
inductive Gegenueber where
  /-- Der Gläubiger. -/
  | glaeubiger
  /-- Die übrigen Mitbürgen. -/
  | uebrigeMitbuergen
  deriving DecidableEq, Repr

/-- § 1363 Satz 3: Die Entlassung eines Mitbürgen kommt diesem „gegen den Gläubiger; aber nicht gegen die übrigen Mitbürgen zu Statten“. -/
def entlassungWirkt : Gegenueber → Bool
  | .glaeubiger => true
  | .uebrigeMitbuergen => false

/-- **Befund (§ 1363 Satz 3):** Der Entlassene ist gegenüber dem Gläubiger frei, den übrigen Mitbürgen gegenüber nicht. -/
theorem entlassung_nur_gegenueber_glaeubiger :
    entlassungWirkt .glaeubiger = true ∧ entlassungWirkt .uebrigeMitbuergen = false := by decide

/-! ## Erlöschen nach dem Tod des Bürgen (§ 1367 ABGB) -/

/-- Tatsachen zu § 1367. Keine Voreinstellungen. -/
structure Todesfall where
  /-- Wechselbürgschaft: § 1367 gilt nicht (RS0032354). -/
  wechselbuergschaft : Bool
  /-- Der Verstorbene hat sich als „Bürge und Zahler“ oder „zur ungeteilten Hand“ verpflichtet (§ 1357; siehe die Spannung zu § 1367). -/
  buergeUndZahler : Bool
  /-- Der Vertrag ist durch eine Hypothek oder ein Faustpfand befestigt. -/
  befestigtDurchPfand : Bool
  /-- Die Schuld wurde in den drei Jahren nach dem Tod fällig oder war es schon („verfallene Schuld“). -/
  schuldVerfallen : Bool
  /-- Todestag des Bürgen. -/
  tod : Grundlagen.Datum
  /-- Tag, an dem der Gläubiger den Erben gerichtlich oder außergerichtlich eingemahnt hat; `none`: nicht eingemahnt. -/
  eingemahntAm : Option Grundlagen.Datum
  /-- Eine Hemmung oder Unterbrechung der drei Jahre ist behauptet. -/
  hemmungBehauptet : Bool
  deriving DecidableEq, Repr

/-- Gilt § 1367 auch für den Bürgen und Zahler? (Spannung im Dateikopf.) -/
inductive LesartZahler where
  /-- Ja: Der Wortlaut nimmt ihn nicht aus, das Hofdekret JGS 1839/229 ist seit 2000 aufgehoben. -/
  | wortlaut
  /-- Nein, wie nach OGH 3 Ob 549/80. -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Der Tag, an dem die Frist des § 1367 geprüft wird: der Tag der Einmahnung, wenn sie vom Todestag an und bis zum Tag `tag` geschehen ist und
    die Schuld verfallen war, sonst `tag`. -/
def pruefTag (s : Todesfall) (tag : Grundlagen.Datum) : Grundlagen.Datum :=
  match s.eingemahntAm with
  | none => tag
  | some m => if s.schuldVerfallen && Grundlagen.Datum.le s.tod m && Grundlagen.Datum.le m tag then m else tag

/-- Ist der Bürge und Zahler von § 1367 ausgenommen? Enden die drei Jahre vor 2000, in jeder Lesart (Hofdekret JGS 1839/229), sonst nur nach
    `LesartZahler.ausgenommen`. -/
def zahlerAusgenommen (l : LesartZahler) (s : Todesfall) : Bool :=
  s.buergeUndZahler && (decide ((s.tod.plusJahre 3).jahr < 2000) || l == .ausgenommen)

/-- § 1367 nach einer Lesart zum Bürgen und Zahler: Ist die Bürgschaft am Tag `tag` erloschen? Weder durch Hypothek noch durch Faustpfand
    befestigt, erlischt sie drei Jahre nach dem Tod des Bürgen, wenn der Gläubiger den Erben bis dahin nicht eingemahnt hat. Am letzten Tag
    `nein`. Wurde die Schuld nicht fällig, ist das Ergebnis nach dem Ende `offen`, mit und ohne Einmahnung. -/
def erloschenNachTodLesart (l : LesartZahler) (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum) : Wertung :=
  if s.wechselbuergschaft || s.befestigtDurchPfand || zahlerAusgenommen l s then .nein
  else (inFristMitHemmung k (s.tod.plusJahre 3) (pruefTag s tag) (s.hemmungBehauptet || !s.schuldVerfallen)).nicht

/-- § 1367: Ist die Bürgschaft am Tag `tag` erloschen? Das Ergebnis beider Lesarten zum Bürgen und Zahler, `offen`, wenn sie abweichen. -/
def erloschenNachTod (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum) : Wertung :=
  if erloschenNachTodLesart .wortlaut k s tag = erloschenNachTodLesart .ausgenommen k s tag then erloschenNachTodLesart .wortlaut k s tag
  else .offen

/-- Beispieldaten: Der Bürge starb am 10. 6. 2024, keine Wechselbürgschaft, nicht als Bürge und Zahler, keine Befestigung, die Schuld ist fällig, keine Einmahnung. -/
def todJuni2024 : Todesfall :=
  { wechselbuergschaft := false, buergeUndZahler := false, befestigtDurchPfand := false, schuldVerfallen := true, tod := ⟨2024, 6, 10⟩,
    eingemahntAm := none, hemmungBehauptet := false }

/-- **Befund (§ 1367):** Sind alle Voraussetzungen erfüllt, ist die Bürgschaft am Tag nach den drei Jahren (11. 6. 2027) erloschen, am letzten Tag
    (Donnerstag, 10. 6. 2027) noch nicht. -/
theorem erloschen_nach_tod_voraussetzungen :
    erloschenNachTod (argKalender .offen) todJuni2024 ⟨2027, 6, 11⟩ = .ja ∧
    erloschenNachTod (argKalender .offen) todJuni2024 ⟨2027, 6, 10⟩ = .nein := by decide +kernel

/-- **Befund (§ 1367, Grenzen beidseitig):** Zehn Jahre nach dem Tod: Mit Befestigung, als Wechselbürgschaft oder nach einer Einmahnung am letzten Tag
    (10. 6. 2027) ist die Bürgschaft nicht erloschen; eine Einmahnung am 11. 6. 2027 kommt zu spät. War die Schuld nicht fällig oder ist eine
    Hemmung behauptet, ist das Ergebnis `offen`, bei der nicht fälligen Schuld auch nach einer Einmahnung am 10. 6. 2026. Eine Einmahnung am
    Todestag zählt, eine vom Vortag nicht. -/
theorem erloschen_nach_tod_grenzen :
    erloschenNachTod (argKalender .offen) { todJuni2024 with befestigtDurchPfand := true } ⟨2034, 6, 12⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with wechselbuergschaft := true } ⟨2034, 6, 12⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with eingemahntAm := some ⟨2027, 6, 10⟩ } ⟨2034, 6, 12⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with eingemahntAm := some ⟨2027, 6, 11⟩ } ⟨2034, 6, 12⟩ = .ja ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with schuldVerfallen := false } ⟨2034, 6, 12⟩ = .offen ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with schuldVerfallen := false, eingemahntAm := some ⟨2026, 6, 10⟩ } ⟨2034, 6, 12⟩ = .offen ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with schuldVerfallen := false, eingemahntAm := some ⟨2026, 6, 10⟩ } ⟨2027, 6, 10⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with eingemahntAm := some ⟨2024, 6, 10⟩ } ⟨2034, 6, 12⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with eingemahntAm := some ⟨2024, 6, 9⟩ } ⟨2034, 6, 12⟩ = .ja ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with hemmungBehauptet := true } ⟨2034, 6, 12⟩ = .offen := by decide +kernel

/-- **Beispiele (§ 1367, freier letzter Tag):** Tod am 14. 7. 2026, die drei Jahre enden am Samstag, 14. 7. 2029: Einmahnung am Montag, 16. 7.,
    rechtzeitig, am 17. 7. zu spät. Tod am 26. 3. 2024, Ende am Karfreitag, 26. 3. 2027: Einmahnung am Dienstag nach Ostern `offen`. Eine erst
    künftige Einmahnung zählt am gefragten Tag nicht. Tod am 29. 2. 2024, Ende am Sonntag, 28. 2. 2027: am Montag, 1. 3., nicht erloschen, am
    2. 3. erloschen. -/
theorem erloschen_nach_tod_kalender :
    erloschenNachTod (argKalender .offen) { todJuni2024 with tod := ⟨2026, 7, 14⟩, eingemahntAm := some ⟨2029, 7, 16⟩ } ⟨2030, 1, 2⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with tod := ⟨2026, 7, 14⟩, eingemahntAm := some ⟨2029, 7, 17⟩ } ⟨2030, 1, 2⟩ = .ja ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with tod := ⟨2024, 3, 26⟩, eingemahntAm := some ⟨2027, 3, 30⟩ } ⟨2030, 1, 2⟩ = .offen ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with eingemahntAm := some ⟨2028, 1, 3⟩ } ⟨2027, 6, 10⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with tod := ⟨2024, 2, 29⟩ } ⟨2027, 3, 1⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with tod := ⟨2024, 2, 29⟩ } ⟨2027, 3, 2⟩ = .ja := by decide +kernel

/-- **Beispiele (Spannung zu § 1367, Bürge und Zahler):** Tod am 10. 6. 2024: am 11. 6. 2027 nach dem Wortlaut erloschen, nach der Ausnahme nicht, also
    `offen`; am letzten Tag und nach rechtzeitiger Einmahnung in beiden Lesarten nicht erloschen. Tod am 10. 6. 1996: Die drei Jahre endeten vor
    2000, die Ausnahme galt, nicht erloschen. Tod am 10. 6. 1997 (Ende 2000): `offen`. -/
theorem zahler_beispiele :
    erloschenNachTodLesart .wortlaut (argKalender .offen) { todJuni2024 with buergeUndZahler := true } ⟨2027, 6, 11⟩ = .ja ∧
    erloschenNachTodLesart .ausgenommen (argKalender .offen) { todJuni2024 with buergeUndZahler := true } ⟨2027, 6, 11⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with buergeUndZahler := true } ⟨2027, 6, 11⟩ = .offen ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with buergeUndZahler := true } ⟨2027, 6, 10⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with buergeUndZahler := true, eingemahntAm := some ⟨2027, 6, 10⟩ } ⟨2034, 6, 12⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with buergeUndZahler := true, tod := ⟨1996, 6, 10⟩ } ⟨2027, 6, 11⟩ = .nein ∧
    erloschenNachTod (argKalender .offen) { todJuni2024 with buergeUndZahler := true, tod := ⟨1997, 6, 10⟩ } ⟨2027, 6, 11⟩ = .offen := by decide +kernel

/-- **Befund (Lesarten zu § 1367):** Die Lesarten weichen nur beim Bürgen und Zahler ab. -/
theorem lesarten_zahler_weichen_nur_beim_zahler_ab (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum)
    (h : erloschenNachTodLesart .wortlaut k s tag ≠ erloschenNachTodLesart .ausgenommen k s tag) : s.buergeUndZahler = true := by
  cases hb : s.buergeUndZahler with
  | true => rfl
  | false => exact absurd (by simp [erloschenNachTodLesart, zahlerAusgenommen, hb]) h

/-- Hilfssatz: Sind beide Lesarten `nein`, ist es auch das Ergebnis. -/
theorem erloschenNachTod_nein (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum)
    (h : ∀ l, erloschenNachTodLesart l k s tag = .nein) : erloschenNachTod k s tag = .nein := by
  simp [erloschenNachTod, h]

/-- **Befund (§ 1367):** Bis zum letzten Tag der drei Jahre, diesen eingeschlossen, erlischt die Bürgschaft ohne Einmahnung in keinem Fall. -/
theorem ohne_ablauf_kein_erloeschen (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum) (hn : s.eingemahntAm = none)
    (h : Grundlagen.Datum.le tag (s.tod.plusJahre 3) = true) : erloschenNachTod k s tag = .nein := by
  refine erloschenNachTod_nein k s tag fun l => ?_
  unfold erloschenNachTodLesart
  split
  · rfl
  · simp only [hn, pruefTag]
    rw [bis_zum_ende_mit_hemmung k _ tag _ h]; rfl

/-- **Befund (§ 1367):** Hat der Gläubiger den Erben vom Todestag bis zum letzten Tag der drei Jahre wegen der verfallenen Schuld eingemahnt, erlischt die Bürgschaft auch später nicht. -/
theorem einmahnung_in_der_frist (k : Fristkalender) (s : Todesfall) (m tag : Grundlagen.Datum) (hm : s.eingemahntAm = some m)
    (hv : s.schuldVerfallen = true) (ht : Grundlagen.Datum.le s.tod m = true) (hmt : Grundlagen.Datum.le m tag = true) (h : Grundlagen.Datum.le m (s.tod.plusJahre 3) = true) :
    erloschenNachTod k s tag = .nein := by
  refine erloschenNachTod_nein k s tag fun l => ?_
  unfold erloschenNachTodLesart
  split
  · rfl
  · simp only [hm, pruefTag, hv, ht, hmt, Bool.and_self, ite_true]
    rw [bis_zum_ende_mit_hemmung k _ m _ h]; rfl

/-- **Befund (RS0032354):** Bei Wechselbürgschaft erlischt die Bürgschaft nach § 1367 nie. -/
theorem wechselbuergschaft_nicht_erfasst (k : Fristkalender) (s : Todesfall) (tag : Grundlagen.Datum) (h : s.wechselbuergschaft = true) :
    erloschenNachTod k s tag = .nein := by
  exact erloschenNachTod_nein k s tag fun l => by simp [erloschenNachTodLesart, h]

/-- Welche Einwendung der Schuldner erhebt. -/
inductive Einwand where
  /-- Allgemeiner Verjährungseinwand. -/
  | verjaehrung
  /-- Erlöschen nach § 1367 (Verfristung, gesetzliche Befristung des Gläubigerrechts). -/
  | verfristungNachBuergentod
  deriving DecidableEq, Repr

/-- RS0032358: Der Einwand des Erlöschens nach § 1367 kann nicht als allgemeiner Verjährungseinwand aufgefasst werden. -/
def istAllgemeinerVerjaehrungseinwand : Einwand → Bool
  | .verjaehrung => true
  | .verfristungNachBuergentod => false

/-- **Befund (RS0032358, RS0032352):** Die Verfristung nach § 1367 ist kein allgemeiner Verjährungseinwand. -/
theorem verfristung_kein_verjaehrungseinwand :
    istAllgemeinerVerjaehrungseinwand .verfristungNachBuergentod = false ∧ istAllgemeinerVerjaehrungseinwand .verjaehrung = true := by decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang der Entscheidungsfunktionen ohne Kalender kommt vor; die Fristen haben eigene Beispiele
    (`lesarten_zeit_beispiel`, `erloschen_nach_tod_grenzen`). -/
theorem erloeschen_beispiele :
    haftungNachTilgungCent 10000 0 = 0 ∧ haftungNachTilgungCent 10000 4000 = 4000 ∧ haftungNachTilgungCent 10000 20000 = 10000 ∧
    haftetZeitpunkt (some 30) 10 = .ja ∧ haftetZeitpunkt (some 30) 30 = .offen ∧ haftetZeitpunkt (some 30) 31 = .nein ∧
    entlassungWirkt .glaeubiger = true ∧ entlassungWirkt .uebrigeMitbuergen = false := by
  decide

end AustrianLawLean.ABGB.BuergschaftErloeschen
