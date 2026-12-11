import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Staatsvertrag von St. Germain, Abschnitt V (Schutz der Minderheiten): Rang, Vorrang, Staatsangehörigkeit, Völkerbund (Art 62, 64, 65, 69)

**Karte „Grundrechte“:** Grundrecht: kein eigenes Grundrecht, sondern der Rahmen des Abschnitts V (Art 62 bis 69): Rang, Vorrang vor entgegenstehenden Normen,
Staatsangehörigkeit (Art 64 und 65), Garantie des Völkerbundes (Art 69). Schablone: eigene kleine Prüfung (`pruefeVorrang`) und eine Tabelle der gelesenen Belege
(`Artikel.belege`); die Gleichheitsprüfung (Art 66) steht in `StVStGermain.Gleichheit`.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Staatsvertrag von St. Germain, StGBl. Nr. 303/1920 (Gesetzesnummer 10000044, 330 Bestimmungen, alle ab 16. 7. 1920;
Art 67 und Art 69 neu gefasst ab 7. 8. 2002): Art 62 `NOR12000955`, Art 64 `NOR12000957`, Art 65 `NOR12000958`, Art 69 `NOR40034440` (Fassung bis 6. 8. 2002: `NOR12000962`);
B-VG (Gesetzesnummer 10000138) Art 149 `NOR40197306`; Volksgruppengesetz § 0 `NOR40129751`.

* **Art 62:** „Abschnitt V. Schutz der Minderheiten. Artikel 62. Österreich verpflichtet sich, daß die im gegenwärtigen Abschnitt enthaltenen Bestimmungen als Grundgesetze anerkannt werden, daß kein Gesetz, keine Verordnung und keine amtliche Handlung mit diesen Bestimmungen im Widerspruch oder Gegensatz stehe und daß kein Gesetz, keine Verordnung und keine amtliche Handlung mehr gelte als jene.“
* **Art 64:** „Artikel 64. Österreich erkennt von Rechts wegen und ohne irgendeine Förmlichkeit als österreichische Staatsangehörige alle Personen an, die zur Zeit des Inkrafttretens des gegenwärtigen Vertrages das Heimatrecht (pertinenza) auf dem österreichischen Staatsgebiete besitzen und nicht Angehörige eines anderen Staates sind.“
* **Art 65:** „Artikel 65. Die österreichische Staatsangehörigkeit wird von Rechts wegen durch die bloße Tatsache der Geburt auf österreichischem Staatsgebiete von jeder Person erworben, die nicht vermöge ihrer Geburt eine andere Staatsangehörigkeit geltend machen kann.“
  Anmerkung des RIS zu Art 65: „Zur Anwendbarkeit auf Personen, die nach dem 16. Juli 1920 geboren wurden: vgl. Art. 64.“
* **Art 69 (gekürzt):** „Artikel 69. Österreich stimmt zu, daß, soweit die Bestimmungen der vorstehenden Artikel des gegenwärtigen Abschnittes Personen berühren, die nach Rasse, Religion oder Sprache Minderheiten angehören, diese Bestimmungen Verpflichtungen von internationalem Interesse darstellen und unter die Garantie des Völkerbundes gestellt werden. Sie können nicht ohne die Zustimmung der Mehrheit des Rates des Völkerbundes abgeändert werden. […]“
  Anmerkung des RIS zu Art 69: „Art. 69 ist infolge Auflösung des Völkerbundes unanwendbar.“
* **Art 149 Abs 1 B-VG (gekürzt):** „(1) Neben diesem Gesetz haben im Sinne des Art. 44 Abs. 1 unter Berücksichtigung der durch dieses Gesetz bedingten Änderungen als Verfassungsgesetze zu gelten: […] Abschnitt V des III. Teiles des Staatsvertrages von Saint-Germain vom 10. September 1919, StGBl. Nr. 303 aus 1920.“
  Das RIS führt bei jedem der Artikel 62 bis 69 den Hinweis „Verfassungsbestimmung (gem. Art. 149 Abs. 1 B-VG)“. Dass „Abschnitt V“ die Artikel 62 bis 69 sind, steht im RIS bei § 0 des Volksgruppengesetzes: „Abschnitt V des III. Teiles des Staatsvertrages von Saint-Germain (Art. 62-69)“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Fassung von 2002 (Art 67 und Art 69)

