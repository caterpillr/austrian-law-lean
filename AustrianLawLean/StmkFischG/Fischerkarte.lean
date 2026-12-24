import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesAbg.JagdFischerei

/-!
# Steiermärkisches Fischereigesetz 2000: Fischerkarte, Gastkarte, Abgabe, Verweigerung (§§ 9, 10, 26)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Steiermärkisches Fischereigesetz 2000,
Gesetzesnummer 20000870: § 9 (`LST40036621`, ab 1. 9. 2026), § 9 in der bis 31. 8. 2026 geltenden Fassung
(`LST40035343`, historisch), § 10 (`LST40016584`), § 26 (`LST40035346`), § 30 Abs 9 (`LST40036622`).

Zitate:
* **§ 9 Abs 1 Satz 1 und 3:** „Die öffentliche Berechtigung zum Ausüben des Fischfanges ist an den Besitz einer
  Fischerkarte oder Fischergastkarte gebunden.“ und „Minderjährige bis zum vollendeten 14. Lebensjahr und Bewerber um die
  Zulassung zur Fischerprüfung dürfen den Fischfang ohne Fischerkarte, jedoch nur in Begleitung und unter Aufsicht eines
  berechtigten Fischers, ausüben.“
* **§ 9 Abs 2 Satz 2:** „Die Fischergastkarte wird für bestimmte Fischwässer mit einer Gültigkeitsdauer von vier Wochen
  ausgestellt bzw. ausgegeben.“
* **§ 9 Abs 3 Satz 3 bis 5:** „Der erstmaligen Ausstellung einer Fischerkarte hat eine erfolgreich abgelegte schriftliche
  Prüfung bei der Bezirksverwaltungsbehörde voranzugehen.“, „Die Prüfung hat sich auf Fischkunde, Gewässerkunde,
  Fischhege und Tierschutz (Behandlung der gefangenen Fische), Natur- und Umweltschutz sowie auf einschlägige bundes- und
  landesrechtliche Vorschriften zu erstrecken.“ und „Der Nachweis einer anderen erworbenen diesem Gesetz entsprechenden
  fachlichen Eignung befreit von der Verpflichtung, sich einer Prüfung zu unterziehen; …“
* **§ 9 Abs 4 Satz 1 (ab 1. 9. 2026):** „… Fischergastkarten als Block zu 20 Stück ohne Angabe des Namens des Fischergastes
  gegen Entrichtung einer Abgabe von 33,60 Euro auszufolgen.“ (bis 31. 8. 2026: „… von 24 Euro …“)
* **§ 9 Abs 5 Satz 1 und 2 (ab 1. 9. 2026):** „Die jährliche Abgabe für die Fischerkarte beträgt 40,50 Euro.“ und
  „Minderjährige, Behinderte im Sinn des Behindertengesetzes, ausgleichszulagenberechtigte Rentner und Pensionisten sowie
  beeidete Aufsichtsfischer haben, sofern sie nicht Eigentümer, Pächter oder Fruchtnießer des Fischereirechtes sind,
  Anspruch auf eine Ermäßigung von 50 % dieser Abgabe.“ (Satz 1 bis 31. 8. 2026: „Die Abgabe für die Fischerkarte beträgt
  € 29,00.“)
* **§ 9 Abs 5a Satz 1:** „Die Landesregierung wird ermächtigt, die Fischergastkarten- und die Fischerkartenabgabe zur
  Abgeltung der Inflation jährlich im Verordnungsweg zu erhöhen.“
* **§ 30 Abs 9:** „In der Fassung des Steiermärkischen Abgabenanpassungsgesetzes 2026, LGBl. Nr. 84/2026, treten § 9 Abs. 4
  und 5 erster Satz und Abs. 5a mit 1. September 2026 in Kraft; § 9 Abs. 4 und 5 gelten erstmals für das Kalenderjahr
  2027.“
* **§ 10 Z 1 bis 4:** „Die Ausstellung einer Fischerkarte ist bescheidmäßig zu verweigern: 1. Personen, die das 14.
  Lebensjahr nicht vollendet haben, 2. Personen, die wiederholt wegen Übertretungen dieses Gesetzes rechtskräftig bestraft
  wurden, für die Dauer von bis zu 3 Jahren gerechnet ab Rechtskraft des Strafbescheides, 3. Personen, die die gesetzlichen
  Voraussetzungen für die Ausstellung einer Fischerkarte gemäß § 9 Abs. 3 nicht erfüllen, 4. Personen, die wegen
  vorsätzlicher schwerer Körperverletzung oder schwerer Eigentumsdelikte rechtskräftig verurteilt wurden bis zum Ablauf der
  Tilgungsfrist.“
* **§ 26 Abs 1 lit e, Abs 2, Abs 3:** „Eine Verwaltungsübertretung begeht, wer … e) ohne öffentliche Berechtigung gemäß
  § 9 Abs. 1 oder ohne gültige Fischerkarte gemäß § 9b Abs. 1 den Fischfang ausübt, …“, „Der Versuch ist strafbar.“ und
  „Verwaltungsübertretungen gemäß Abs. 1 und 2 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu Euro 2.200,– zu
  bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten und Anwendungen (im Modell gekennzeichnet)

* **Abgabe 2026 (Lesart):** § 30 Abs 9 sagt, § 9 Abs 4 und 5 gelten „erstmals für das Kalenderjahr 2027“; das Modell folgert
  daraus, dass für 2026 noch die Beträge der bis 31. 8. 2026 geltenden Fassung gelten und eine Verordnung nach Abs 5a (Vergleichsstichtag
  31. Juli 2026) frühestens für 2027 wirkt.