Das RIS führt Art 67 und Art 69 mit Inkrafttreten am 7. 8. 2002 (zuletzt geändert durch BGBl. III Nr. 179/2002). Die Fassung bis 6. 8. 2002 (Art 67 `NOR12000960`, Art 69 `NOR12000962`) ist mit der geltenden Fassung Wort für Wort
verglichen: Unterschiede finden sich nur in Schreibung und Wortform („Wohlthätigkeits-“ gegenüber „Wohltätigkeits-“ und „Sprachen“ gegenüber „Sprache“ in Art 67; „Gerichtshofesist“ gegenüber „Gerichtshofes ist“ in Art 69). Ob die Änderung von 2002 darüber hinaus etwas Inhaltliches bezweckte, ist nicht gelesen.
Welche Kundmachung genau die Änderung bewirkte, ist nicht gelesen. `fassung` rechnet den Stichtag nach.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

Abgefragt: `ris.py judikatur "StV St. Germain Art66" --gericht Vfgh` (12 Treffer, alle als Rechtssatz gelesen). Im Wortlaut:

* **VfGH B25/25** (19. 10. 1925, ECLI:AT:VFGH:1925:B25.1925, Rechtssatz `JFR_19251019_25B00025_01`): „Aus Art. 62 ergibt sich, daß die Bestimmungen des V. Abschnittes im III. Teil früheren Bestimmungen derogieren, die mit ihnen in Widerspruch stehen.“
  Und: Der Bestimmung des § 48 Abs. 2 des Reichsvolksschulgesetzes (RGBl. Nr. 53/1883) sei „durch die Vorschriften der Art. 66 und 67 des Staatsvertrages von St. Germain derogiert worden“.
* **VfGH B39/48** (13. 12. 1948, ECLI:AT:VFGH:1948:B39.1948, Rechtssatz `JFR_19481213_48B00039_01`): „Die Bestimmung des Art. 66 Staatsvertrag St. Germain, die im wesentlichen den gleichen Inhalt wie die Bestimmungen der Bundesverfassung hinsichtlich der Gleichheit enthält, ist durch Art. 149 B-VG zu einem Bundesverfassungsgesetz erklärt worden.“
  Und: „Diese österreichische Verfassungsbestimmung kann aber durch eine spätere Verfassungsbestimmung geändert bzw. für einen bestimmten Anwendungsbereich außer Wirksamkeit gesetzt werden.“ Eine Rüge, der Staatsvertrag sei dadurch verletzt, könne „nur von den Vertragspartnern - und auch dies nicht vor dem Forum des VfGH -, niemals aber von einer bf. Partei geltend gemacht werden“.
* **Belege, dass der VfGH die Artikel als maßgebende Bestimmungen behandelt** (siehe `Artikel.belege`): B101/26 (11. 10. 1926: „Zwischen dem Reichsvolksschulgesetz und Art. 62, 63, 66, 67 Staatsvertrag von St. Germain besteht kein Widerspruch.“),
  B160/52 und B251/61 (Art 66, 67, 68 „als verfassungsgesetzliche Bestimmungen geltenden“), WI-9/79 (5. 10. 1981: Art 67 und Art 68 Abs 2 als Prüfungsmaßstab für die Wahlkreiseinteilung der Kärntner Landtagswahlordnung), B65/74 (7. 6. 1974: Art 66) und
  B13/88 (12. 12. 1988: „Die (im Verfassungsrang stehenden) Art63 und Art66 des Staatsvertrages von St. Germain […]“). Die jüngsten gelesenen Belege sind also von 1988; zu Art 64 und 69 ist **keiner** gelesen.
  **Art 65** (Abfrage `ris.py judikatur "StV St. Germain Art65" --gericht Vfgh`: 5 Rechtssätze): B112/47 (22. 10. 1947, `JFR_19471022_47B00112_01`: Wird die Staatsbürgerschaft „ausschließlich auf Grund des Art. 65 des Staatsvertrages von St. Germain in Anspruch genommen“, entscheidet darüber nur der Bund) und B164/48 (24. 3. 1949, `JFR_19490324_48B00164_01`: „Art. 65 ist heute, ebenso wie auch früher, nur wirksam für jene Fälle, in denen zur Zeit des Wirksamkeitsbeginnes desselben ein Anspruch auf eine außerösterreichische Staatsbürgerschaft nicht mit Erfolg hätte geltend gemacht werden können.“ Für die Anwendbarkeit komme es darauf an, ob die Person „alles unternommen“ habe, eine außerösterreichische Staatsangehörigkeit feststellen zu lassen oder zu erwerben).
  Das trägt: Der VfGH wendet Art 65 (zuletzt 1949) an und **schränkt** ihn auf Fälle ein, in denen eine fremde Staatsangehörigkeit nicht mit Erfolg geltend gemacht werden konnte; die Rechtsfolge ist trotzdem nicht modelliert. B5/32, B23/31 und B51/26 sind weitere Treffer, deren Rechtssatz nicht gelesen ist.