* **Lebensalter (Analogie):** Das Gesetz sagt nicht, wann das 14. Lebensjahr „vollendet“ ist. Das Modell verwendet die
  zivilrechtliche Regel (`Datum.vollendetAmAnfang`, § 902 Abs 2, § 903 Satz 1 ABGB: mit Beginn des Geburtstags). Das ist eine
  Analogie; ein Rechtssatz dazu liegt nicht vor.
* **„Minderjährige bis zum vollendeten 14. Lebensjahr“ (Lesart):** gemeint sind Personen, die das 14. Lebensjahr noch nicht
  vollendet haben (so auch § 10 Z 1: „das 14. Lebensjahr nicht vollendet haben“).
* **Vier Wochen (Lesart, `Zaehlweise`):** Das Gesetz sagt nicht, ob der Ausgabetag mitzählt. Zwei Lesarten stehen
  nebeneinander: der Ausgabetag zählt als erster Tag (letzter Tag: Ausgabetag plus 27 Tage) oder die Frist beginnt mit dem
  Tag nach der Ausgabe und endet mit dem Tag gleicher Wochentagsbenennung (§ 902 Abs 1 und 2 ABGB, angewandt auf eine
  Gültigkeitsdauer; letzter Tag: Ausgabetag plus 28 Tage). Das Modell entscheidet nicht, welche zutrifft.
* **Abgabenhöhe der Gastkarte (Lesart):** § 30 Abs 9 sagt, § 9 Abs 4 und 5 gelten „erstmals für das Kalenderjahr 2027“.
  Für die Gastkarten-Blöcke (ohne Jahr) nimmt das Modell das Jahr der Ausfolgung.
* **Schwere der Delikte, „wiederholt“ (Wertung):** § 10 Z 2 und Z 4 hängen von Begriffen ab, die das Modell nicht
  festlegt; sie sind Eingaben vom Typ `Wertung` (Voreinstellung `.offen`).

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Fischereigesetz Steiermark" --gericht Vwgh` (2 Treffer), dieselben Suchworte
bei `Justiz`, `Vfgh` und `Lvwg` sowie „Stmk. FischG“ (0 Treffer). Gelesen: VwGH 15. 11. 2000, 2000/03/0319,
(Rechtssatz; Fassung des § 9 vom Jahr 2000):
  `ECLI:AT:VWGH:2000:2000030319.X02`: »Auch ist § 9 Abs 3 leg cit aus Gründen sachlicher Konsequenz dahin zu verstehen, dass eine teilweise Befreiung von der Verpflichtung zur Ablegung der Prüfung dann Platz zu greifen hat, wenn der Antragsteller den Erwerb seiner fachlichen Eignung in einem anderen Bundesland nur in Teilbereichen nachzuweisen vermag. In diesem Fall hat sich die Prüfung lediglich auf jenen Fachbereich zu beziehen, für den der Nachweis nicht erbracht wurde.«
  `ECLI:AT:VWGH:2000:2000030319.X02`: »Durch den - wenn auch langjährigen - bloßen Besitz einer niederösterreichischen Fischerkarte wird jedoch eine fachliche Eignung, wie sie in § 9 Abs 3 leg cit umschrieben wird, nicht (auch nicht teilweise) nachgewiesen.«
  Der Satz geht über den Gesetzeswortlaut hinaus (Teilbefreiung), ist also ein
Rechtsprechungssatz (`pruefungsumfang_teilbefreiung`; dessen Beweis entfaltet `zuPruefen`, ausgewiesen, das Zahlenbeispiel „drei von fünf“ ist ein Beispiel und steht nicht im Rechtssatz). Der zweite Satz bezieht sich auf die damalige Rechtslage
(NÖ Fischerkarte ohne Eignungsprüfung); das Modell trägt ihn nicht als Satz über beliebige Karten (`besitzNoeKarte` wäre
eine Anwendung auf andere Länder und ist nicht modelliert). Die Übertragung des Rechtssatzes auf die heutige Fassung des
§ 9 Abs 3 (Wortlaut 2014, 2024 und 2025 geändert; die Fassung von 2000 wurde nicht nachgelesen) ist eine **Anwendung**; die Übertragung auf Nachweise aus Berufsausbildung oder Ausbildung im Ausland (der Rechtssatz spricht von einem anderen Bundesland) ist eine **Analogie**. Ein anderer
Treffer (VwGH 10. 3. 1977, 1661/76) betrifft das Fischereigesetz 1964 und das Wasserrecht und wird nicht verwendet.

## Befunde

* **Mit 1. 9. 2026 steigen die Abgaben auf 40,50 Euro und 33,60 Euro, aber erst für 2027 (`abgabe_2026_2027`,
  `gastkarte_block_2027`; ausgewiesene Tabelle).** Wer im Kalenderjahr 2026 die Fischerkarte löst, zahlt nach der Lesart oben noch 29,00 Euro, obwohl der neue Betrag
  schon im Gesetzestext steht. Die Ermäßigung (50 %) der Fischerkartenabgabe ist für beide Höhen (29,00 und 40,50 Euro) genau die Hälfte (`ermaessigt_halbe_abgabe`); für die Gastkarten-Blöcke sieht § 9 Abs 5 keine Ermäßigung vor.
* **Ab 2013 sind die Beträge modelliert (`abgabe_vor_2013_nicht_modelliert`):** § 30 Abs 2 setzt § 9 Abs 4 und 5 mit 1. Jänner 2013
  in Kraft; die gelesenen Fassungen bis 31. 8. 2026 nennen 29 und 24 Euro. Für frühere Jahre antwortet das Modell mit
  ‚nicht modelliert‘, nie mit einem Betrag; ab 2027 ist der Betrag ein Gesetzesbetrag (`Abgabe.gesetzesbetrag`), weil die
  Landesregierung ihn nach § 9 Abs 5a durch Verordnung anpassen kann (im gelesenen Landesrecht, siehe `LandesAbg.JagdFischerei`, keine solche Verordnung gelesen).
* **Übereinstimmung mit den Landesabgaben (`stimmt_mit_landesabgaben`):** Die Beträge der Fischerkartenabgabe stimmen mit
  `LandesAbg.JagdFischerei.fischkartenabgabe` überein und werden daraus abgeleitet (eine Quelle); dieses Modul ergänzt die
  Ermäßigung.
* **Unter 14 ohne Karte nur mit Aufsicht (`unter14_begleitet_ohne_karte`, `ohne_karte_und_begleitung_fehlt`).**
* **Feststehend schlägt offen (`verweigern_unter14`):** Ein Kind unter 14 bekommt die Karte nicht, gleich wie die offenen
  Wertungen der Z 2 und Z 4 ausfallen. Sonst ist die Verweigerung monoton in den offenen Wertungen
  (`verweigern_monoton`).
* **Teilbefreiung (`pruefungsumfang_teilbefreiung`):** Wer in drei von fünf Fachbereichen die Eignung nachweist, wird in den
  anderen zwei geprüft (ausgewiesen; Regel nach VwGH 2000/03/0319).
* **Gastkarte, Lesarten (`gastkarte_lesarten_unterscheiden_sich_nur_am_letzten_tag`):** Die beiden Lesarten stimmen bis zum
  27. Tag nach der Ausgabe überein und gehen nur am 28. Tag auseinander.

## Nicht modelliert

* Die Weitergeltung früher ausgestellter ermäßigter Karten (§ 28a Abs 1).

* Die Verordnungen zu § 9 (Inhalt und Form der Karte, Prüfungszulassung, Prüfungsgebühr) und die Anpassungsverordnung
  nach § 9 Abs 5a; § 9 Abs 5 Satz 3 (Meldepflicht bei Änderung der Ermäßigungsvoraussetzungen), Abs 6 (Verwendung des
  Abgabenertrags), § 9 Abs 3a (Registerabfragen), § 9b und § 9c (digitale Form, Duplikat), § 10a (Entziehung: dieselben
  Ausschließungsgründe nach Ausstellung), § 11 (Erlaubnisschein) und die Gastkarte im Verwaltungsbezirk (§ 9 Abs 2 Satz 3).
* Wie die Behörde die Dauer nach § 10 Z 2 bemisst (Eingabe von `sperreZ2`) und die Berechnung der Tilgungsfrist nach § 10 Z 4 (sie ist Teil der
  Eingabe `z4`, die nur bis zu ihrem Ablauf `ja` sein darf).
* Die Abgabenhöhen vor dem Jahr 2013.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 26, 30 Stmk. FischG 2000, VwGH 2000/03/0319 | `unter14_begleitet_ohne_karte`, `stimmt_mit_landesabgaben`, `verweigern_unter14`, `sperreZ2_nach_drei_jahren`, `verweigern_monoton`, `gastkarte_lesarten_unterscheiden_sich_nur_am_letzten_tag`

namespace AustrianLawLean.StmkFischG.Fischerkarte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 9 Abs 1: öffentliche Berechtigung zum Fischfang -/

/-- Ob das 14. Lebensjahr am `stichtag` noch nicht vollendet ist (§ 9 Abs 1 Satz 3: „Minderjährige bis zum vollendeten
    14. Lebensjahr“; § 10 Z 1: „das 14. Lebensjahr nicht vollendet haben“). Vollendung nach der zivilrechtlichen Regel
    (Analogie, siehe Dateikopf). -/
def unter14 (geburt stichtag : Datum) : Bool :=
  !(Datum.vollendetAmAnfang geburt stichtag 14)

/-- Die Lage einer Person, die den Fischfang ausübt (§ 9 Abs 1). Alle Felder sind Tatsachen und Pflichtfelder. -/
structure Fischfang where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag des Fischfangs. -/
  stichtag : Datum
  /-- Gültige Fischerkarte (samt Einzahlung der Abgabe des Kalenderjahres). -/
  fischerkarteGueltig : Bool
  /-- Gültige Fischergastkarte. -/
  gastkarteGueltig : Bool
  /-- Bewerber um die Zulassung zur Fischerprüfung. -/
  pruefungsbewerber : Bool
  /-- Der Fischfang geschieht in Begleitung und unter Aufsicht eines berechtigten Fischers. -/
  begleitetVonBerechtigtem : Bool
  deriving DecidableEq, Repr

/-- Woraus die öffentliche Berechtigung zum Fischfang folgt. -/
inductive Berechtigung where
  /-- Fischerkarte oder Fischergastkarte (§ 9 Abs 1 Satz 1). -/
  | durchKarte
  /-- Ohne Karte, aber unter 14 oder Prüfungsbewerber, in Begleitung und unter Aufsicht (§ 9 Abs 1 Satz 3). -/
  | ohneKarteUnterAufsicht
  /-- Keine öffentliche Berechtigung im Sinn des § 9 Abs 1. -/
  | fehlt
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 1 und 3: Berechtigung zum Fischfang (nur die öffentliche Berechtigung; die privatrechtliche
    Erlaubnis nach § 11 ist nicht Teil dieser Funktion). -/
def berechtigung (f : Fischfang) : Berechtigung :=
  if f.fischerkarteGueltig || f.gastkarteGueltig then .durchKarte
  else if (unter14 f.geburt f.stichtag || f.pruefungsbewerber) && f.begleitetVonBerechtigtem then .ohneKarteUnterAufsicht
  else .fehlt

/-- § 26 Abs 1 lit e (Tatbestand ohne Verschulden und Strafzumessung): Der Fischfang geschieht ohne öffentliche
    Berechtigung nach § 9 Abs 1. -/
def uebertretungLitE (f : Fischfang) : Bool :=
  berechtigung f == .fehlt