## Modell

* **`rangNachArt149`:** `ja` für die Nummern 62 bis 69 (Wortlaut des Art 149 Abs 1 B-VG: „Abschnitt V“). Für jede andere Nummer `offen`: Art 149 Abs 1 nennt nur Abschnitt V, **ein Umkehrschluss („Art 61 und Art 70 haben keinen Verfassungsrang“) ist ein Schluss des Modells**, den es nicht zieht.
* **`Artikel.belege` und `Artikel.belegt`:** Die Tabelle der gelesenen Rechtssätze, die einen Artikel als geltend anwenden. `belegt` ist `ja`, wenn es mindestens einen Beleg gibt, sonst `offen`, **nie `nein`** (`belegt_nie_nein`).
  Das ist eine **Lesart** des Modells („ein Rechtssatz wendet den Artikel an“ heißt „der VfGH hält ihn für geltend“); belegt ist nicht „heute noch“.
* **`Artikel.rechtsfolgeHerleitbar`:** Verfassungsrang **und** Beleg (Kleene-`und`). Ohne Beleg ist es `offen`: Aus einem Artikel, dessen Fortgeltung das Modell nicht belegt, leitet es keine Rechtsfolge her (Art 64 und 69).
* **`pruefeVorrang` (Art 62):** Gesetz, Verordnung und amtliche Handlung im Widerspruch zu Abschnitt V sind `verstoss`; ein **späteres Verfassungsgesetz** kann den Abschnitt ändern oder außer Wirksamkeit setzen (B39/48), das Ergebnis hängt dann an dessen Inhalt (`spaeteresVerfassungsrecht`). **Hinweis zur Reichweite:** Der Rechtssatz B39/48 sagt das ausdrücklich zu **Art 66** („diese österreichische Verfassungsbestimmung“); die Übertragung auf Art 62 und den ganzen Abschnitt V ist ein **Schluss des Modells** (alle acht Artikel haben denselben Rang nach Art 149 Abs 1 B-VG), kein gelesener Rechtssatz.
  Der Satz „älteres entgegenstehendes Recht derogiert“ (B25/25) betrifft einfaches Recht (das dortige Reichsvolksschulgesetz); für ältere **Verfassungsgesetze** ist hier nichts gelesen und das Modell trifft keine Aussage.
* **`art64Tatbestand` und `art65Tatbestand`:** Der Wortlaut als Wertung der Voraussetzungen. Die Rechtsfolge („österreichische Staatsangehörige“) ist **nicht** modelliert, weil der Anwendungsbereich (Stichtag 16. 7. 1920; Personen, die nach dem 16. Juli 1920 geboren wurden: Anmerkung des RIS, vgl. Art 64; bei Art 65 die Einschränkung nach B164/48) nicht vollständig nachgebildet ist und für Art 64 keine Entscheidung gelesen ist.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob ein Widerspruch vorliegt, ob das Heimatrecht bestand und ob jemand vermöge der Geburt eine andere Staatsangehörigkeit hat, sind Wertungen ohne Voreinstellung (`Wertung`, der Aufrufer gibt `ja`, `nein` oder `offen` an).
`rechtsfolgeHerleitbar` hat nur die Ausgänge `ja` und `offen`; `offen` heißt nie „keine Rechtsfolge“ und nie „zulässig“.

## Befunde

* **Verfassungsrang für alle acht Artikel (`rang_alle_ja`, `rang_grenzen`):** Nach Art 149 Abs 1 B-VG haben Art 62 bis 69 Verfassungsrang; Art 61 und Art 70 nennt der Wortlaut nicht (`offen`, kein „nein“).
* **Nicht jeder Artikel ist belegt (`belegt_ja_fuer_62_63_65_66_67_68`, `art64_69_nicht_belegt`):** Für Art 62, 63, 65, 66, 67 und 68 liegt ein gelesener Rechtssatz vor, der ihn anwendet; für Art 64 und 69 keiner. Dort bleibt `rechtsfolgeHerleitbar` `offen`.
* **Der Tatbestand allein trägt keine Rechtsfolge (`art64_tatbestand_ohne_rechtsfolge`):** Sind Heimatrecht und fehlende fremde Staatsangehörigkeit gegeben, ist der Tatbestand des Art 64 nach dem Wortlaut erfüllt; die Rechtsfolge bleibt offen.
* **Art 69 ist nach dem RIS unanwendbar, das Modell sagt `offen` (`art69_offen_trotz_anmerkung`):** Die Anmerkung des RIS stützt sich auf die Auflösung des Völkerbundes; eine Entscheidung des VfGH dazu ist nicht gelesen, deshalb übernimmt das Modell sie nicht als `nein`.
* **Ein späteres Verfassungsgesetz ist kein Verstoß (`spaeteres_verfassungsgesetz_kein_verstoss`):** Art 62 bindet Gesetz, Verordnung und amtliche Handlung; ein späteres Verfassungsgesetz kann den Abschnitt nach B39/48 ändern.

## Spannungen

### Art 62 spricht von einer Bindung des Gesetzgebers, der VfGH lässt ein späteres Verfassungsgesetz zu
**Art:** Einschränkung

**Wortlaut:** Art 62 „[…] daß kein Gesetz, keine Verordnung und keine amtliche Handlung mit diesen Bestimmungen im Widerspruch oder Gegensatz stehe und daß kein Gesetz, keine Verordnung und keine amtliche Handlung mehr gelte als jene.“ (`NOR12000955`)

**Rechtsprechung:** VfGH B39/48, 13. 12. 1948 (Rechtssatz zu Art 66; die Übertragung auf Art 62 ist ein Schluss des Modells): „Diese österreichische Verfassungsbestimmung kann aber durch eine spätere Verfassungsbestimmung geändert bzw. für einen bestimmten Anwendungsbereich außer Wirksamkeit gesetzt werden.“

**Modell:** `pruefeVorrang` bindet einfaches Gesetz, Verordnung und amtliche Handlung und behandelt ein späteres Verfassungsgesetz getrennt (`Normart.spaeteresVerfassungsgesetz`, Ergebnis `spaeteresVerfassungsrecht`); `spaeteres_verfassungsgesetz_kein_verstoss`
zeigt den Unterschied an einem Beispiel. Die Frage, ob eine solche Änderung völkerrechtlich zulässig ist, beantwortet B39/48 nur dahin, dass es kein Beschwerdeführer vor dem VfGH rügen kann.

## Nicht modelliert

* Die Rechtsfolge der Art 64 und 65 (Staatsangehörigkeit): Stichtag, Anwendung auf Geburten nach dem 16. 7. 1920 und Verhältnis zum Staatsbürgerschaftsgesetz sind nicht gelesen. Die übrigen Artikel des Vertrags (Art 1 bis 61 und Art 70 ff.) sind nicht modelliert.
* Art 69 im Einzelnen (Rat und Gerichtshof des Völkerbundes), ob und wann Art 69 unanwendbar wurde, und die Rechtsprechung dazu (nicht gelesen).
* Die Reichweite der Derogation älteren Rechts (B25/25 nennt ein Gesetz von 1883) und das Verhältnis zu den späteren Staatsverträgen (Wien 1955: `StVWien.Minderheitenrechte`).
* Die EGMR-Rechtsprechung; sie ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVStGermain.Grundsaetze

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung

/-- Die acht Artikel des Abschnitts V (Art 62 bis 69) des Staatsvertrags von St. Germain. -/
inductive Artikel where
  | art62
  | art63
  | art64
  | art65
  | art66
  | art67
  | art68
  | art69
  deriving DecidableEq, Repr

/-- Die Nummer des Artikels. -/
def Artikel.nummer : Artikel → Nat
  | .art62 => 62
  | .art63 => 63
  | .art64 => 64
  | .art65 => 65
  | .art66 => 66
  | .art67 => 67
  | .art68 => 68
  | .art69 => 69