/-- Höchststrafe des § 26 Abs 3 in Cent: 2 200 Euro (für alle Übertretungen des Abs 1, auch den Versuch, Abs 2). -/
def hoechststrafeCent : Nat := 220000

/-- Beispiel: Ein Zwölfjähriger ohne Karte, begleitet von einer berechtigten Fischerin: nicht die Alternative „ohne öffentliche Berechtigung“ der lit e. -/
def beispielKind : Fischfang :=
  { geburt := ⟨2014, 5, 1⟩, stichtag := ⟨2026, 12, 13⟩, fischerkarteGueltig := false, gastkarteGueltig := false,
    pruefungsbewerber := false, begleitetVonBerechtigtem := true }

/-- **Satz:** Wer unter 14 ist und ohne Karte in Begleitung und unter Aufsicht eines berechtigten Fischers fischt, hat
    die Berechtigung des § 9 Abs 1 Satz 3 und erfüllt die Alternative „ohne öffentliche Berechtigung“ der lit e nicht (die Alternative „ohne gültige Fischerkarte gemäß § 9b Abs 1“ ist nicht modelliert). -/
theorem unter14_begleitet_ohne_karte (f : Fischfang) (h14 : unter14 f.geburt f.stichtag = true)
    (hk : f.fischerkarteGueltig = false) (hg : f.gastkarteGueltig = false) (hb : f.begleitetVonBerechtigtem = true) :
    berechtigung f = .ohneKarteUnterAufsicht ∧ uebertretungLitE f = false := by
  simp [berechtigung, uebertretungLitE, h14, hk, hg, hb]

/-- **Satz:** Wer ohne Karte und ohne Begleitung fischt, gleich welchen Alters, hat keine öffentliche Berechtigung (Tatbestand der
    lit e; die Strafbarkeit hängt vom Verschulden ab, das nicht modelliert ist). -/
theorem ohne_karte_und_begleitung_fehlt (f : Fischfang)
    (hk : f.fischerkarteGueltig = false) (hg : f.gastkarteGueltig = false) (hb : f.begleitetVonBerechtigtem = false) :
    berechtigung f = .fehlt ∧ uebertretungLitE f = true := by
  simp [berechtigung, uebertretungLitE, hk, hg, hb]

/-- Beispiel zu `unter14_begleitet_ohne_karte` und `ohne_karte_und_begleitung_fehlt`: Das Kind des Beispiels
    (geboren am 1. 5. 2014, am 13. 12. 2026 zwölf Jahre alt) darf nur mit Begleitung ohne Karte fischen. -/
example : unter14 beispielKind.geburt beispielKind.stichtag = true ∧
    berechtigung beispielKind = .ohneKarteUnterAufsicht ∧
    berechtigung { beispielKind with begleitetVonBerechtigtem := false } = .fehlt ∧
    uebertretungLitE { beispielKind with begleitetVonBerechtigtem := false } = true := by
  decide

/-- Grenzfall beider Seiten des 14. Geburtstags (Beginn des Geburtstags, Analogie zu § 903 ABGB): Am Tag vor dem
    14. Geburtstag gilt das Kind als unter 14, am Geburtstag selbst nicht mehr. -/
example : unter14 ⟨2012, 12, 14⟩ ⟨2026, 12, 13⟩ = true ∧ unter14 ⟨2012, 12, 13⟩ ⟨2026, 12, 13⟩ = false := by
  decide

/-- Beispiel: Eine Erwachsene mit gültiger Fischerkarte hat die Berechtigung durch die Karte; ohne Karte und ohne
    Begleitung fehlt sie. -/
example :
    berechtigung { beispielKind with geburt := ⟨1990, 1, 1⟩, fischerkarteGueltig := true } = .durchKarte ∧
    berechtigung { beispielKind with geburt := ⟨1990, 1, 1⟩, begleitetVonBerechtigtem := false } = .fehlt := by
  decide

/-! ## § 9 Abs 2: Gültigkeit der Fischergastkarte (vier Wochen) -/

/-- Die zwei Lesarten der „Gültigkeitsdauer von vier Wochen“ (siehe Dateikopf). -/
inductive Zaehlweise where
  /-- Der Ausgabetag zählt als erster Tag: gültig 28 Tage von der Ausgabe an (Ausgabetag bis Ausgabetag plus 27). -/
  | ausgabetagZaehltMit
  /-- Die Frist beginnt mit dem Tag nach der Ausgabe (§ 902 Abs 1 und 2 ABGB, angewandt): letzter Tag ist der
      Ausgabetag plus 28 Tage. -/
  | beginntNachAusgabe
  deriving DecidableEq, Repr

/-- Zahl der Tage nach dem Ausgabetag, an denen die Gastkarte noch gilt (letzter Tag: Ausgabetag plus diese Zahl). -/
def gastkarteTage (z : Zaehlweise) : Nat :=
  match z with
  | .ausgabetagZaehltMit => 27
  | .beginntNachAusgabe => 28

/-- Letzter Tag der Gültigkeit der Gastkarte nach der jeweiligen Lesart. -/
def gastkarteLetzterTag (z : Zaehlweise) (ausgabe : Datum) : Datum :=
  Datum.plusTage ausgabe (gastkarteTage z)

/-- § 9 Abs 2 Satz 2: Ist die Fischergastkarte am `tag` gültig (zeitlich; die Beschränkung auf bestimmte Fischwässer ist
    nicht modelliert)? Gerechnet mit den Tageszahlen `Datum.toTag` (sinnvoll ab dem Jahr 2000). -/
def gastkarteGueltig (z : Zaehlweise) (ausgabe tag : Datum) : Bool :=
  decide (Datum.toTag ausgabe ≤ Datum.toTag tag ∧ Datum.toTag tag ≤ Datum.toTag ausgabe + gastkarteTage z)