/-- **Art 149 Abs 1 B-VG:** „Abschnitt V des III. Teiles des Staatsvertrages von Saint-Germain“ gilt als Verfassungsgesetz; Abschnitt V sind die Artikel 62 bis 69 (RIS bei § 0 Volksgruppengesetz).
    Für jede andere Nummer ist die Antwort `offen` (kein Umkehrschluss: der Wortlaut nennt nur Abschnitt V). -/
def rangNachArt149 (nummer : Nat) : Wertung :=
  if 62 ≤ nummer ∧ nummer ≤ 69 then .ja else .offen

/-- Der Verfassungsrang eines Artikels nach Art 149 Abs 1 B-VG. -/
def Artikel.rang (a : Artikel) : Wertung := rangNachArt149 a.nummer

/-- Ein gelesener Rechtssatz des VfGH, der einen Artikel als geltende Bestimmung anwendet: Geschäftszahl und Jahr der Entscheidung. -/
structure Beleg where
  geschaeftszahl : String
  jahr : Nat
  deriving DecidableEq, Repr

/-- Die gelesenen Belege je Artikel (Rechtssätze des VfGH, die den Artikel als Maßstab oder Begründung nennen; `ris.py judikatur "StV St. Germain Art66" --gericht Vfgh` und die dort genannten Entscheidungen
    zu StV Wien und StGG Art 19). Für Art 64 und 69 ist **keiner** gelesen (0 Treffer beim VfGH und VwGH; die Justiz ist nicht abgefragt), für Art 65 sind B112/47 und B164/48 gelesen (B5/32, B23/31, B51/26 sind Treffer, deren Rechtssatz nicht gelesen ist). -/
def Artikel.belege : Artikel → List Beleg
  | .art62 => [⟨"B25/25", 1925⟩, ⟨"B101/26", 1926⟩]
  | .art63 => [⟨"B101/26", 1926⟩, ⟨"B39/70", 1972⟩, ⟨"B13/88", 1988⟩]
  | .art64 => []
  | .art65 => [⟨"B112/47", 1947⟩, ⟨"B164/48", 1949⟩]
  | .art66 => [⟨"B101/26", 1926⟩, ⟨"B39/48", 1948⟩, ⟨"B65/74", 1974⟩, ⟨"G55/87", 1987⟩, ⟨"B13/88", 1988⟩]
  | .art67 => [⟨"B101/26", 1926⟩, ⟨"B160/52", 1952⟩, ⟨"B251/61", 1962⟩, ⟨"WI-9/79", 1981⟩]
  | .art68 => [⟨"B160/52", 1952⟩, ⟨"B251/61", 1962⟩, ⟨"WI-9/79", 1981⟩]
  | .art69 => []

/-- Ist der Artikel durch einen gelesenen Rechtssatz belegt? `ja`, wenn es einen Beleg gibt; sonst `offen`, **nie `nein`**. **Lesart:** belegt heißt „der VfGH wendet ihn als geltend an“, nicht „heute noch in Kraft“. -/
def Artikel.belegt (a : Artikel) : Wertung :=
  if a.belege.isEmpty then .offen else .ja

/-- Darf aus dem Artikel eine Rechtsfolge hergeleitet werden? Verfassungsrang und Beleg (Kleene-`und`): `ja` nur bei beidem, sonst `offen`. -/
def Artikel.rechtsfolgeHerleitbar (a : Artikel) : Wertung :=
  Wertung.und a.rang a.belegt

/-- Der Hinweis in der Anmerkung des RIS zum Artikel (nur Art 69 hat einen, der die Anwendbarkeit betrifft; Art 65 verweist auf Art 64). -/
def Artikel.risAnmerkung : Artikel → Option String
  | .art65 => some "Zur Anwendbarkeit auf Personen, die nach dem 16. Juli 1920 geboren wurden: vgl. Art. 64."
  | .art69 => some "Art. 69 ist infolge Auflösung des Völkerbundes unanwendbar."
  | _ => none

/-- **Ausgewiesen:** Alle acht Artikel haben nach Art 149 Abs 1 B-VG Verfassungsrang. -/
theorem rang_alle_ja (a : Artikel) : a.rang = .ja := by
  cases a <;> decide

/-- Grenzen von Art 149 Abs 1 B-VG: Art 62 und Art 69 `ja`; die Nachbarn Art 61 und Art 70 `offen` (nicht „nein“). -/
theorem rang_grenzen :
    rangNachArt149 62 = .ja ∧ rangNachArt149 69 = .ja ∧ rangNachArt149 61 = .offen ∧ rangNachArt149 70 = .offen := by
  decide