/-- Der letzte Tag nach `gastkarteLetzterTag` hat die Tageszahl des Ausgabetags plus `gastkarteTage`. -/
theorem toTag_letzter_tag (z : Zaehlweise) (ausgabe : Datum) :
    Datum.toTag (gastkarteLetzterTag z ausgabe) = Datum.toTag ausgabe + gastkarteTage z :=
  Datum.toTag_plusTage ausgabe _

/-- **Satz (Lesarten):** Für alle Daten gilt: Die zweite Lesart lässt die Karte genau an dem einen Tag „Ausgabetag plus 28“
    zusätzlich gelten; bis zum Tag „Ausgabetag plus 27“ sind beide gleich. -/
theorem gastkarte_lesarten_unterscheiden_sich_nur_am_letzten_tag (ausgabe tag : Datum) :
    (Datum.toTag tag ≤ Datum.toTag ausgabe + 27 →
      gastkarteGueltig .ausgabetagZaehltMit ausgabe tag = gastkarteGueltig .beginntNachAusgabe ausgabe tag) ∧
    ((gastkarteGueltig .ausgabetagZaehltMit ausgabe tag = false ∧ gastkarteGueltig .beginntNachAusgabe ausgabe tag = true) ↔
      Datum.toTag tag = Datum.toTag ausgabe + 28) := by
  have e1 : gastkarteGueltig .ausgabetagZaehltMit ausgabe tag = true ↔
      (Datum.toTag ausgabe ≤ Datum.toTag tag ∧ Datum.toTag tag ≤ Datum.toTag ausgabe + 27) := by
    exact decide_eq_true_iff
  have e2 : gastkarteGueltig .beginntNachAusgabe ausgabe tag = true ↔
      (Datum.toTag ausgabe ≤ Datum.toTag tag ∧ Datum.toTag tag ≤ Datum.toTag ausgabe + 28) := by
    exact decide_eq_true_iff
  constructor
  · intro h
    apply Bool.eq_iff_iff.2
    rw [e1, e2]
    omega
  · rw [Bool.eq_false_iff, ne_eq, e1, e2]
    omega

/-- Beispiel zu `gastkarte_lesarten_unterscheiden_sich_nur_am_letzten_tag`: Ausgabe am 1. 8. 2027. Am 28. 8. 2027 (27 Tage
    danach) gilt die Karte nach beiden Lesarten; am 29. 8. 2027 (28 Tage danach) nur nach der zweiten; am 30. 8. 2027 nach
    keiner. -/
example :
    gastkarteGueltig .ausgabetagZaehltMit ⟨2027, 8, 1⟩ ⟨2027, 8, 28⟩ = true ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 8, 28⟩ = true ∧
    gastkarteGueltig .ausgabetagZaehltMit ⟨2027, 8, 1⟩ ⟨2027, 8, 29⟩ = false ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 8, 29⟩ = true ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 8, 30⟩ = false ∧
    gastkarteGueltig .beginntNachAusgabe ⟨2027, 8, 1⟩ ⟨2027, 7, 31⟩ = false := by
  decide

/-! ## § 9 Abs 4 und 5: Abgabe -/

/-- Betrag der Abgabe in Cent. `betrag`: der Betrag gilt feststehend. `gesetzesbetrag`: der Betrag steht im Gesetz, die
    Landesregierung kann ihn aber durch Verordnung nach § 9 Abs 5a anpassen (Lesart: für 2026 nicht, wegen § 30 Abs 9); eine solche Verordnung ist im
    gelesenen Landesrecht nicht gelesen (siehe `LandesAbg.JagdFischerei`). `nichtModelliert`: Das Modell kennt den Betrag nicht
    (Jahre vor 2013). -/
inductive Abgabe where
  | betrag (cent : Nat)
  | gesetzesbetrag (cent : Nat)
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 9 Abs 5 Satz 1 und § 30 Abs 9: Abgabe für die Fischerkarte im Kalenderjahr `jahr`, aus der Tabelle
    `LandesAbg.JagdFischerei.fischkartenabgabe` (Grundbetrag). Bis 2026 gelten 29,00 Euro (seit 2013, `LST40035343`), ab 2027 sind es
    40,50 Euro, die seit 1. 9. 2026 im Gesetz stehen (`LST40036621`) und durch Verordnung nach Abs 5a angepasst werden können. -/
def abgabeFischerkarte (jahr : Nat) : Abgabe :=
  match LandesAbg.JagdFischerei.fischkartenabgabe .steiermark jahr .grundbetrag .jahreskarte with
  | .cent c => if jahr ≤ 2026 then .betrag c else .gesetzesbetrag c
  | _ => .nichtModelliert

/-- § 9 Abs 4 Satz 1 und § 30 Abs 9: Abgabe für einen Block zu 20 Fischergastkarten, ausgefolgt im Kalenderjahr
    `jahr` (Lesart, siehe Dateikopf), aus derselben Tabelle: 24,00 Euro bis 2026, 33,60 Euro ab 2027 (Gesetzesbetrag, Anpassung nach
    Abs 5a möglich). -/
def abgabeGastkartenBlock (jahr : Nat) : Abgabe :=
  match LandesAbg.JagdFischerei.fischkartenabgabe .steiermark jahr .grundbetrag .gastkarte with
  | .blockabgabe c => if jahr ≤ 2026 then .betrag c else .gesetzesbetrag c
  | _ => .nichtModelliert

/-- **Ausgewiesen (Tabelle; Lesart zum Jahr 2026):** 2026 wird noch nach der alten Höhe abgerechnet, ab 2027 nach der neuen, obwohl die Fassung mit
    40,50 Euro seit 1. 9. 2026 im Gesetz steht. -/
theorem abgabe_2026_2027 :
    abgabeFischerkarte 2026 = .betrag 2900 ∧ abgabeFischerkarte 2027 = .gesetzesbetrag 4050 ∧
    abgabeFischerkarte 2040 = .gesetzesbetrag 4050 := by
  decide

/-- **Ausgewiesen (Tabelle):** Der Block zu 20 Gastkarten kostet ab 2027 33,60 Euro, also 1,68 Euro je Karte; bis 2026 24,00 Euro
    (1,20 Euro je Karte). -/
theorem gastkarte_block_2027 :
    abgabeGastkartenBlock 2026 = .betrag 2400 ∧ abgabeGastkartenBlock 2027 = .gesetzesbetrag 3360 ∧
    3360 / 20 = 168 ∧ 2400 / 20 = 120 := by
  decide

/-- **Satz (Vorbehalt):** Für Jahre vor 2013 gibt das Modell nie einen Betrag aus. -/
theorem abgabe_vor_2013_nicht_modelliert (j : Nat) (h : j < 2013) :
    abgabeFischerkarte j = .nichtModelliert ∧ abgabeGastkartenBlock j = .nichtModelliert := by
  simp [abgabeFischerkarte, abgabeGastkartenBlock, LandesAbg.JagdFischerei.fischkartenabgabe, h]

/-- **Satz (Übereinstimmung mit `LandesAbg.JagdFischerei`):** Fischerkartenabgabe und Gastkartenblock stimmen mit dem Modul der
    Landesabgaben überein, auch an den Grenzjahren 2012/2013 und 2026/2027. -/
theorem stimmt_mit_landesabgaben :
    abgabeFischerkarte 2012 = .nichtModelliert ∧ abgabeFischerkarte 2013 = .betrag 2900 ∧
    abgabeFischerkarte 2026 = .betrag 2900 ∧
    LandesAbg.JagdFischerei.fischkartenabgabe .steiermark 2026 .geltend .jahreskarte = .cent 2900 ∧
    abgabeFischerkarte 2027 = .gesetzesbetrag 4050 ∧
    LandesAbg.JagdFischerei.fischkartenabgabe .steiermark 2027 .grundbetrag .jahreskarte = .cent 4050 ∧
    abgabeGastkartenBlock 2013 = .betrag 2400 ∧
    LandesAbg.JagdFischerei.fischkartenabgabe .steiermark 2026 .geltend .gastkarte = .blockabgabe 2400 := by
  decide

/-- Wer nach § 9 Abs 5 Satz 2 die Ermäßigung beanspruchen will. Tatsachen sind Pflichtfelder; die Begriffe „Behinderte im
    Sinn des Behindertengesetzes“ ist eine Wertung (Voreinstellung `.offen`). -/
structure Ermaessigungslage where
  /-- Minderjährig am Stichtag (unter 18, § 21 ABGB). -/
  minderjaehrig : Bool
  /-- „Behinderte im Sinn des Behindertengesetzes“. -/
  behindert : Wertung := .offen
  /-- Ausgleichszulagenberechtigter Rentner oder Pensionist. -/
  ausgleichszulage : Bool
  /-- Beeideter Aufsichtsfischer. -/
  aufsichtsfischer : Bool
  /-- Eigentümer, Pächter oder Fruchtnießer des Fischereirechts. -/
  fischereirechtInhaber : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 5 Satz 2: Anspruch auf die Ermäßigung von 50 % (`ja`: Anspruch, `nein`: kein Anspruch, `offen`: hängt von der
    Wertung „Behinderte“ ab). Ein Eigentümer, Pächter oder Fruchtnießer hat keinen Anspruch, auch wenn er unter einen
    Grund fällt. -/
def ermaessigung (l : Ermaessigungslage) : Wertung :=
  Wertung.und (Wertung.ofBool (!l.fischereirechtInhaber))
    (Wertung.oder (Wertung.ofBool (l.minderjaehrig || l.ausgleichszulage || l.aufsichtsfischer)) l.behindert)

/-- Die halbe Abgabe (50 % Ermäßigung, § 9 Abs 5 Satz 2) in Cent. -/
def ermaessigterBetrag (cent : Nat) : Nat := cent / 2

/-- **Satz:** Die Ermäßigung um 50 % ist für jede Abgabenhöhe der geltenden Fassung (2026: 2900 Cent, ab 2027: 4050 Cent)
    genau die Hälfte, ohne Rundung. -/
theorem ermaessigt_halbe_abgabe (jahr : Nat) (c : Nat)
    (h : abgabeFischerkarte jahr = .betrag c ∨ abgabeFischerkarte jahr = .gesetzesbetrag c) :
    2 * ermaessigterBetrag c = c := by
  have hc : c = 2900 ∨ c = 4050 := by
    by_cases h13 : jahr < 2013
    · simp [abgabeFischerkarte, LandesAbg.JagdFischerei.fischkartenabgabe, h13] at h
    · by_cases h26 : jahr ≤ 2026
      · simp [abgabeFischerkarte, LandesAbg.JagdFischerei.fischkartenabgabe, h13, h26] at h
        exact Or.inl h.symm
      · simp [abgabeFischerkarte, LandesAbg.JagdFischerei.fischkartenabgabe, h13, h26] at h
        exact Or.inr h.symm
  rcases hc with rfl | rfl <;> decide

/-- Beispiel zu `ermaessigt_halbe_abgabe`: 40,50 Euro werden 20,25 Euro, 29,00 Euro werden 14,50 Euro. -/
example : ermaessigterBetrag 4050 = 2025 ∧ ermaessigterBetrag 2900 = 1450 := by decide

/-- **Satz (feststehend schlägt offen):** Ein Eigentümer, Pächter oder Fruchtnießer des Fischereirechts hat keinen Anspruch
    auf Ermäßigung, gleich wie die Wertung „Behinderte“ ausfällt. -/