/-- **Belegt ist nie „nein“:** Ohne gelesenen Rechtssatz ist ein Artikel `offen`, nicht „nicht in Kraft“. -/
theorem belegt_nie_nein (a : Artikel) : a.belegt ≠ .nein := by
  cases a <;> decide

/-- Für Art 62, 63, 65, 66, 67 und 68 liegt ein gelesener Beleg vor, die Rechtsfolge ist herleitbar (`ja`). -/
theorem belegt_ja_fuer_62_63_65_66_67_68 :
    Artikel.art62.rechtsfolgeHerleitbar = .ja ∧ Artikel.art63.rechtsfolgeHerleitbar = .ja ∧ Artikel.art65.rechtsfolgeHerleitbar = .ja ∧ Artikel.art66.rechtsfolgeHerleitbar = .ja ∧
    Artikel.art67.rechtsfolgeHerleitbar = .ja ∧ Artikel.art68.rechtsfolgeHerleitbar = .ja := by
  decide

/-- **Ohne Beleg keine Rechtsfolge:** Für Art 64 und 69 ist kein Rechtssatz gelesen; `rechtsfolgeHerleitbar` ist `offen`, obwohl der Verfassungsrang `ja` ist. -/
theorem art64_69_nicht_belegt :
    Artikel.art64.rang = .ja ∧ Artikel.art64.rechtsfolgeHerleitbar = .offen ∧
    Artikel.art69.rechtsfolgeHerleitbar = .offen := by
  decide

/-- **Art 69:** Das RIS vermerkt „unanwendbar“ (Anmerkung), das Modell sagt `offen`, weil keine Entscheidung gelesen ist; die Anmerkung steht daneben. -/
theorem art69_offen_trotz_anmerkung :
    Artikel.art69.rechtsfolgeHerleitbar = .offen ∧
    Artikel.art69.risAnmerkung = some "Art. 69 ist infolge Auflösung des Völkerbundes unanwendbar." := by
  decide

/-- Wogegen sich Art 62 richtet: Gesetz, Verordnung, amtliche Handlung (Wortlaut), dazu das spätere Verfassungsgesetz als Sonderfall (B39/48). -/
inductive Normart where
  | einfachesGesetz
  | verordnung
  | amtlicheHandlung
  | spaeteresVerfassungsgesetz
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach Art 62. `offen` ist weder „kein Verstoß“ noch „Verstoß“. -/
inductive Vorrang where
  /-- Kein Widerspruch zu Abschnitt V. -/
  | keinWiderspruch
  /-- Widerspruch eines Gesetzes, einer Verordnung oder einer amtlichen Handlung zu Abschnitt V: Verstoß gegen Art 62 (Rechtsfolge nicht modelliert). -/
  | verstoss
  /-- Ein späteres Verfassungsgesetz widerspricht dem Abschnitt: Es kann ihn ändern oder außer Wirksamkeit setzen (B39/48); das Ergebnis hängt an seinem Inhalt. -/
  | spaeteresVerfassungsrecht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Art 62** (mit B39/48): Widerspruch `nein`: `keinWiderspruch`; `offen`: `offen`; `ja`: bei Gesetz, Verordnung und amtlicher Handlung `verstoss`, bei einem späteren Verfassungsgesetz `spaeteresVerfassungsrecht`. -/
def pruefeVorrang (n : Normart) (widerspruch : Wertung) : Vorrang :=
  match widerspruch with
  | .nein => .keinWiderspruch
  | .offen => .offen
  | .ja => match n with
    | .spaeteresVerfassungsgesetz => .spaeteresVerfassungsrecht
    | _ => .verstoss

/-- Nicht-Leerheit: Jeder Ausgang von `pruefeVorrang` ist erreichbar. -/
theorem vorrang_alle_ausgaenge :
    pruefeVorrang .einfachesGesetz .nein = .keinWiderspruch ∧ pruefeVorrang .verordnung .ja = .verstoss ∧
    pruefeVorrang .amtlicheHandlung .ja = .verstoss ∧ pruefeVorrang .spaeteresVerfassungsgesetz .ja = .spaeteresVerfassungsrecht ∧
    pruefeVorrang .einfachesGesetz .offen = .offen := by
  decide