theorem ermaessigung_nein_bei_rechtsinhaber (l : Ermaessigungslage) (h : l.fischereirechtInhaber = true) :
    ermaessigung l = .nein := by
  simp [ermaessigung, h, Wertung.ofBool, Wertung.und]

/-- Beispiele für alle drei Ausgänge von `ermaessigung`: Eine Minderjährige hat Anspruch; eine Person ohne Grund und
    ohne Entscheidung der Wertung „Behinderte“ ist offen; eine Person ohne Grund mit verneinter Wertung hat keinen
    Anspruch. -/
example :
    ermaessigung { minderjaehrig := true, ausgleichszulage := false, aufsichtsfischer := false, fischereirechtInhaber := false }
      = .ja ∧
    ermaessigung { minderjaehrig := false, ausgleichszulage := false, aufsichtsfischer := false, fischereirechtInhaber := false }
      = .offen ∧
    ermaessigung { minderjaehrig := false, behindert := .nein, ausgleichszulage := false, aufsichtsfischer := false,
                   fischereirechtInhaber := false } = .nein ∧
    ermaessigung { minderjaehrig := true, ausgleichszulage := false, aufsichtsfischer := false, fischereirechtInhaber := true }
      = .nein := by
  decide

/-! ## § 9 Abs 3: Prüfung und Befreiung (mit VwGH 2000/03/0319) -/

/-- Die fünf Prüfungsgegenstände des § 9 Abs 3 Satz 4. -/
inductive Fachbereich where
  | fischkunde
  | gewaesserkunde
  | fischhegeUndTierschutz
  | naturUndUmweltschutz
  | rechtsvorschriften
  deriving DecidableEq, Repr

/-- Alle Fachbereiche. -/
def alleFachbereiche : List Fachbereich :=
  [.fischkunde, .gewaesserkunde, .fischhegeUndTierschutz, .naturUndUmweltschutz, .rechtsvorschriften]

/-- § 9 Abs 3 Satz 3 bis 5 mit dem Rechtssatz VwGH 2000/03/0319: In welchen Fachbereichen muss geprüft werden? Bei einer
    erstmaligen Ausstellung in jedem, für den der Nachweis einer anderweitig erworbenen fachlichen Eignung fehlt
    (`nachgewiesen fb = true`: Nachweis erbracht). Bei einer Verlängerung (`erstmalig = false`) in keinem. -/
def zuPruefen (erstmalig : Bool) (nachgewiesen : Fachbereich → Bool) (fb : Fachbereich) : Bool :=
  erstmalig && !nachgewiesen fb

/-- **Ausgewiesen (entfaltet `zuPruefen`, das den Rechtssatz umsetzt)** (VwGH 15. 11. 2000, 2000/03/0319, ECLI:AT:VWGH:2000:2000030319.X02, Anwendung auf die geltende
    Fassung): Die Prüfung bezieht sich genau auf die Fachbereiche, für die der Nachweis nicht erbracht ist; sind alle
    nachgewiesen, entfällt sie ganz (Gesetz: Befreiung), ist keiner nachgewiesen, bezieht sie sich auf alle fünf. Bei einer Verlängerung wird nicht geprüft (Wortlaut). -/
theorem pruefungsumfang_teilbefreiung (nachgewiesen : Fachbereich → Bool) :
    (∀ fb, zuPruefen true nachgewiesen fb = true ↔ nachgewiesen fb = false) ∧
    ((∀ fb, nachgewiesen fb = true) → ∀ fb, zuPruefen true nachgewiesen fb = false) ∧
    ((∀ fb, nachgewiesen fb = false) → ∀ fb, zuPruefen true nachgewiesen fb = true) ∧
    (∀ fb, zuPruefen false nachgewiesen fb = false) := by
  refine ⟨?_, ?_, ?_, fun fb => rfl⟩
  · intro fb; simp [zuPruefen]
  · intro h fb; simp [zuPruefen, h fb]
  · intro h fb; simp [zuPruefen, h fb]

/-- Beispiel zu `pruefungsumfang_teilbefreiung`: Wer Fischkunde, Gewässerkunde und Natur- und Umweltschutz nachweist, wird
    in Fischhege und Tierschutz sowie in den Rechtsvorschriften geprüft; bei einer Verlängerung nirgends. -/
example :
    let nachw : Fachbereich → Bool := fun fb => fb == .fischkunde || fb == .gewaesserkunde || fb == .naturUndUmweltschutz
    alleFachbereiche.filter (zuPruefen true nachw) = [.fischhegeUndTierschutz, .rechtsvorschriften] ∧
    alleFachbereiche.filter (zuPruefen false nachw) = [] := by
  decide

/-! ## § 10: Verweigerung der Fischerkarte -/

/-- Die Voraussetzungen des § 9 Abs 3 sind erfüllt: Bei der erstmaligen Ausstellung braucht es eine bestandene Prüfung
    oder den Nachweis einer anderen fachlichen Eignung (Befreiung). Gegenstand von § 10 Z 3. -/
def voraussetzungenAbs3 (erstmalig pruefungBestanden eignungNachgewiesen : Bool) : Bool :=
  !erstmalig || pruefungBestanden || eignungNachgewiesen

/-- § 10 Z 2 („für die Dauer von bis zu 3 Jahren gerechnet ab Rechtskraft des Strafbescheides“): Steht der Grund der Z 2 am `stichtag` entgegen?
    `bestraft`: wiederholt rechtskräftig bestraft (Wertung); `rechtskraft`: Rechtskraft des letzten Strafbescheides (Lesart); `dauerMonate`: die von der
    Behörde bemessene Dauer, `none`, wenn nicht bekannt. Nach drei Jahren nie; innerhalb ohne bekannte Dauer höchstens `offen`. Der letzte Tag der
    Dauer zählt noch mit (Lesart). Setzt voraus, dass der `stichtag` nicht vor der Rechtskraft liegt (nicht geprüft). Das Ergebnis ist die Eingabe `z2` von `verweigern`. -/
def sperreZ2 (bestraft : Wertung) (rechtskraft stichtag : Datum) (dauerMonate : Option Nat) : Wertung :=
  match dauerMonate with
  | some d => Wertung.und bestraft (Wertung.ofBool (Datum.le stichtag (Datum.plusMonate rechtskraft (min d 36))))
  | none =>
    if Datum.lt (Datum.plusMonate rechtskraft 36) stichtag then .nein else Wertung.und bestraft .offen

/-- **Satz (drei Jahre sind die Grenze):** Liegt der Stichtag mehr als drei Jahre nach der Rechtskraft, steht Z 2 ohne bekannte Dauer nicht entgegen;
    Beispiele: am letzten Tag offen bzw. (bei voller Dauer) ja, am Tag danach nein, auch wenn ein höherer Wert als 36 Monate eingegeben wird. -/
theorem sperreZ2_nach_drei_jahren :
    (∀ (b : Wertung) (r s : Datum), Datum.lt (Datum.plusMonate r 36) s = true → sperreZ2 b r s none = .nein) ∧
    sperreZ2 .ja ⟨2024, 5, 10⟩ ⟨2027, 5, 10⟩ none = .offen ∧ sperreZ2 .ja ⟨2024, 5, 10⟩ ⟨2027, 5, 10⟩ (some 36) = .ja ∧
    sperreZ2 .ja ⟨2024, 5, 10⟩ ⟨2027, 5, 11⟩ (some 60) = .nein ∧ sperreZ2 .ja ⟨2024, 5, 10⟩ ⟨2025, 5, 11⟩ (some 12) = .nein := by
  refine ⟨fun b r s h => by simp [sperreZ2, h], by decide, by decide, by decide, by decide⟩

/-- § 10 Z 1 bis 4: Ist die Ausstellung zu verweigern? `ja`: mindestens ein Grund steht fest; `nein`: kein Grund liegt vor;
    `offen`: kein Grund steht fest, aber Z 2 oder Z 4 sind offen. `z2` und `z4` sind die Wertungen zu Z 2 (wiederholte rechtskräftige
    Bestrafung) und zu Z 4 (rechtskräftige Verurteilung wegen vorsätzlicher schwerer Körperverletzung oder schwerer
    Eigentumsdelikte, bis zum Ablauf der Tilgungsfrist). -/
def verweigern (geburt stichtag : Datum) (erstmalig pruefungBestanden eignungNachgewiesen : Bool)
    (z2 z4 : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (unter14 geburt stichtag))
    (Wertung.oder (Wertung.ofBool (!voraussetzungenAbs3 erstmalig pruefungBestanden eignungNachgewiesen))
      (Wertung.oder z2 z4))

/-- **Satz (feststehend schlägt offen):** Ein Kind unter 14 bekommt die Karte nicht (Z 1), gleich wie Z 2 und Z 4
    ausfallen. -/
theorem verweigern_unter14 (geburt stichtag : Datum) (e p n : Bool) (z2 z4 : Wertung)
    (h : unter14 geburt stichtag = true) : verweigern geburt stichtag e p n z2 z4 = .ja := by
  simp [verweigern, h, Wertung.ofBool, Wertung.oder]

/-- **Satz (feststehend schlägt offen, Z 3):** Fehlt bei einer erstmaligen Ausstellung Prüfung und Nachweis, ist die Karte
    zu verweigern, auch wenn Z 2 und Z 4 offen sind. -/
theorem verweigern_ohne_pruefung (geburt stichtag : Datum) (z2 z4 : Wertung) :
    verweigern geburt stichtag true false false z2 z4 = .ja := by
  simp [verweigern, voraussetzungenAbs3]
  cases unter14 geburt stichtag <;> simp [Wertung.ofBool, Wertung.oder]

/-- **Satz (Monotonie):** Entscheidet man offene Wertungen der Z 2 und Z 4, bleibt eine entschiedene Antwort bestehen:
    `verweigern` ist in `z2` und `z4` monoton bezüglich der Informationsordnung `Wertung.Verfeinert`. -/
theorem verweigern_monoton (geburt stichtag : Datum) (e p n : Bool) {z2 z2' z4 z4' : Wertung}
    (h2 : Wertung.Verfeinert z2 z2') (h4 : Wertung.Verfeinert z4 z4') :
    Wertung.Verfeinert (verweigern geburt stichtag e p n z2 z4) (verweigern geburt stichtag e p n z2' z4') := by
  unfold verweigern
  exact Wertung.oder_mono (Wertung.verfeinert_refl _)
    (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono h2 h4))

/-- Beispiele für alle drei Ausgänge von `verweigern`: Kind unter 14 (`ja`); Erwachsene mit bestandener Prüfung, Z 2 und
    Z 4 verneint (`nein`); Erwachsene mit bestandener Prüfung, Z 4 offen (`offen`); Erwachsene ohne Prüfung und ohne
    Nachweis bei erstmaliger Ausstellung (`ja`, obwohl Z 2 und Z 4 offen). -/
example :
    verweigern ⟨2014, 5, 1⟩ ⟨2026, 12, 13⟩ true true false .offen .offen = .ja ∧
    verweigern ⟨1990, 1, 1⟩ ⟨2026, 12, 13⟩ true true false .nein .nein = .nein ∧
    verweigern ⟨1990, 1, 1⟩ ⟨2026, 12, 13⟩ true true false .nein .offen = .offen ∧
    verweigern ⟨1990, 1, 1⟩ ⟨2026, 12, 13⟩ true false false .offen .offen = .ja := by
  decide

end AustrianLawLean.StmkFischG.Fischerkarte