/-- **Ein späteres Verfassungsgesetz ist kein Verstoß:** Bei gleichem Widerspruch ist ein einfaches Gesetz ein `verstoss`, ein späteres Verfassungsgesetz nicht (B39/48). -/
theorem spaeteres_verfassungsgesetz_kein_verstoss :
    pruefeVorrang .einfachesGesetz .ja = .verstoss ∧ pruefeVorrang .spaeteresVerfassungsgesetz .ja ≠ .verstoss := by
  decide

/-- Ein feststehendes „nein“ (kein Widerspruch) und ein feststehendes „ja“ ändern sich nicht, wenn nichts offen ist; `offen` bleibt `offen`: Das Ergebnis `keinWiderspruch` gibt es nur bei `nein`. -/
theorem kein_widerspruch_nur_bei_nein (n : Normart) (w : Wertung) (h : pruefeVorrang n w = .keinWiderspruch) : w = .nein := by
  cases w <;> cases n <;> simp_all [pruefeVorrang]

/-- **Art 64:** Tatbestand nach dem Wortlaut: Heimatrecht (pertinenza) zur Zeit des Inkrafttretens auf dem österreichischen Staatsgebiet **und nicht** Angehörige eines anderen Staates. Nur der Tatbestand; die Rechtsfolge ist nicht modelliert. -/
def art64Tatbestand (heimatrecht andererStaat : Wertung) : Wertung :=
  Wertung.und heimatrecht (Wertung.nicht andererStaat)

/-- **Art 65:** Tatbestand nach dem Wortlaut: Geburt auf österreichischem Staatsgebiet **und nicht** die Möglichkeit, vermöge der Geburt eine andere Staatsangehörigkeit geltend zu machen. Nur der Tatbestand; B164/48 schränkt die Anwendbarkeit weiter ein (siehe unten). -/
def art65Tatbestand (geburtImInland andereStaatsangehoerigkeit : Wertung) : Wertung :=
  Wertung.und geburtImInland (Wertung.nicht andereStaatsangehoerigkeit)

/-- **Der Tatbestand allein trägt keine Rechtsfolge:** Sind die Voraussetzungen des Art 64 gegeben (`ja`), ist der Tatbestand erfüllt, die Herleitung einer Rechtsfolge bleibt aber `offen` (Fortgeltung nicht belegt).
    Für Art 65 gibt es gelesene Belege (B112/47, B164/48); der Tatbestand nach dem Wortlaut deckt aber den dort genannten Anwendungsbereich (nur Fälle ohne erfolgreich geltend zu machende fremde Staatsangehörigkeit, „alles unternommen“) nicht vollständig ab, die Rechtsfolge bleibt nicht modelliert.
    Ein fehlendes Heimatrecht macht den Tatbestand `nein`, ein offenes `offen`. -/
theorem art64_tatbestand_ohne_rechtsfolge :
    art64Tatbestand .ja .nein = .ja ∧ Artikel.art64.rechtsfolgeHerleitbar = .offen ∧
    art65Tatbestand .ja .nein = .ja ∧
    art64Tatbestand .nein .nein = .nein ∧ art64Tatbestand .ja .ja = .nein ∧ art64Tatbestand .offen .nein = .offen := by
  decide

/-- Die zwei Fassungen von Art 67 und Art 69: bis 6. 8. 2002 und ab 7. 8. 2002 (nur in Schreibung und Wortform verschieden, siehe Kopf). -/
inductive Fassung where
  | bis2002
  | ab2002
  deriving DecidableEq, Repr

/-- Die Fassung von Art 67 und Art 69 an einem Stichtag: ab 7. 8. 2002 die neue (RIS: Inkrafttretensdatum 07.08.2002). -/
def fassung (d : Datum) : Fassung :=
  if Datum.lt d ⟨2002, 8, 7⟩ = true then .bis2002 else .ab2002

/-- Grenze beidseitig: Am 6. 8. 2002 gilt die alte, am 7. 8. 2002 die neue Fassung; heute (11. 12. 2026) die neue. -/
theorem fassung_grenze :
    fassung ⟨2002, 8, 6⟩ = .bis2002 ∧ fassung ⟨2002, 8, 7⟩ = .ab2002 ∧ fassung ⟨2026, 12, 11⟩ = .ab2002 := by
  decide

end AustrianLawLean.StVStGermain.Grundsaetze
